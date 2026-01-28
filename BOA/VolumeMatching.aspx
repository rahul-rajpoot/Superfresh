<%@ Page Title="" Language="C#" MasterPageFile="~/BOA/adminDynamic.master" AutoEventWireup="true"
    CodeFile="VolumeMatching.aspx.cs" Inherits="BOA_LegStatus" %>

<%@ Register Src="~/BOM/UserControl/DistributorDetails.ascx" TagPrefix="UserControl"
    TagName="Distributor" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="Server">
    <link rel="stylesheet" type="text/css" href="../assets/gritter/css/jquery.gritter.css" />
    <link rel="stylesheet" type="text/css" href="../assets/uniform/css/uniform.default.css" />
    <link rel="stylesheet" type="text/css" href="../assets/chosen-bootstrap/chosen/chosen.css" />
    <link rel="stylesheet" href="../assets/data-tables/DT_bootstrap.css" />
    <script>
        jQuery(document).ready(function () {
            $('#example').dataTable();
        });

        //_______________________Bind Payout Dropdown____________________

        //_______________________________________________ Print _________________________________________


        function callPrint() {
            w = window.open("printwelcome.htm?name=Downline List", "", "location=0,status=1,scrollbars=1,width=1000,height=650");
            w.moveTo(0, 0);
        }
 
    </script>
    <script>
        function goBack() {
            window.history.back();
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
                        Volume Matching <small>View volume Matching</small>
                    </h3>
                    <ul class="breadcrumb">
                        <li><a href="Default.aspx"><i class="icon-home"></i></a><span class="divider">&nbsp;</span>
                        </li>
                        <li><a href="#">Network Manager</a><span class="divider">&nbsp;</span> </li>
                        <li><a href="DownLineList.aspx">Volume Matching</a><span class="divider-last">&nbsp;</span></li>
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
            <div class="alert alert-info" runat="server" id="msg_div" visible="false">
                <button data-dismiss="alert" class="close">
                    ×</button>
                <asp:Label ID="lblmsg" runat="server">Volume Matching</asp:Label>
            </div>
            <UserControl:Distributor ID="Distributor1" runat="server" />
            <div class="row-fluid">
                <div class="span12">
                    <div class="widget">
                        <div class="widget-title">
                            <h4>
                                <i class="icon-group"></i>
                                <asp:Label ID="Label1" runat="server">Volume Matching</asp:Label></h4>
                            <span class="tools"><a href="javascript:;" class="icon-download-alt element" data-original-title="Download"
                                data-toggle="tooltip" data-placement="top"></a><a href="javascript:;" class="icon-print element"
                                    data-original-title="Print" onclick=" callPrint();" data-toggle="tooltip" data-placement="top">
                                </a><a href="javascript:;" class="icon-chevron-down"></a>
                                <!--<a href="javascript:;" class="icon-remove"></a>-->
                            </span>
                        </div>
                        <div id="printT" class="widget-body">
                            <span style="float: right;">
                                <input id="Button1" class="button" onclick="goBack();" style="width: 68px" type="button"
                                    value="Back" /></span>
                            <table cellpadding="0" cellspacing="0" style="width: 100%;">
                                <tbody>
                                    <tr style="color: Black;">
                                        <td align="center" style="width: 5%;">
                                        </td>
                                        <td align="center" style="width: 30%;">
                                        </td>
                                        <td align="center" style="width: 30%;">
                                            <table cellpadding="0" cellspacing="0" style="border-right: Black 1px solid; border-top: Black 1px solid;
                                                border-left: Black 1px solid; width: 100%; font-size: 11px; border-bottom: Black 1px solid;
                                                height: 90px; color: black;">
                                                <tr>
                                                    <td align="center" style="height: 10px; background-color: Black; color: White;">
                                                        &nbsp;<span style="float: left; color: white; font-weight: bolder;">&nbsp;<asp:ImageButton
                                                            ID="Img1" Height="20px" Width="20px" runat="server" OnClick="Img2_Click" /></span><span
                                                                style="float: none; color: white; font-weight: bolder;">
                                                                <asp:LinkButton ID="lblname1" runat="server" ForeColor="White" OnClick="lblname1_Click"></asp:LinkButton>&nbsp;&nbsp;</span>
                                                    </td>
                                                </tr>
                                                <tr>
                                                    <td style="width: 100%" valign="top">
                                                        <table style="width: 100%; height: 100%; font-size: 10px;" cellpadding="3" cellspacing="0">
                                                            <tr style="background-color: #b0c4de; color: Maroon">
                                                                <td align="left" style="width: 50px; color: black; height: 14px">
                                                                    <b>Sp. Name</b>
                                                                </td>
                                                                <td width="1px" align="center" style="height: 12px; border-left: Black 1px solid;">
                                                                    :
                                                                </td>
                                                                <td align="left" colspan="8" style="height: 12px; color: black; border-left: Black 1px solid;">
                                                                    <asp:Label ID="lblspname1" runat="server"></asp:Label>
                                                                </td>
                                                            </tr>
                                                            <tr style="background-color: #b0c4de; color: Maroon;">
                                                                <td align="left" style="width: 50px; color: black; height: 14px">
                                                                    <b>Location</b>
                                                                </td>
                                                                <td width="1px" align="center" style="height: 12px; border-left: Black 1px solid;">
                                                                    :
                                                                </td>
                                                                <td align="left" colspan="4" style="height: 12px; color: black; border-left: Black 1px solid;">
                                                                    <asp:Label ID="lbllocation1" runat="server"></asp:Label>
                                                                </td>
                                                                <td align="left" colspan="4" style="height: 12px; color: black;">
                                                                    <b>DOR:</b><asp:Label ID="lblcity1" runat="server"></asp:Label>
                                                                </td>
                                                            </tr>
                                                        </table>
                                                    </td>
                                                </tr>
                                                <tr>
                                                    <td align="center" style="height: 10px; background-color: Black; color: White;">
                                                        Group Details
                                                    </td>
                                                </tr>
                                                <tr>
                                                    <td align="center" style="width: 100%;">
                                                        <table width="100%" style="font-size: 10px;" cellspacing="0" cellpadding="0">
                                                            <tr>
                                                                <td style="width: 26%; border-left: Black 1px solid; border-top: Black 1px solid;
                                                                    border-right: Black 1px solid;">
                                                                    &nbsp;
                                                                </td>
                                                                <td style="width: 2%; border-top: Black 1px solid;">
                                                                </td>
                                                                <td align="center" style="border-top: Black 1px solid; border-right: Black 1px solid;" colspan="3">
                                                                    Group A
                                                                </td>
                                                                <td align="center" style="border-top: Black 1px solid;" colspan="3">
                                                                    Group B
                                                                </td>
                                                            </tr>
                                                            <tr>
                                                                <td style="width: 26%; border: Black 1px solid;">
                                                                    Member
                                                                </td>
                                                                <td style="width: 2%; border: Black 1px solid;">
                                                                </td>
                                                                <td align="center" style="width: 12%; border: Black 1px solid;">
                                                                    Previous
                                                                </td>
                                                                <td align="center" style="width: 12%; border: Black 1px solid;">
                                                                    Current
                                                                </td>
                                                                <td align="center" style="width: 12%; border: Black 1px solid;">
                                                                    Total
                                                                </td>
                                                                <td align="center" style="width: 12%; border: Black 1px solid;">
                                                                    Previous
                                                                </td>
                                                                <td align="center" style="width: 12%; border: Black 1px solid;">
                                                                    Current
                                                                </td>
                                                                <td align="center" style="width: 12%; border: Black 1px solid;">
                                                                    Total
                                                                </td>
                                                            </tr>
                                                            <tr>
                                                                <td style="width: 26%; border: Black 1px solid;">
                                                                    KYC
                                                                </td>
                                                                <td style="width: 2%; border: Black 1px solid;">
                                                                    :
                                                                </td>
                                                                <td align="center" style="width: 12%; border: Black 1px solid;">
                                                                    <asp:Label ID="Label14" runat="server"></asp:Label>
                                                                </td>
                                                                <td align="center" style="width: 12%; border: Black 1px solid;">
                                                                    <asp:Label ID="Label15" runat="server"></asp:Label>
                                                                </td>
                                                                <td align="center" style="width: 12%; border: Black 1px solid;">
                                                                    <asp:Label ID="Label16" runat="server"></asp:Label>
                                                                </td>
                                                                <td align="center" style="width: 12%; border: Black 1px solid;">
                                                                    <asp:Label ID="Label17" runat="server"></asp:Label>
                                                                </td>
                                                                <td align="center" style="width: 12%; border: Black 1px solid;">
                                                                    <asp:Label ID="Label18" runat="server"></asp:Label>
                                                                </td>
                                                                <td align="center" style="width: 12%; border: Black 1px solid;">
                                                                    <asp:Label ID="Label19" runat="server"></asp:Label>
                                                                </td>
                                                            </tr>
                                                            <tr>
                                                                <td style="width: 26%; border: Black 1px solid;">
                                                                    Activated
                                                                </td>
                                                                <td style="width: 2%; border: Black 1px solid;">
                                                                    :
                                                                </td>
                                                                <td align="center" style="width: 12%; border: Black 1px solid;">
                                                                    <asp:Label ID="Label2" runat="server"></asp:Label>
                                                                </td>
                                                                <td align="center" style="width: 12%; border: Black 1px solid;">
                                                                    <a href="javascript:;" id="aACTL1" runat="server">  <asp:Label ID="Label3" runat="server"></asp:Label></a>
                                                                </td>
                                                                <td align="center" style="width: 12%; border: Black 1px solid;">
                                                                    <a href="javascript:;" id="aACTTOTL1" runat="server">
                                                                        <asp:Label ID="Label4" runat="server"></asp:Label></a>
                                                                </td>
                                                                <td align="center" style="width: 12%; border: Black 1px solid;">
                                                                    <asp:Label ID="Label5" runat="server"></asp:Label>
                                                                </td>
                                                                <td align="center" style="width: 12%; border: Black 1px solid;">
                                                                    <a href="javascript:;" id="aACTR1" runat="server"> <asp:Label ID="Label6" runat="server"></asp:Label></a>
                                                                </td>
                                                                <td align="center" style="width: 12%; border: Black 1px solid;">
                                                                    <a href="javascript:;" id="aACTTOTR1" runat="server"> <asp:Label ID="Label7" runat="server"></asp:Label></a>
                                                                </td>
                                                            </tr>
                                                            <tr>
                                                                <td style="width: 26%; border: Black 1px solid;">
                                                                    PV
                                                                </td>
                                                                <td style="width: 2%; border: Black 1px solid;">
                                                                    :
                                                                </td>
                                                                <td align="center" style="width: 12%; border: Black 1px solid;">
                                                                    <asp:Label ID="Label8" runat="server"></asp:Label>
                                                                </td>
                                                                <td align="center" style="width: 12%; border: Black 1px solid;">
                                                                   <a href="javascript:;" id="achL1" runat="server">
                                                                       <asp:Label ID="Label9" runat="server"></asp:Label></a> 
                                                                </td>
                                                                <td align="center" style="width: 12%; border: Black 1px solid;">
                                                                    <a href="javascript:;" id="aTOTL1" runat="server"> <asp:Label ID="Label10" runat="server"></asp:Label></a>
                                                                </td>
                                                                <td align="center" style="width: 12%; border: Black 1px solid;">
                                                                    <asp:Label ID="Label11" runat="server"></asp:Label>
                                                                </td>
                                                                <td align="center" style="width: 12%; border: Black 1px solid;">
                                                                    <a href="javascript:;" id="aR1" runat="server">
                                                                        <asp:Label ID="Label12" runat="server"></asp:Label></a>
                                                                </td>
                                                                <td align="center" style="width: 12%; border: Black 1px solid;">
                                                                    <a href="javascript:;" id="aTOTR1" runat="server">  <asp:Label ID="Label13" runat="server"></asp:Label></a>
                                                                </td>
                                                            </tr>
                                                        </table>
                                                    </td>
                                                </tr>
                                                <tr>
                                                    <td align="center" style="height: 10px; background-color: Black; color: White;">
                                                        Last Purchasing
                                                    </td>
                                                </tr>
                                                <tr>
                                                    <td align="center" style="width: 100%;">
                                                        <%-- <table width="100%" cellspacing="0" style="font-size: 10px;" cellpadding="0">
                                                            <tr style="border: Black 1px solid;">
                                                                <td style="border-right: Black 1px solid;" align="center">
                                                                    #
                                                                </td>
                                                                <td style="border-right: Black 1px solid;" align="center">
                                                                    <b>INV No.</b>
                                                                </td>
                                                                <td style="border-right: Black 1px solid;" align="center">
                                                                    <b>INV Date</b>
                                                                </td>
                                                                <td style="border-right: Black 1px solid;" align="center">
                                                                    <b>Amount</b>
                                                                </td>
                                                                <td style="border-right: Black 1px solid;" align="center">
                                                                    <b>BV</b>
                                                                </td>
                                                                <td style="border-right: Black 1px solid;" align="center">
                                                                    <b>PV</b>
                                                                </td>
                                                            </tr>
                                                        </table>--%>
                                                        <asp:GridView ID="GridView1" runat="server" AutoGenerateColumns="False" Font-Size="Smaller"
                                                            Width="100%">
                                                            <RowStyle HorizontalAlign="Center" Width="80%" Wrap="True" />
                                                            <Columns>
                                                                <asp:TemplateField HeaderText="#">
                                                                    <ItemTemplate>
                                                                        <%# Container.DataItemIndex+1 %>
                                                                    </ItemTemplate>
                                                                    <ItemStyle Width="20%" Height="8px" />
                                                                </asp:TemplateField>
                                                                <asp:TemplateField HeaderText="INV No.">
                                                                    <ItemTemplate>
                                                                        <asp:Label ID="lblamount4" Text='<%# Eval("invno1") %>' runat="server"></asp:Label>
                                                                    </ItemTemplate>
                                                                    <ItemStyle Width="20%" Height="8px" />
                                                                </asp:TemplateField>
                                                                <asp:TemplateField HeaderText="INV Date">
                                                                    <ItemTemplate>
                                                                        <asp:Label ID="lblamount" Text='<%# Eval("invdate","{0:dd/MM/yyyy}") %>' runat="server"></asp:Label>
                                                                    </ItemTemplate>
                                                                    <ItemStyle Width="20%" Height="8px" />
                                                                </asp:TemplateField>
                                                                <asp:TemplateField HeaderText="Amount">
                                                                    <ItemTemplate>
                                                                        <asp:Label ID="lblamount3" Text='<%# Eval("totalamount","{0:f}") %>' runat="server"></asp:Label>
                                                                    </ItemTemplate>
                                                                    <ItemStyle Width="20%" Height="8px" />
                                                                </asp:TemplateField>
                                                                <%--<asp:TemplateField HeaderText="BV">
                                                                    <ItemTemplate>
                                                                        <asp:Label ID="lblamount2" Text='<%# Eval("totalbv","{0:f}") %>' runat="server"></asp:Label>
                                                                    </ItemTemplate>
                                                                    <ItemStyle Width="20%" Height="8px" />
                                                                </asp:TemplateField>--%>
                                                                <asp:TemplateField HeaderText="PV">
                                                                    <ItemTemplate>
                                                                        <asp:Label ID="lblamount1" Text='<%# Eval("totalpv","{0:f}") %>' runat="server"></asp:Label>
                                                                    </ItemTemplate>
                                                                    <ItemStyle Width="20%" Height="8px" />
                                                                </asp:TemplateField>
                                                            </Columns>
                                                            <HeaderStyle Wrap="False" />
                                                            <PagerSettings />
                                                            <RowStyle />
                                                            <AlternatingRowStyle />
                                                        </asp:GridView>
                                                    </td>
                                                </tr>
                                            </table>
                                        </td>
                                        <td align="center" style="width: 30%;">
                                        </td>
                                        <td align="center" style="width: 5%;">
                                        </td>
                                    </tr>
                                    <tr>
                                        <td align="center" colspan="5" style="height: 70px;">
                                            <table style="border-right: rgba(0, 72, 0, 0.99) 2px solid; border-top: rgba(0, 72, 0, 0.99) 2px solid;
                                                border-left: rgba(0, 72, 0, 0.99) 2px solid; width: 70%">
                                                <tbody>
                                                    <tr>
                                                        <td style="width: 50%; height: 35px;">
                                                            <asp:HiddenField ID="HFctr" runat="server" />
                                                        </td>
                                                    </tr>
                                                </tbody>
                                            </table>
                                        </td>
                                    </tr>
                                    <tr style="color: Black;">
                                        <td align="center" style="width: 5%;">
                                        </td>
                                        <td align="center" style="width: 30%;">
                                            <table cellpadding="0" cellspacing="0" style="border-right: Black 1px solid; border-top: Black 1px solid;
                                                border-left: Black 1px solid; width: 100%; font-size: 11px; border-bottom: Black 1px solid;
                                                height: 90px; color: black;">
                                                <tr>
                                                    <td align="center" style="height: 10px; background-color: Black; color: White;">
                                                        <span style="float: left; color: white; font-weight: bolder;">&nbsp;&nbsp;<asp:ImageButton
                                                            ID="Img2" Height="20px" Width="20px" runat="server" OnClick="Img2_Click" /></span><span
                                                                style="float: none; color: white; font-weight: bolder;">
                                                                <asp:LinkButton ID="lblname2" runat="server" ForeColor="White" OnClick="lblname1_Click"></asp:LinkButton>&nbsp;&nbsp;</span>
                                                    </td>
                                                </tr>
                                                <tr>
                                                    <td style="width: 100%" valign="top">
                                                        <table style="width: 100%; height: 100%; font-size: 10px;" cellpadding="3" cellspacing="0">
                                                            <tr style="background-color: #b0c4de; color: Maroon">
                                                                <td align="left" style="width: 50px; color: black; height: 14px">
                                                                    <b>Sp. Name</b>
                                                                </td>
                                                                <td width="1px" align="center" style="height: 12px; border-left: Black 1px solid;">
                                                                    :
                                                                </td>
                                                                <td align="left" colspan="8" style="height: 12px; color: black; border-left: Black 1px solid;">
                                                                    <asp:Label ID="lblspname2" runat="server"></asp:Label>
                                                                </td>
                                                            </tr>
                                                            <tr style="background-color: #b0c4de; color: Maroon;">
                                                                <td align="left" style="width: 50px; color: black; height: 14px">
                                                                    <b>Location</b>
                                                                </td>
                                                                <td width="1px" align="center" style="height: 12px; border-left: Black 1px solid;">
                                                                    :
                                                                </td>
                                                                <td align="left" colspan="4" style="height: 12px; color: black; border-left: Black 1px solid;">
                                                                    <asp:Label ID="lbllocation2" runat="server"></asp:Label>
                                                                </td>
                                                                <td align="left" colspan="4" style="height: 12px; color: black;">
                                                                    <asp:Label ID="lblcity2" runat="server"></asp:Label>
                                                                </td>
                                                            </tr>
                                                        </table>
                                                    </td>
                                                </tr>
                                                <tr>
                                                    <td align="left" style="height: 10px; background-color: Black; color: White;">
                                                        &nbsp;Group A: Volume Details
                                                    </td>
                                                </tr>
                                                <tr>
                                                    <td align="center" style="width: 100%;">
                                                        <table width="100%" style="font-size: 10px;" cellspacing="0" cellpadding="0">
                                                            <tr>
                                                                <td style="width: 26%; border-left: Black 1px solid; border-top: Black 1px solid;
                                                                    border-right: Black 1px solid;">
                                                                    &nbsp;
                                                                </td>
                                                                <td style="width: 2%; border-top: Black 1px solid;">
                                                                </td>
                                                                <td align="center" style="border-top: Black 1px solid; border-right: Black 1px solid;" colspan="3">
                                                                    Group A
                                                                </td>
                                                                <td align="center" style="border-top: Black 1px solid;" colspan="3">
                                                                    Group B
                                                                </td>
                                                            </tr>
                                                            <tr>
                                                                <td style="width: 26%; border: Black 1px solid;">
                                                                    Member
                                                                </td>
                                                                <td style="width: 2%; border: Black 1px solid;">
                                                                </td>
                                                                <td align="center" style="width: 12%; border: Black 1px solid;">
                                                                    Previous
                                                                </td>
                                                                <td align="center" style="width: 12%; border: Black 1px solid;">
                                                                    Current
                                                                </td>
                                                                <td align="center" style="width: 12%; border: Black 1px solid;">
                                                                    Total
                                                                </td>
                                                                <td align="center" style="width: 12%; border: Black 1px solid;">
                                                                    Previous
                                                                </td>
                                                                <td align="center" style="width: 12%; border: Black 1px solid;">
                                                                    Current
                                                                </td>
                                                                <td align="center" style="width: 12%; border: Black 1px solid;">
                                                                    Total
                                                                </td>
                                                            </tr>
                                                            <tr>
                                                                <td style="width: 26%; border: Black 1px solid;">
                                                                    KYC
                                                                </td>
                                                                <td style="width: 2%; border: Black 1px solid;">
                                                                    :
                                                                </td>
                                                                <td align="center" style="width: 12%; border: Black 1px solid;">
                                                                    <asp:Label ID="Label20" runat="server"></asp:Label>
                                                                </td>
                                                                <td align="center" style="width: 12%; border: Black 1px solid;">
                                                                    <asp:Label ID="Label21" runat="server"></asp:Label>
                                                                </td>
                                                                <td align="center" style="width: 12%; border: Black 1px solid;">
                                                                    <asp:Label ID="Label22" runat="server"></asp:Label>
                                                                </td>
                                                                <td align="center" style="width: 12%; border: Black 1px solid;">
                                                                    <asp:Label ID="Label23" runat="server"></asp:Label>
                                                                </td>
                                                                <td align="center" style="width: 12%; border: Black 1px solid;">
                                                                    <asp:Label ID="Label24" runat="server"></asp:Label>
                                                                </td>
                                                                <td align="center" style="width: 12%; border: Black 1px solid;">
                                                                    <asp:Label ID="Label25" runat="server"></asp:Label>
                                                                </td>
                                                            </tr>
                                                            <tr>
                                                                <td style="width: 26%; border: Black 1px solid;">
                                                                    Activated
                                                                </td>
                                                                <td style="width: 2%; border: Black 1px solid;">
                                                                    :
                                                                </td>
                                                                <td align="center" style="width: 12%; border: Black 1px solid;">
                                                                    <asp:Label ID="Label26" runat="server"></asp:Label>
                                                                </td>
                                                                <td align="center" style="width: 12%; border: Black 1px solid;">
                                                                    <a href="javascript:;" id="aACTL2" runat="server"> <asp:Label ID="Label27" runat="server"></asp:Label></a>
                                                                </td>
                                                                <td align="center" style="width: 12%; border: Black 1px solid;">
                                                                    <a href="javascript:;" id="aACTTOTL2" runat="server"> <asp:Label ID="Label28" runat="server"></asp:Label></a>
                                                                </td>
                                                                <td align="center" style="width: 12%; border: Black 1px solid;">
                                                                    <asp:Label ID="Label29" runat="server"></asp:Label>
                                                                </td>
                                                                <td align="center" style="width: 12%; border: Black 1px solid;">
                                                                    <a href="javascript:;" id="aACTR2" runat="server">   <asp:Label ID="Label30" runat="server"></asp:Label></a>
                                                                </td>
                                                                <td align="center" style="width: 12%; border: Black 1px solid;">
                                                                    <a href="javascript:;" id="aACTTOTR2" runat="server">  <asp:Label ID="Label31" runat="server"></asp:Label></a>
                                                                </td>
                                                            </tr>
                                                            <tr>
                                                                <td style="width: 26%; border: Black 1px solid;">
                                                                    PV
                                                                </td>
                                                                <td style="width: 2%; border: Black 1px solid;">
                                                                    :
                                                                </td>
                                                                <td align="center" style="width: 12%; border: Black 1px solid;">
                                                                    <asp:Label ID="Label32" runat="server"></asp:Label>
                                                                </td>
                                                                <td align="center" style="width: 12%; border: Black 1px solid;">
                                                                    <a href="javascript:;" id="aL2" runat="server"> <asp:Label ID="Label33" runat="server"></asp:Label></a>
                                                                </td>
                                                                <td align="center" style="width: 12%; border: Black 1px solid;">
                                                                    <a href="javascript:;" id="aTOTL3" runat="server">  <asp:Label ID="Label34" runat="server"></asp:Label></a>
                                                                </td>
                                                                <td align="center" style="width: 12%; border: Black 1px solid;">
                                                                    <asp:Label ID="Label35" runat="server"></asp:Label>
                                                                </td>
                                                                <td align="center" style="width: 12%; border: Black 1px solid;">
                                                                    <a href="javascript:;" id="aR3" runat="server"> <asp:Label ID="Label36" runat="server"></asp:Label></a>
                                                                </td>
                                                                <td align="center" style="width: 12%; border: Black 1px solid;">
                                                                    <a href="javascript:;" id="atot4" runat="server">
                                                                        <asp:Label ID="Label37" runat="server"></asp:Label></a>
                                                                </td>
                                                            </tr>
                                                        </table>
                                                    </td>
                                                </tr>
                                                <tr>
                                                    <td align="center" style="height: 10px; background-color: Black; color: White;">
                                                        Last Purchasing
                                                    </td>
                                                </tr>
                                                <tr>
                                                    <td align="center" style="width: 100%;">
                                                        <%-- <table width="100%" cellspacing="0" style="font-size: 10px;" cellpadding="0">
                                                            <tr style="border: Black 1px solid;">
                                                                <td style="border-right: Black 1px solid;" align="center">
                                                                    #
                                                                </td>
                                                                <td style="border-right: Black 1px solid;" align="center">
                                                                    <b>INV No.</b>
                                                                </td>
                                                                <td style="border-right: Black 1px solid;" align="center">
                                                                    <b>INV Date</b>
                                                                </td>
                                                                <td style="border-right: Black 1px solid;" align="center">
                                                                    <b>Amount</b>
                                                                </td>
                                                                <td style="border-right: Black 1px solid;" align="center">
                                                                    <b>BV</b>
                                                                </td>
                                                                <td style="border-right: Black 1px solid;" align="center">
                                                                    <b>PV</b>
                                                                </td>
                                                            </tr>
                                                        </table>--%>
                                                        <asp:GridView ID="GridView2" runat="server" AutoGenerateColumns="False" Font-Size="Smaller"
                                                            Width="100%">
                                                            <RowStyle HorizontalAlign="Center" Width="80%" Wrap="True" />
                                                            <Columns>
                                                                <asp:TemplateField HeaderText="#">
                                                                    <ItemTemplate>
                                                                        <%# Container.DataItemIndex+1 %>
                                                                    </ItemTemplate>
                                                                    <ItemStyle Width="20%" Height="8px" />
                                                                </asp:TemplateField>
                                                                <asp:TemplateField HeaderText="INV No.">
                                                                    <ItemTemplate>
                                                                        <asp:Label ID="lblamount4" Text='<%# Eval("invno1") %>' runat="server"></asp:Label>
                                                                    </ItemTemplate>
                                                                    <ItemStyle Width="20%" Height="8px" />
                                                                </asp:TemplateField>
                                                                <asp:TemplateField HeaderText="INV Date">
                                                                    <ItemTemplate>
                                                                        <asp:Label ID="lblamount" Text='<%# Eval("invdate","{0:dd/MM/yyyy}") %>' runat="server"></asp:Label>
                                                                    </ItemTemplate>
                                                                    <ItemStyle Width="20%" Height="8px" />
                                                                </asp:TemplateField>
                                                                <asp:TemplateField HeaderText="Amount">
                                                                    <ItemTemplate>
                                                                        <asp:Label ID="lblamount3" Text='<%# Eval("totalamount","{0:f}") %>' runat="server"></asp:Label>
                                                                    </ItemTemplate>
                                                                    <ItemStyle Width="20%" Height="8px" />
                                                                </asp:TemplateField>
                                                               <%-- <asp:TemplateField HeaderText="BV">
                                                                    <ItemTemplate>
                                                                        <asp:Label ID="lblamount2" Text='<%# Eval("totalbv","{0:f}") %>' runat="server"></asp:Label>
                                                                    </ItemTemplate>
                                                                    <ItemStyle Width="20%" Height="8px" />
                                                                </asp:TemplateField>--%>
                                                                <asp:TemplateField HeaderText="PV">
                                                                    <ItemTemplate>
                                                                        <asp:Label ID="lblamount1" Text='<%# Eval("totalpv","{0:f}") %>' runat="server"></asp:Label>
                                                                    </ItemTemplate>
                                                                    <ItemStyle Width="20%" Height="8px" />
                                                                </asp:TemplateField>
                                                            </Columns>
                                                            <HeaderStyle Wrap="False" />
                                                            <PagerSettings />
                                                            <RowStyle />
                                                            <AlternatingRowStyle />
                                                        </asp:GridView>
                                                    </td>
                                                </tr>
                                            </table>
                                        </td>
                                        <td align="center" style="width: 30%;">
                                        </td>
                                        <td align="center" style="width: 30%;">
                                            <table cellpadding="0" cellspacing="0" style="border-right: Black 1px solid; border-top: Black 1px solid;
                                                border-left: Black 1px solid; width: 100%; font-size: 11px; border-bottom: Black 1px solid;
                                                height: 90px; color: black;">
                                                <tr>
                                                    <td align="center" style="height: 10px; background-color: Black; color: White;">
                                                        <span style="float: left; color: white; font-weight: bolder;">&nbsp;&nbsp;<asp:ImageButton
                                                            ID="Img3" Height="20px" Width="20px" runat="server" OnClick="Img2_Click" /></span><span
                                                                style="float: none; color: white; font-weight: bolder;">
                                                                <asp:LinkButton ID="Label38" runat="server" ForeColor="White" OnClick="lblname1_Click"></asp:LinkButton>&nbsp;&nbsp;</span>
                                                    </td>
                                                </tr>
                                                <tr>
                                                    <td style="width: 100%" valign="top">
                                                        <table style="width: 100%; height: 100%; font-size: 10px;" cellpadding="3" cellspacing="0">
                                                            <tr style="background-color: #b0c4de; color: Maroon">
                                                                <td align="left" style="width: 50px; color: black; height: 14px">
                                                                    <b>Sp. Name</b>
                                                                </td>
                                                                <td width="1px" align="center" style="height: 12px; border-left: Black 1px solid;">
                                                                    :
                                                                </td>
                                                                <td align="left" colspan="8" style="height: 12px; color: black; border-left: Black 1px solid;">
                                                                    <asp:Label ID="Label41" runat="server"></asp:Label>
                                                                </td>
                                                            </tr>
                                                            <tr style="background-color: #b0c4de; color: Maroon;">
                                                                <td align="left" style="width: 50px; color: black; height: 14px">
                                                                    <b>Location</b>
                                                                </td>
                                                                <td width="1px" align="center" style="height: 12px; border-left: Black 1px solid;">
                                                                    :
                                                                </td>
                                                                <td align="left" colspan="4" style="height: 12px; color: black; border-left: Black 1px solid;">
                                                                    <asp:Label ID="Label39" runat="server"></asp:Label>
                                                                </td>
                                                                <td align="left" colspan="4" style="height: 12px; color: black;">
                                                                    <asp:Label ID="Label40" runat="server"></asp:Label>
                                                                </td>
                                                            </tr>
                                                        </table>
                                                    </td>
                                                </tr>
                                                <tr>
                                                    <td align="left" style="height: 10px; background-color: Black; color: White;">
                                                        &nbsp;Group B: Volume Details
                                                    </td>
                                                </tr>
                                                <tr>
                                                    <td align="center" style="width: 100%;">
                                                        <table width="100%" style="font-size: 10px;" cellspacing="0" cellpadding="0">
                                                            <tr>
                                                                <td style="width: 26%; border-left: Black 1px solid; border-top: Black 1px solid;
                                                                    border-right: Black 1px solid;">
                                                                    &nbsp;
                                                                </td>
                                                                <td style="width: 2%; border-top: Black 1px solid;">
                                                                </td>
                                                                <td align="center" style="border-top: Black 1px solid; border-right: Black 1px solid;" colspan="3">
                                                                    Group A
                                                                </td>
                                                                <td align="center" style="border-top: Black 1px solid;" colspan="3">
                                                                    Group B
                                                                </td>
                                                            </tr>
                                                            <tr>
                                                                <td style="width: 26%; border: Black 1px solid;">
                                                                    Member
                                                                </td>
                                                                <td style="width: 2%; border: Black 1px solid;">
                                                                </td>
                                                                <td align="center" style="width: 12%; border: Black 1px solid;">
                                                                    Previous
                                                                </td>
                                                                <td align="center" style="width: 12%; border: Black 1px solid;">
                                                                    Current
                                                                </td>
                                                                <td align="center" style="width: 12%; border: Black 1px solid;">
                                                                    Total
                                                                </td>
                                                                <td align="center" style="width: 12%; border: Black 1px solid;">
                                                                    Previous
                                                                </td>
                                                                <td align="center" style="width: 12%; border: Black 1px solid;">
                                                                    Current
                                                                </td>
                                                                <td align="center" style="width: 12%; border: Black 1px solid;">
                                                                    Total
                                                                </td>
                                                            </tr>
                                                            <tr>
                                                                <td style="width: 26%; border: Black 1px solid;">
                                                                    KYC
                                                                </td>
                                                                <td style="width: 2%; border: Black 1px solid;">
                                                                    :
                                                                </td>
                                                                <td align="center" style="width: 12%; border: Black 1px solid;">
                                                                    <asp:Label ID="Label42" runat="server"></asp:Label>
                                                                </td>
                                                                <td align="center" style="width: 12%; border: Black 1px solid;">
                                                                    <asp:Label ID="Label43" runat="server"></asp:Label>
                                                                </td>
                                                                <td align="center" style="width: 12%; border: Black 1px solid;">
                                                                    <asp:Label ID="Label44" runat="server"></asp:Label>
                                                                </td>
                                                                <td align="center" style="width: 12%; border: Black 1px solid;">
                                                                    <asp:Label ID="Label45" runat="server"></asp:Label>
                                                                </td>
                                                                <td align="center" style="width: 12%; border: Black 1px solid;">
                                                                    <asp:Label ID="Label46" runat="server"></asp:Label>
                                                                </td>
                                                                <td align="center" style="width: 12%; border: Black 1px solid;">
                                                                    <asp:Label ID="Label59" runat="server"></asp:Label>
                                                                </td>
                                                            </tr>
                                                            <tr>
                                                                <td style="width: 26%; border: Black 1px solid;">
                                                                    Activated
                                                                </td>
                                                                <td style="width: 2%; border: Black 1px solid;">
                                                                    :
                                                                </td>
                                                                <td align="center" style="width: 12%; border: Black 1px solid;">
                                                                    <asp:Label ID="Label47" runat="server"></asp:Label>
                                                                </td>
                                                                <td align="center" style="width: 12%; border: Black 1px solid;">
                                                                    <a href="javascript:;" id="aACTL3" runat="server">
                                                                        <asp:Label ID="Label48" runat="server"></asp:Label></a>
                                                                </td>
                                                                <td align="center" style="width: 12%; border: Black 1px solid;">
                                                                    <a href="javascript:;" id="aACTTOTL3" runat="server"> <asp:Label ID="Label49" runat="server"></asp:Label></a>
                                                                </td>
                                                                <td align="center" style="width: 12%; border: Black 1px solid;">
                                                                    <asp:Label ID="Label50" runat="server"></asp:Label>
                                                                </td>
                                                                <td align="center" style="width: 12%; border: Black 1px solid;">
                                                                    <a href="javascript:;" id="aACTR3" runat="server"> <asp:Label ID="Label51" runat="server"></asp:Label></a>
                                                                </td>
                                                                <td align="center" style="width: 12%; border: Black 1px solid;">
                                                                    <a href="javascript:;" id="aACTTOTR3" runat="server">  <asp:Label ID="Label52" runat="server"></asp:Label></a>
                                                                </td>
                                                            </tr>
                                                            <tr>
                                                                <td style="width: 26%; border: Black 1px solid;">
                                                                    PV
                                                                </td>
                                                                <td style="width: 2%; border: Black 1px solid;">
                                                                    :
                                                                </td>
                                                                <td align="center" style="width: 12%; border: Black 1px solid;">
                                                                    <asp:Label ID="Label53" runat="server"></asp:Label>
                                                                </td>
                                                                <td align="center" style="width: 12%; border: Black 1px solid;">
                                                                    <a href="javascript:;" id="aL4" runat="server"> <asp:Label ID="Label54" runat="server"></asp:Label></a>
                                                                </td>
                                                                <td align="center" style="width: 12%; border: Black 1px solid;">
                                                                    <a href="javascript:;" id="AtotL5" runat="server"> <asp:Label ID="Label55" runat="server"></asp:Label></a>
                                                                </td>
                                                                <td align="center" style="width: 12%; border: Black 1px solid;">
                                                                    <asp:Label ID="Label56" runat="server"></asp:Label>
                                                                </td>
                                                                <td align="center" style="width: 12%; border: Black 1px solid;">
                                                                    <a href="javascript:;" id="aR5" runat="server">  <asp:Label ID="Label57" runat="server"></asp:Label></a>
                                                                </td>
                                                                <td align="center" style="width: 12%; border: Black 1px solid;">
                                                                    <a href="javascript:;" id="aTOTR7" runat="server"> <asp:Label ID="Label58" runat="server"></asp:Label></a>
                                                                </td>
                                                            </tr>
                                                        </table>
                                                    </td>
                                                </tr>
                                                <tr>
                                                    <td align="center" style="height: 10px; background-color: Black; color: White;">
                                                        Last Purchasing
                                                    </td>
                                                </tr>
                                                <tr>
                                                    <td align="center" style="width: 100%;">
                                                        <%--   <table width="100%" cellspacing="0" style="font-size: 10px;" cellpadding="0">
                                                            <tr style="border: Black 1px solid;">
                                                                <td style="border-right: Black 1px solid;" align="center">
                                                                    #
                                                                </td>
                                                                <td style="border-right: Black 1px solid;" align="center">
                                                                    <b>INV No.</b>
                                                                </td>
                                                                <td style="border-right: Black 1px solid;" align="center">
                                                                    <b>INV Date</b>
                                                                </td>
                                                                <td style="border-right: Black 1px solid;" align="center">
                                                                    <b>Amount</b>
                                                                </td>
                                                                <td style="border-right: Black 1px solid;" align="center">
                                                                    <b>BV</b>
                                                                </td>
                                                                <td style="border-right: Black 1px solid;" align="center">
                                                                    <b>PV</b>
                                                                </td>
                                                            </tr>
                                                        </table>--%>
                                                        <asp:GridView ID="GridView3" runat="server" AutoGenerateColumns="False" Font-Size="Smaller"
                                                            Width="100%">
                                                            <RowStyle HorizontalAlign="Center" Width="80%" Wrap="True" />
                                                            <Columns>
                                                                <asp:TemplateField HeaderText="#">
                                                                    <ItemTemplate>
                                                                        <%# Container.DataItemIndex+1 %>
                                                                    </ItemTemplate>
                                                                    <ItemStyle Width="20%" Height="8px" />
                                                                </asp:TemplateField>
                                                                <asp:TemplateField HeaderText="INV No.">
                                                                    <ItemTemplate>
                                                                        <asp:Label ID="lblamount4" Text='<%# Eval("invno1") %>' runat="server"></asp:Label>
                                                                    </ItemTemplate>
                                                                    <ItemStyle Width="20%" Height="8px" />
                                                                </asp:TemplateField>
                                                                <asp:TemplateField HeaderText="INV Date">
                                                                    <ItemTemplate>
                                                                        <asp:Label ID="lblamount" Text='<%# Eval("invdate","{0:dd/MM/yyyy}") %>' runat="server"></asp:Label>
                                                                    </ItemTemplate>
                                                                    <ItemStyle Width="20%" Height="8px" />
                                                                </asp:TemplateField>
                                                                <asp:TemplateField HeaderText="Amount">
                                                                    <ItemTemplate>
                                                                        <asp:Label ID="lblamount3" Text='<%# Eval("totalamount","{0:f}") %>' runat="server"></asp:Label>
                                                                    </ItemTemplate>
                                                                    <ItemStyle Width="20%" Height="8px" />
                                                                </asp:TemplateField>
                                                             <%--   <asp:TemplateField HeaderText="BV">
                                                                    <ItemTemplate>
                                                                        <asp:Label ID="lblamount2" Text='<%# Eval("totalbv","{0:f}") %>' runat="server"></asp:Label>
                                                                    </ItemTemplate>
                                                                    <ItemStyle Width="20%" Height="8px" />
                                                                </asp:TemplateField>--%>
                                                                <asp:TemplateField HeaderText="PV">
                                                                    <ItemTemplate>
                                                                        <asp:Label ID="lblamount1" Text='<%# Eval("totalpv","{0:f}") %>' runat="server"></asp:Label>
                                                                    </ItemTemplate>
                                                                    <ItemStyle Width="20%" Height="8px" />
                                                                </asp:TemplateField>
                                                            </Columns>
                                                            <HeaderStyle Wrap="False" />
                                                            <PagerSettings />
                                                            <RowStyle />
                                                            <AlternatingRowStyle />
                                                        </asp:GridView>
                                                    </td>
                                                </tr>
                                            </table>
                                        </td>
                                        <td align="center" style="width: 5%;">
                                        </td>
                                    </tr>
                                </tbody>
                            </table>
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
    </div>
</asp:Content>
