<%@ Page Title="" Language="C#" MasterPageFile="~/DSP/FRANCHdynamic.master" AutoEventWireup="true" CodeFile="ReceivingNoteFRN.aspx.cs" Inherits="HO_ReceivingNoteFRN" %>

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
                    { "sType": 'string-case', "aTargets": [9] }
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


                            { "bSortable": false }
            ]
            });
        });

    </script>
    <style>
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
                    Receiving Note
                </div>
                <div class="content_pane_top_sep">
                </div>
            </div>
        </div>
    </div>
    <div class="content_pane_cont" id="contentPane" align="center">
        <br />
        <table id="printT" align="center" bgcolor="white" width="70%" class="" cellpadding="0"
            cellspacing="0" style="width: 100%; padding-top: 10px">
            <tr>
                <td align="center">
                    <asp:Label runat="server" ID="lblMsg" style="color: #FF0066"></asp:Label>
                </td>
            </tr>
            <tr>
                <td align="center" style="width: 70%; padding-top: 15px; height: 50px;" valign="top"
                    colspan="3">
                    <table width="95%" class="table_pdp" style="padding-bottom: 2px; padding-top: 2px">
                        <tr>
                            <td height="30px" align="center" style="width: 10%; padding-left: 5px; box-shadow: inset 0px 0px 8px #90B6D8;
                                border: 1px solid #0099CC;">
                                Filter:
                            </td>
                            <td height="15px" valign="middle" align="right" style="padding-left: 15px; padding-top: 5px;
                                width: 14%;">
                                <asp:DropDownList ID="ddlwarehouse" runat="server" Width="130px">
                                </asp:DropDownList>
                            </td>
                            <td height="15px" valign="middle" align="right" style="padding-left: 15px; padding-top: 5px;
                                width: 14%;">
                                <asp:DropDownList ID="ddlbranch" runat="server" Width="130px">
                                </asp:DropDownList>
                            </td>
                            <td style="width: 15%;" align="center">
                                <asp:TextBox ID="txtfromdate" runat="server" Font-Size="10px" Width="90px"></asp:TextBox>
                                <asp:ImageButton ID="ImageButton1" runat="server" ImageUrl="~/images/Calendar.gif"
                                    OnClientClick="return false" return="false" />
                                <cc1:CalendarExtender ID="CalendarExtender21" runat="server" Format="dd/MM/yyyy"
                                    PopupButtonID="ImageButton1" PopupPosition="BottomLeft" TargetControlID="txtfromdate">
                                </cc1:CalendarExtender>
                            </td>
                            <td style="width: 15%;" align="center">
                                <asp:TextBox ID="txttodate" runat="server" Font-Size="10px" Width="90px"></asp:TextBox>
                                <asp:ImageButton ID="ImageButton4" runat="server" ImageUrl="~/images/Calendar.gif"
                                    OnClientClick="return false" return="false" Valing="middle;" />
                                <cc1:CalendarExtender ID="CalendarExtender22" runat="server" Format="dd/MM/yyyy"
                                    PopupButtonID="ImageButton4" TargetControlID="txttodate" PopupPosition="BottomLeft">
                                </cc1:CalendarExtender>
                            </td>
                            <td align="left" style="width: 24%; padding-right: 20px; padding-top: 4px;" valign="middle">
                                <asp:ImageButton ID="btnSearch" ValidationGroup="g1" runat="server" ImageUrl="~/images/but_search.gif"
                                    Text="Search" OnClick="btnSearch_Click1" Style="height: 17px" />&nbsp;&nbsp
                                <asp:ImageButton ID="btnReset" runat="server" ImageUrl="~/images/but_reset.gif" Text="Reset"
                                    OnClick="btnReset_Click" Style="height: 17px" />
                            </td>
                            <td align="left" style="width: 5%; padding-right: 20px; padding-top: 4px;" valign="middle">
                               <asp:ImageButton ID="imageexcel" Style="margin-left: 50px;" runat="server" ImageUrl="~/images/Excel-32-d.gif"
                        ToolTip="Export To Excel" OnClick="imageexcel_Click" />
                            </td>
                        </tr>
                    </table>
                </td>
            </tr>
        </table>
        
        <br />
        
        <table id="tblpgrid" cellpadding="0" align="center" cellspacing="0" style="width: 100%;">
            <tr>
                <td colspan="3" align="center" style="width: 100%">
                    <asp:Repeater ID="repeter1" runat="server">
                        <HeaderTemplate>
                            <table id="tblDataTables" cellpadding="0" cellspacing="0" class="display format"
                                style="width: 100%;">
                                <thead>
                                    <tr>
                                        <th style="width: 30px">
                                            S.No.
                                        </th>
                                        <th style="width: 100px">
                                            Receiving No.
                                        </th>
                                        <th style="width: 100px">
                                            TO No.
                                        </th>
                                        <th style="width: 100px">
                                            From
                                        </th>
                                        <th style="width: 100px">
                                            To
                                        </th>
                                        <th style="width: 100px">
                                            TO Date
                                        </th>
                                        <th style="width: 100px">
                                            Receiving Date
                                        </th>
                                        <th style="width: 100px">
                                            No.of Items
                                        </th>
                                        <th style="width: 100px">
                                            Status
                                        </th>
                                        <th align="center" style="width: 100px">
                                            Details
                                        </th>
                                    </tr>
                                </thead>
                        </HeaderTemplate>
                        <ItemTemplate>
                            <tr class="<%= DataUtility.RepeaterCurrentRowCssClass %> ">
                                <td style="width: 30px">
                                    <%# Container.ItemIndex + 1%>
                                </td>
                                <td align="left" style="width: 50px">
                                    <%# Eval("PDN")%>
                                </td>
                                <td align="left" style="width: 50px">
                                    <%# Eval("poNumber")%>
                                </td>
                                <td align="left" style="width: 100px">
                                    <asp:Label ID="lbltransferfrom" runat="server" Text='<%# Eval("brFName")%>'></asp:Label>
                                    <asp:Label ID="lblpostatus" runat="server" Visible="false" Text='<%#Eval("postatus") %>'></asp:Label>
                                </td>
                                <td align="left" style="width: 100px">
                                    <asp:Label ID="lblrequistioner" runat="server" Text='<%# Eval("brName")%>'></asp:Label>
                                    <asp:Label ID="lblpoid" runat="server" Visible="false" Text='<%#Eval("poid") %>'></asp:Label>
                                </td>
                                <td align="left" style="width: 100px">
                                    <asp:Label ID="lblorderdate" runat="server" Text='<%# Eval("pogenerateddate","{0:dd/MM/yyyy}")%>'></asp:Label>
                                </td>
                                <td align="left" style="width: 100px">
                                    <asp:Label ID="lblconfirmdate" runat="server" Text='<%# Eval("recievedOn","{0:dd/MM/yyyy}")%>'></asp:Label>
                                </td>
                                <td align="right" style="width: 50px">
                                    <asp:Label ID="lblQTY" runat="server" Text='<%# Eval("Q")%>' Width="40px"></asp:Label>
                                </td>
                                <td align="right" style="width: 50px">
                                    <asp:Label ID="lblstatus" runat="server" Text='<%# Eval("Sstatus")%>'></asp:Label>
                                </td>
                                <td align="center" style="width: 100px">
                                    <asp:HyperLink ID="hyp" runat="server" NavigateUrl='<%# Eval("URL") %>' Text="Details"></asp:HyperLink>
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
        <asp:GridView ID="gridview" runat="server" Visible="false" AutoGenerateColumns="false">
            <Columns>
                <asp:TemplateField HeaderText="S.NO.">
                    <ItemTemplate>
                        <asp:Label ID="lblsno" runat="server" Text="<%# Container.DataItemIndex+1 %>"></asp:Label>
                    </ItemTemplate>
                </asp:TemplateField>
                <asp:TemplateField HeaderText="Note ID">
                    <ItemTemplate>
                        <asp:Label ID="lblNoteid" runat="server" Text='<%# Eval("PDN")%>'></asp:Label>
                    </ItemTemplate>
                </asp:TemplateField>
                <asp:TemplateField HeaderText="From">
                    <ItemTemplate>
                        <asp:Label ID="lbldistid" runat="server" Text='<%# Eval("brFName")%>'></asp:Label>
                    </ItemTemplate>
                </asp:TemplateField>
                <asp:TemplateField HeaderText="Branch Name ">
                    <ItemTemplate>
                        <asp:Label ID="lbldistid" runat="server" Text='<%# Eval("brName")%>'></asp:Label>
                    </ItemTemplate>
                </asp:TemplateField>
                <asp:TemplateField HeaderText="Order Date">
                    <ItemTemplate>
                        <asp:Label ID="lblorderdate" runat="server" Text='<%# Eval("pogenerateddate","{0:dd/MM/yyyy}")%>'></asp:Label>
                    </ItemTemplate>
                </asp:TemplateField>
                <asp:TemplateField HeaderText="Receiving Date">
                    <ItemTemplate>
                        <asp:Label ID="lblconfirmdate" runat="server" Text='<%# Eval("recievedOn","{0:dd/MM/yyyy}")%>'></asp:Label>
                    </ItemTemplate>
                </asp:TemplateField>
                <asp:TemplateField HeaderText="Quantity">
                    <ItemTemplate>
                        <asp:Label ID="lblQTY" runat="server" Text='<%# Eval("Qty")%>' Width="40px"></asp:Label>
                    </ItemTemplate>
                </asp:TemplateField>
                <asp:TemplateField HeaderText="Status">
                    <ItemTemplate>
                        <asp:Label ID="lblstatus" runat="server" Text='<%# Eval("Sstatus")%>'></asp:Label>
                    </ItemTemplate>
                </asp:TemplateField>
            </Columns>
        </asp:GridView>
    </div>
</asp:Content>
