<%@ Page Title="" Language="C#" MasterPageFile="~/SP/dynamicBF.master" AutoEventWireup="true"
    CodeFile="ConfirmOrder.aspx.cs" Inherits="SP_ConfirmOrder" %>

<%@ Register Assembly="AjaxControlToolkit" Namespace="AjaxControlToolkit" TagPrefix="cc1" %>
<asp:Content ID="Content1" ContentPlaceHolderID="ContentPlaceHolder1" runat="Server">
    <style type="text/css">
        .leftspace
        {
            padding-left: 17px;
        }
        
        .rightspace
        {
            padding-right: 17px;
        }
    </style>
    <div class="content_pane_top">
        <div class="content_pane_top_right">
            <div class="content_pane_mid">
                <div class="content_pane_top_head">
                </div>
                <div class="content_pane_top_status">
                    <strong>Order Report</strong>
                </div>
                <div class="content_pane_top_sep">
                </div>
            </div>
        </div>
    </div>
    <tr>
        <td align="center">
            <table id="printT" runat="server" align="center" bgcolor="white" class="" cellpadding="0"
                cellspacing="0" style="width: 100%; padding-top: 10px">
                <tr>
                    <td align="center" style="width: 98%; height: 55px;" valign="top" colspan="3">
                        <table width="95%" class="table_pdp" style="padding-bottom: 2px; padding-top: 2px">
                            <tr>
                                <td height="30px" align="center" style="width: 10%; box-shadow: inset 0px 0px 8px #90B6D8;
                                    border: 1px solid #0099CC;">
                                    Filter :
                                    <%--  <asp:ImageButton ID="tbcreate" runat="server" CssClass="button" ImageUrl="~/images/create.gif"
                                        OnClick="tbcreate_Click" />--%><br />
                                </td>
                                <td height="15px" valign="middle" align="right" style="padding-left: 15px; padding-top: 5px;
                                    width: 20%;">
                                    <asp:TextBox ID="txtusername" runat="server" Font-Size="10px" Width="135px" placeholder="Enter User ID/Unique ID"></asp:TextBox>
                                </td>
                                <td height="16px" valign="middle" align="right" style="padding-left: 15px; padding-top: 5px;
                                    width: 20%;">
                                    <asp:TextBox ID="txtorderno" runat="server" Font-Size="10px" Width="135px" placeholder="Enter Order No."></asp:TextBox>
                                </td>
                                <td style="width: 19%;" align="right">
                                    <asp:TextBox ID="txtfromdate" runat="server" Font-Size="10px" Width="115px"></asp:TextBox>
                                    <asp:ImageButton ID="ImageButton1" runat="server" ImageUrl="~/SP/images/Calendar.gif"
                                        OnClientClick="return false" return="false" />
                                    <cc1:CalendarExtender ID="CalendarExtender21" runat="server" Format="dd/MM/yyyy"
                                        PopupButtonID="ImageButton1" PopupPosition="BottomLeft" TargetControlID="txtfromdate">
                                    </cc1:CalendarExtender>
                                </td>
                                <td style="width: 19%;" align="center">
                                    <asp:TextBox ID="txttodate" runat="server" Font-Size="10px" Width="115px"></asp:TextBox>
                                    <asp:ImageButton ID="ImageButton4" runat="server" ImageUrl="~/SP/images/Calendar.gif"
                                        OnClientClick="return false" return="false" />
                                    <cc1:CalendarExtender ID="CalendarExtender22" runat="server" Format="dd/MM/yyyy"
                                        PopupButtonID="ImageButton4" TargetControlID="txttodate" PopupPosition="BottomLeft">
                                    </cc1:CalendarExtender>
                                </td>
                                <td align="left" style="width: 24%; padding-right: 20px; padding-top: 4px;" valign="middle">
                                    <asp:ImageButton ID="btnSearch" ValidationGroup="g1" runat="server" ImageUrl="images/but_submit.gif"
                                        Text="Search" Style="height: 17px" />&nbsp;&nbsp
                                    <%--  <asp:ImageButton ID="btnReset" runat="server" ImageUrl="images/buts_reset.gif" Text="Reset"
                                        Style="height: 17px" />--%>
                                </td>
                                <%--<td align="left" style="width: 4%; padding-right: 20px; padding-top: 4px;" valign="middle">
                                    <asp:ImageButton ID="imageexcel" Style="margin-left: 50px;" runat="server" ImageUrl="~/images/Excel-32-d.gif"
                                        ToolTip="Export To Excel" OnClick="imageexcel_Click" />
                                </td>--%>
                            </tr>
                        </table>
                    </td>
                </tr>
            </table>
        </td>
    </tr>
    <div class="content_pane_cont" id="contentPane">
        <div class="div_form" style="max-height: 600px;">
            <table style="border: 1px solid #CAEEF3; width: 100%;" cellpadding="0" cellspacing="0">
                <tr>
                    <td colspan="2">
                        <br />
                        <br />
                    </td>
                </tr>
                <tr>
                    <td colspan="2" align="center">
                        <asp:GridView ID="gvLastTransaction" runat="server" AutoGenerateColumns="False" Width="100%"
                            EmptyDataText="Oops No Record Found !!" OnRowCommand="gvLastTransaction_RowCommand"
                            OnRowDataBound="gvLastTransaction_RowDataBound" AllowPaging="True" AllowSorting="True"
                            OnPageIndexChanged="gvLastTransaction_PageIndexChanged" OnPageIndexChanging="gvLastTransaction_PageIndexChanging"
                            PageSize="25" ShowFooter="True">
                            <Columns>
                                <asp:TemplateField HeaderText="#" HeaderStyle-HorizontalAlign="Left">
                                    <HeaderStyle HorizontalAlign="Left" CssClass="leftspace" />
                                    <ItemStyle HorizontalAlign="Left" CssClass="leftspace" />
                                    <ItemTemplate>
                                        <asp:Label ID="Label1" runat="server" Text="<%# Container.DataItemIndex+1 %>"></asp:Label>
                                    </ItemTemplate>
                                </asp:TemplateField>
                                <asp:TemplateField HeaderText="User ID/Unique ID" HeaderStyle-HorizontalAlign="Left">
                                    <HeaderStyle HorizontalAlign="Left" CssClass="leftspace" />
                                    <ItemStyle HorizontalAlign="Left" CssClass="leftspace" />
                                    <ItemTemplate>
                                        <asp:Label ID="lblorderno" runat="server" Visible="false" Text='<%#Eval("orderno")%>'></asp:Label>
                                        <%--  <asp:Label ID="lblRmpoid" runat="server" Visible="false" Text='<%#Eval("Rmpoid")%>'></asp:Label>--%>
                                        <asp:Label ID="lblagentid" runat="server"></asp:Label>
                                        <asp:HiddenField ID="hf" runat="server" Value='<%#Eval("regno")%>' />
                                        <asp:HiddenField ID="hdfieldmpoid" runat="server" Value='<%#Eval("mpoid")%>' />
                                        <asp:HiddenField ID="hfcustid" runat="server" Value='<%#Eval("custid")%>' />
                                        <%-- <asp:HiddenField ID="dhsubcriptionid" runat="server" Value='<%#Eval("SubID")%>' />--%>
                                    </ItemTemplate>
                                </asp:TemplateField>
                                <asp:TemplateField HeaderText="Order No." HeaderStyle-HorizontalAlign="Left">
                                    <HeaderStyle HorizontalAlign="Left" CssClass="leftspace" />
                                    <ItemStyle HorizontalAlign="Left" CssClass="leftspace" />
                                    <ItemTemplate>
                                        <%--  <a href='<%# Eval("UrlO") %>' target="_blank" rel="gb_page_center[1100,850]">--%>
                                        <asp:Label ID="lblorderNumber" runat="server" Font-Bold="false" Text='<%#Eval("Orderno")%>'
                                            ForeColor="Blue"></asp:Label>
                                        <%-- </a>--%>
                                    </ItemTemplate>
                                </asp:TemplateField>
                                <asp:TemplateField HeaderText="Invoice No." HeaderStyle-HorizontalAlign="Left">
                                    <HeaderStyle HorizontalAlign="Left" CssClass="leftspace" />
                                    <ItemStyle HorizontalAlign="Left" CssClass="leftspace" />
                                    <ItemTemplate>
                                        <asp:Label ID="lblinvoiceno" runat="server" Font-Bold="false" Text='<%#Eval("invno")%>'
                                            ForeColor="Blue"></asp:Label>
                                    </ItemTemplate>
                                </asp:TemplateField>
                                <asp:TemplateField HeaderText="Payment Mode" HeaderStyle-HorizontalAlign="Left">
                                    <HeaderStyle HorizontalAlign="Left" CssClass="leftspace" />
                                    <ItemStyle HorizontalAlign="Left" CssClass="leftspace" />
                                    <ItemTemplate>
                                        <asp:Label ID="lblpaymode" runat="server" Text='<%# Eval("paymentmode") %>'></asp:Label>
                                    </ItemTemplate>
                                </asp:TemplateField>
                                <asp:TemplateField HeaderText="Order Date">
                                    <HeaderStyle HorizontalAlign="Left" CssClass="leftspace" />
                                    <ItemStyle HorizontalAlign="Left" CssClass="leftspace" />
                                    <ItemTemplate>
                                        <asp:Label ID="lblorderdate" runat="server" Text='<%# Eval("orderdate") %>'></asp:Label>
                                    </ItemTemplate>
                                </asp:TemplateField>
                                <asp:BoundField DataField="Mobile" HeaderText="Mobile">
                                    <HeaderStyle HorizontalAlign="Left" CssClass="leftspace" />
                                    <ItemStyle HorizontalAlign="Left" CssClass="leftspace" />
                                </asp:BoundField>
                                <%-- <asp:TemplateField HeaderText="Discount" HeaderStyle-HorizontalAlign="Right">
                                    <HeaderStyle HorizontalAlign="Right" CssClass="leftspace" />
                                    <ItemStyle HorizontalAlign="Right" CssClass="leftspace" />
                                    <ItemTemplate>
                                        <asp:Label ID="lbldiscount" runat="server" Text='<%# Eval("companydiscount","{0:f}") %>' />
                                    </ItemTemplate>
                                </asp:TemplateField>--%>
                                <asp:TemplateField HeaderText="Tax Amount" HeaderStyle-HorizontalAlign="Right">
                                    <HeaderStyle HorizontalAlign="Right" CssClass="leftspace" />
                                    <ItemStyle HorizontalAlign="Right" CssClass="leftspace" />
                                    <ItemTemplate>
                                        <asp:Label ID="lbltax" runat="server" Text='<%# Eval("taxAmount","{0:f}") %>' />
                                    </ItemTemplate>
                                </asp:TemplateField>
                                <asp:TemplateField HeaderText="Retail BV" HeaderStyle-HorizontalAlign="Right">
                                    <HeaderStyle HorizontalAlign="Right" CssClass="leftspace" />
                                    <ItemStyle HorizontalAlign="Right" CssClass="leftspace" />
                                    <ItemTemplate>
                                        <asp:HyperLink ID="lnktotalamt" runat="server" Text='<%# Eval("totalbv","{0:f}") %>' />
                                    </ItemTemplate>
                                </asp:TemplateField>
                                <asp:TemplateField HeaderText="Bill Amount" HeaderStyle-HorizontalAlign="Right">
                                    <HeaderStyle HorizontalAlign="Right" CssClass="leftspace" />
                                    <ItemStyle HorizontalAlign="Right" CssClass="leftspace" />
                                    <ItemTemplate>
                                        <asp:HyperLink ID="hylkoffer" runat="server" ToolTip="Print Receipt" Target="_blank"><%# Eval("TotalAmount", "{0:f}")%></asp:HyperLink>
                                        <%--     <asp:Label ID="lblbillamt" runat="server" Text='<%# Eval("totalamount","{0:f}") %>' />--%>
                                    </ItemTemplate>
                                </asp:TemplateField>
                                <asp:TemplateField HeaderText="Status" ItemStyle-HorizontalAlign="Center">
                                    <HeaderStyle HorizontalAlign="Left" CssClass="leftspace" />
                                    <ItemStyle HorizontalAlign="Left" CssClass="leftspace" />
                                    <ItemTemplate>
                                        <a href='<%# Eval("Url") %>' target="_blank">
                                            <asp:HyperLink ID="LinkButton3" runat="server" Font-Bold="true" CommandName="confirm"
                                                CommandArgument='<%# Eval("mpoid") %>' NavigateUrl='<%# Eval("mpoid", 
                                                              "~/SP/ConfirmOrderDetails.aspx?id={0}") %>' Text='<%# Bind("status") %>'
                                                Target="_blank"></asp:HyperLink>
                                        </a>
                                    </ItemTemplate>
                                </asp:TemplateField>
                            </Columns>
                            <HeaderStyle BackColor="#CAEEF3" />
                            <RowStyle BackColor="" />
                            <AlternatingRowStyle />
                        </asp:GridView>
                    </td>
                </tr>
            </table>
            <br />
        </div>
    </div>
</asp:Content>
