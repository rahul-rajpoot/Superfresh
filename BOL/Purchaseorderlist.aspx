<%@ Page Title="" Language="C#" MasterPageFile="~/BOL/Locmaster.master" AutoEventWireup="true"
    CodeFile="Purchaseorderlist.aspx.cs" Inherits="HO_Purchaseproductlist" %>

<%@ Register Assembly="AjaxControlToolkit" Namespace="AjaxControlToolkit" TagPrefix="cc1" %>
<asp:Content ID="Content1" ContentPlaceHolderID="ContentPlaceHolder1" runat="Server">
    <script type="text/javascript" charset="utf-8">
        jQuery.fn.dataTableExt.oSort['string-case-asc'] = function (x, y) {
            return ((x < y) ? -1 : ((x > y) ? 1 : 0));
        };

        jQuery.fn.dataTableExt.oSort['string-case-desc'] = function (x, y) {
            return ((x < y) ? 1 : ((x > y) ? -1 : 0));
        };

        $(document).ready(function () {
            hscroll = "useMinHeight";
            $('#tblDataTables').dataTable({
                "bJQueryUI": true,
                "bProcessing": true,
                "sPaginationType": "full_numbers",
                "aaSorting": [[0, 'asc']],
                "aoColumnDefs": [
						{ "sType": 'string-case', "aTargets": [10] }
					],
                "aoColumns": [
                                null,
                                null,
                                null,
                                null,
                                null,
                                null,
                                null,
                                null,
                                null,
                                null,
                                { "bSortable": false }
                                ]
            });
        });

    </script>
    <style>
        width.
        {
            width: 20px;
            border: 1px solid black;
        }
        .ajax__calendar_container
        {
            z-index:1000;}
    </style>
    <div class="content_pane_top">
        <div class="content_pane_top_right">
            <div class="content_pane_mid">
                <div class="content_pane_top_head">
                </div>
                <div class="content_pane_top_status">
                    Purchase Order List
                </div>
                <div class="content_pane_top_sep">
                </div>
            </div>
        </div>
    </div>
    <div class="content_pane_cont" id="contentPane" align="center">
        <table id="printT" align="center" bgcolor="white" width="95%" class="" cellpadding="0"
            cellspacing="0" style="width: 100%;">
            <tr>
                <td align="center" style="width: 100%; height: 100px;" valign="middle" colspan="3">
                    <table width="98%" class="table_pdp">
                        <tr>
                          <td height="30px" align="left" style="padding-left: 15px; width: 10%;" class="table_pdp">
                                 Filter:
                            </td>
                            <td height="30px" align="left" style="padding-left: 15px; width: 15%;">
                                <asp:DropDownList ID="ddvendor" runat="server" Width="130px">
                                </asp:DropDownList>
                            </td>
                            <td style="width: 15%;" valign="middle">
                                <asp:TextBox ID="txtfromdate" runat="server" Font-Size="11px" Width="80px"></asp:TextBox>
                                <asp:ImageButton ID="ImageButton2" runat="server" ImageUrl="~/images/Calendar.gif"
                                    OnClientClick="return false" return="false" />
                                <cc1:CalendarExtender ID="CalendarExtender2" runat="server" Format="dd/MM/yyyy" PopupButtonID="ImageButton2"
                                    PopupPosition="BottomLeft" TargetControlID="txtfromdate">
                                </cc1:CalendarExtender>
                            </td>
                            <td height="30px" align="left" style="width: 15%;">
                                <asp:TextBox ID="txttodate" runat="server" Font-Size="11px" Width="80px"></asp:TextBox>
                                <asp:ImageButton ID="ImageButton3" runat="server" ImageUrl="~/images/Calendar.gif"
                                    OnClientClick="return false" return="false" />
                                <cc1:CalendarExtender ID="CalendarExtender1" runat="server" Format="dd/MM/yyyy" PopupButtonID="ImageButton3"
                                    TargetControlID="txttodate" PopupPosition="BottomLeft">
                                </cc1:CalendarExtender>
                            </td>
                            <td height="30px" align="left" style="padding-left: 15px; width: 10%;">
                                <asp:TextBox ID="txtPON" runat="server" Font-Size="10px" placeholder="PO Number"
                                    Width="100px"></asp:TextBox>
                            </td>
                            <td height="30px" align="left" style="padding-left: 15px; width: 10%;">
                               
                                <asp:DropDownList ID="ddlStatus" runat="server" Width="130px">
                                </asp:DropDownList>
                            </td>
                            <td align="center" style="width: 20%;">
                                <asp:ImageButton ID="btnSearch" ValidationGroup="g1" runat="server" ImageUrl="~/images/but_search.gif"
                                    Text="Search" OnClick="btnSearch_Click1" Style="height: 17px" />&nbsp;&nbsp
                                <asp:ImageButton ID="btnReset" runat="server" ImageUrl="~/images/but_reset.gif" Text="Reset"
                                    OnClick="btnReset_Click" Style="height: 17px" />
                            </td>
                           <td align="center" style="width: 5%;">
                                <asp:ImageButton ID="imageexcel" Style="margin-left: 50px;" runat="server" ImageUrl="~/images/Excel-32-d.gif"
                                    ToolTip="Export To Excel" OnClick="imageexcel_Click" />
                            </td>
                        </tr>
                    </table>
                    <asp:Label ID="lblMsg" runat="server" Font-Size="Small" EnableViewState="False"></asp:Label>
                    <br />
                    <br />
                </td>
            </tr>
        </table>
       
        <table id="tblpgrid" cellpadding="0" align="center" cellspacing="0" style="width: 100%;">
            <tr>
                <td colspan="3" align="center" style="width: 100%">
                    <asp:Repeater ID="repeter1" runat="server" OnItemDataBound="repeter1_ItemDataBound">
                        <HeaderTemplate>
                            <table id="tblDataTables" cellpadding="0" cellspacing="0" class="display format"
                                style="width: 100%;">
                                <thead>
                                    <tr>
                                        <th align="center" style="width: 8%">
                                            S.No.
                                        </th>
                                        <th align="center" style="padding-left: 7px; width: 10%">
                                            PO Number
                                        </th>
                                        <th align="center" style="padding-left: 7px; width: 10%">
                                            Owner Name
                                        </th>
                                        <th align="center" style="padding-left: 7px; width: 10%">
                                            Vendor Name
                                        </th>
                                        <th align="center" style="padding-left: 7px; width: 10%">
                                            Ship To
                                        </th>
                                        <th align="right" style="padding-left: 7px; width: 10%">
                                            PO Date
                                        </th>
                                        <th align="right" style="padding-left: 7px; width: 10%">
                                            Required By
                                        </th>
                                        <th align="right" style="padding-left: 7px; width: 8%">
                                            Amount
                                        </th>
                                        <th align="center" style="padding-left: 7px; width: 10%">
                                            No of Quantity
                                        </th>
                                        <th align="left" style="padding-left: 7px; width: 10%">
                                            PO Status
                                        </th>
                                        <th align="center" style="padding-left: 7px; width: 8%">
                                            Details
                                        </th>
                                    </tr>
                                </thead>
                        </HeaderTemplate>
                        <ItemTemplate>
                            <tr class="<%= DataUtility.RepeaterCurrentRowCssClass %> input_noborder">
                                <td>
                                    <%# Container.ItemIndex + 1 %>
                                </td>
                                <td>
                                    <%# Eval("PONumber")%>
                                </td>
                                <td>
                                    <%# Eval("username")%>
                                </td>
                                <td>
                                    <%# Eval("vname")%>
                                </td>
                                <td>
                                    <%# Eval("brname")%>
                                </td>
                                <td>
                                    <%# Eval("poGeneratedDate","{0:dd/MM/yyyy}")%>
                                </td>
                                <td>
                                    <%# Eval("podate","{0:dd/MM/yyyy}")%>
                                </td>
                                <td>
                                    <%# Eval("Amount", "{0:f}")%>
                                </td>
                                <td>
                                    <%# Eval("Quantity")%>
                                </td>
                                <td>
                                    <asp:Label ID="lblStatus" runat="server" Text='<%# Eval("sstatus")%>' ToolTip='<%# Eval("colorCode","{0}")%>'></asp:Label>
                                </td>
                                <td>
                                    <asp:HyperLink ID="hyp" runat="server" NavigateUrl='<%# Eval("poid","Purchaseorderdetails.aspx?id={0}") %>'
                                        Text="Details"></asp:HyperLink>
                                </td>
                            </tr>
                        </ItemTemplate>
                        <FooterTemplate>
                            </tbody> </table>
                        </FooterTemplate>
                    </asp:Repeater>
                </td>
            </tr>
        </table>
        <div>
            <asp:GridView ID="gridview" runat="server" Visible="false" AutoGenerateColumns="false">
                <Columns>
                    <asp:TemplateField HeaderText="S.NO.">
                        <ItemTemplate>
                            <asp:Label ID="lblsno" runat="server" Text="<%# Container.DataItemIndex+1 %>"></asp:Label>
                        </ItemTemplate>
                    </asp:TemplateField>
                    <asp:TemplateField HeaderText="PO Number">
                        <ItemTemplate>
                            <asp:Label ID="lbldistid" runat="server" Text='<%# Eval("PONumber")%>'></asp:Label>
                        </ItemTemplate>
                    </asp:TemplateField>
                    <asp:TemplateField HeaderText="Owner Name ">
                        <ItemTemplate>
                            <asp:Label ID="lbldistid" runat="server" Text='<%# Eval("username")%>'></asp:Label>
                        </ItemTemplate>
                    </asp:TemplateField>
                    <asp:TemplateField HeaderText="Vendor Name">
                        <ItemTemplate>
                            <asp:Label ID="lbldistid" runat="server" Text='<%# Eval("vname")%>'></asp:Label>
                        </ItemTemplate>
                    </asp:TemplateField>
                    <asp:TemplateField HeaderText="Ship To">
                        <ItemTemplate>
                            <asp:Label ID="lbldistid" runat="server" Text='<%# Eval("brname")%>'></asp:Label>
                        </ItemTemplate>
                    </asp:TemplateField>
                    <asp:TemplateField HeaderText="PO Date">
                        <ItemTemplate>
                            <asp:Label ID="lbldistid" runat="server" Text='<%# Eval("poGeneratedDate")%>'></asp:Label>
                        </ItemTemplate>
                    </asp:TemplateField>
                    <asp:TemplateField HeaderText="Required By">
                        <ItemTemplate>
                            <asp:Label ID="lbldistid" runat="server" Text='<%# Eval("podate")%>'></asp:Label>
                        </ItemTemplate>
                    </asp:TemplateField>
                    <asp:TemplateField HeaderText="Amount">
                        <ItemTemplate>
                            <asp:Label ID="lblname" runat="server" Text='<%# Eval("Amount")%>'></asp:Label>
                        </ItemTemplate>
                    </asp:TemplateField>
                    <asp:TemplateField HeaderText="No of Quantity">
                        <ItemTemplate>
                            <asp:Label ID="lblsdistid" runat="server" Text='<%# Eval("Quantity")%>'></asp:Label>
                        </ItemTemplate>
                    </asp:TemplateField>
                    <asp:TemplateField HeaderText="Status">
                        <ItemTemplate>
                            <asp:Label ID="lblpdistid" runat="server" Text='<%# Eval("sstatus")%>'></asp:Label>
                        </ItemTemplate>
                    </asp:TemplateField>
                    <asp:TemplateField HeaderText="Status">
                        <ItemTemplate>
                            <asp:Label ID="lblprodst" runat="server" Text='<%# Eval("poid")%>'></asp:Label>
                        </ItemTemplate>
                    </asp:TemplateField>
                </Columns>
            </asp:GridView>
        </div>
    </div>
</asp:Content>
