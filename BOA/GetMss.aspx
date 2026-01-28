<%@ Page Language="C#" AutoEventWireup="true" CodeFile="GetMss.aspx.cs" Inherits="BOA_GetMss" %>

<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<html xmlns="http://www.w3.org/1999/xhtml">
<head id="Head1" runat="server">
    <title>
        <%=ConfigurationManager.AppSettings["titleBar"].ToString() %>
    </title>
</head>
<body>
    <form id="form1" runat="server">
  
        <table cellpadding="0" cellspacing="0"  class="infoTable" style="width: 100%; ">
            <tr>
                <td align="center" style="padding: 20px;">
                    <table width="100%">
                        <thead>
                            <tr>
                                <td align="center" colspan="2">
                                    <b>Related Documents</b>
                                    <hr />
                                </td>
                            </tr>
                        </thead>
                        <tbody>
                            <tr>
                                <td align="center" style="width: 100%;">
                                    <asp:GridView ID="GridView1" runat="server" AutoGenerateColumns="false" GridLines="Both"
                                        EmptyDataText="Pending Dispatch !!" HorizontalAlign="Left" Width="100%" PagerStyle-HorizontalAlign="Center"
                                        PagerStyle-CssClass="repEven" AllowPaging="true" PageSize="10" HeaderStyle-CssClass="header"
                                        OnRowDataBound="GridView1_RowDataBound">
                                        <Columns>
                                            <asp:TemplateField HeaderText="Sl.No.">
                                                <ItemTemplate>
                                                    <%# Container.DataItemIndex+1 %>
                                                </ItemTemplate>
                                            </asp:TemplateField>
                                            <asp:TemplateField HeaderText="D.No.">
                                                <ItemTemplate>
                                                    <a id="angrHyperdispatch" runat="server" target="_blank">
                                                        <%# Eval("NoteCode")%>
                                                        <asp:Label ID="lblredeid" runat="server" Visible="false" Text='<%# Eval("RE_DE_ID")%>'></asp:Label>
                                                        <asp:Label ID="lblNoteCode" runat="server" Visible="false" Text='<%# Eval("NoteCode")%>'></asp:Label>
                                                    </a>
                                                </ItemTemplate>
                                            </asp:TemplateField>
                                            <asp:TemplateField HeaderText="Shipped">
                                                <ItemTemplate>
                                                    <a id="angrHypership" runat="server" target="_blank">
                                                        <asp:Label ID="lblship" runat="server" Text="Generate" Target="_blank"></asp:Label></a>
                                                </ItemTemplate>
                                                <ItemStyle HorizontalAlign="Center" />
                                            </asp:TemplateField>
                                            <asp:TemplateField HeaderText="Invoice">
                                                <ItemTemplate>
                                                    <a id="grdAnchorInvoice" runat="server" target="_blank">
                                                        <asp:Label ID="lblinvoice" runat="server"></asp:Label>
                                                    </a>
                                                </ItemTemplate>
                                                <ItemStyle HorizontalAlign="Center" />
                                            </asp:TemplateField>
                                            <asp:TemplateField HeaderText="Receiving Note">
                                                <ItemTemplate>
                                                    <a id="angrHyperrev" runat="server" target="_blank">
                                                        <asp:Label ID="HpyLinkofReceiving" runat="server" Text="Generate"></asp:Label></a>
                                                </ItemTemplate>
                                                <ItemStyle HorizontalAlign="Center" />
                                            </asp:TemplateField>
                                            <asp:TemplateField HeaderText="Status">
                                                <ItemTemplate>
                                                    <asp:Label ID="lblstatus" runat="server" Text='<%# Eval("Status") %>'></asp:Label>
                                                </ItemTemplate>
                                                <ItemStyle HorizontalAlign="Center" />
                                            </asp:TemplateField>
                                        </Columns>
                                        <FooterStyle CssClass="repEven" />
                                        <HeaderStyle CssClass="repHeader" Wrap="False" />
                                        <RowStyle CssClass="repOdd" />
                                        <AlternatingRowStyle CssClass="repEven" />
                                    </asp:GridView>
                                </td>
                            </tr>
                        </tbody>
                    </table>
                </td>
            </tr>
        </table>

    </form>
</body>
</html>

