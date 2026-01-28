<%@ Page Title="" Language="C#" MasterPageFile="~/dynamic.master" AutoEventWireup="true"
    CodeFile="Purchaseproductlist.aspx.cs" Inherits="HO_Purchaseproductlist" %>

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
						{ "sType": 'string-case', "aTargets": [6] }
					],
                "aoColumns": [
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

    <div class="content_pane_top">
        <div class="content_pane_top_right">
            <div class="content_pane_mid">
                <div class="content_pane_top_head">
                </div>
                <div class="content_pane_top_status">
                    Purchase Product List
                </div>
                <div class="content_pane_top_sep">
                </div>
            </div>
        </div>
    </div>
    <div class="content_pane_cont" id="contentPane" align="center">
        <br />
        <table id="printT" align="center" bgcolor="white" width="95%" class="" cellpadding="0"
            cellspacing="0" style="width: 100%;">
            <tr>
                <td align="center" style="width: 100%" valign="middle" colspan="3">
                    <table class="table" style="width: 70%;" align="center">
                        <tbody>
                            <tr>
                                <td colspan="6" class="tableHeading" style="border-bottom: 1px solid #0099CC;">
                                    Product List
                                </td>
                            </tr>
                            <tr>
                                <td style="width: 17%; height: 28px" align="right">
                                </td>
                                <td style="width: 2%; height: 28px" align="left">
                                </td>
                                <td style="width: 29%; height: 28px" align="left">
                                </td>
                                <td style="width: 15%; height: 28px" align="right">
                                </td>
                                <td style="font-size: 9pt; width: 2%; height: 28px" align="left">
                                </td>
                                <td style="font-size: 8pt; width: 25%; height: 28px" align="left" id="TD1" runat="server">
                                </td>
                            </tr>
                            <tr>
                                <td style="width: 17%; height: 27px" align="right">
                                    Date From
                                </td>
                                <td style="width: 2%; height: 27px; font-weight: bold; font-size: 9pt;" align="left">
                                    <strong>:</strong>
                                </td>
                                <td style="width: 29%; height: 27px; font-size: 8pt;" align="left">
                                    <span style="font-size: 8pt">
                                        <asp:TextBox ID="txtfromdate" runat="server"></asp:TextBox>
                                        <asp:ImageButton ID="ImageButton2" runat="server" ImageUrl="~/images/Calendar.gif"
                                            OnClientClick="return false" return="false" />
                                        <cc1:CalendarExtender ID="CalendarExtender2" runat="server" Format="{0:dd/MM/yyyy}" PopupButtonID="ImageButton2"
                                            PopupPosition="BottomLeft" TargetControlID="txtfromdate">
                                        </cc1:CalendarExtender>
                                    </span>
                                    <%-- <asp:RangeValidator runat="server" ID="RangeValidator1" Type="Date" ControlToValidate="txtfromdate"
                                        ValidationGroup="g1"  ErrorMessage="Select Proper Date"
                                        Display="Dynamic" />--%>
                                </td>
                                <td style="width: 15%; height: 27px;" align="right">
                                    To
                                </td>
                                <td style="width: 2%; height: 27px" align="left">
                                    <strong>:</strong>
                                </td>
                                <%--  <td style="width: 25%; height: 27px; font-weight: bold;" align="left">--%>
                                <td style="font-size: 8pt; width: 27%; height: 28px" align="left" id="TD2" runat="server">
                                    <asp:TextBox ID="txttodate" runat="server"></asp:TextBox>
                                    <asp:ImageButton ID="ImageButton3" runat="server" ImageUrl="~/images/Calendar.gif"
                                        OnClientClick="return false" return="false" />
                                    <cc1:CalendarExtender ID="CalendarExtender1" runat="server" Format="{0:dd/MM/yyyy}" PopupButtonID="ImageButton3"
                                        TargetControlID="txttodate" PopupPosition="BottomLeft">
                                    </cc1:CalendarExtender>
                                    <%--  <asp:RangeValidator runat="server" ID="RangeValidator2" Type="Date" ControlToValidate="txttodate"
                                        ValidationGroup="g1 ErrorMessage="Select Proper Date"
                                        Display="Dynamic" />--%>
                                </td>
                            </tr>
                            <tr>
                                <td style="height: 27px; width: 17%;" align="right">
                                    Vendor
                                </td>
                                <td align="left" style="width: 2%; height: 27px; font-weight: bold; font-size: 9pt;">
                                    <strong>:</strong>
                                </td>
                                <td align="left" style="width: 29%; height: 27px; font-size: 8pt;">
                                    <asp:DropDownList ID="ddvendor" runat="server">
                                    </asp:DropDownList>
                                </td>
                                <td align="right" style="width: 15%; height: 27px;">
                                    PO Number
                                </td>
                                <td align="left" style="width: 2%; height: 27px">
                                    <strong>:</strong>
                                </td>
                                <td align="left" style="width: 25%; height: 27px; font-weight: bold;">
                                    <asp:TextBox ID="txtPON" runat="server"></asp:TextBox>
                                </td>
                            </tr>
                            <tr>
                                <td align="right" style="width: 15%; height: 27px;">
                                    Status
                                </td>
                                <td align="left" style="width: 2%; height: 27px">
                                    <strong>:</strong>
                                </td>
                                <td align="left" style="width: 29%;">
                                    <asp:RadioButtonList ID="rdblist" runat="server" Width="200px" RepeatDirection="Horizontal">
                                        <asp:ListItem Value="1" Selected="True">Confirm</asp:ListItem>
                                        <asp:ListItem Value="0">UnConfirm</asp:ListItem>
                                    </asp:RadioButtonList>
                                </td>
                                <td align="right" style="width: 15%; height: 27px;">
                                </td>
                                <td align="left" style="width: 2%; height: 27px">
                                </td>
                                <td align="left" style="width: 25%; height: 27px; font-weight: bold;">
                                </td>
                            </tr>
                            <tr>
                                <td style="height: 19px" align="center" colspan="6">
                                    <asp:ImageButton ID="btnSearch" ValidationGroup="g1" runat="server" ImageUrl="~/images/but_search.gif"
                                        Text="Search" OnClick="btnSearch_Click1" Style="height: 17px" />&nbsp;&nbsp
                                    <asp:ImageButton ID="btnReset" runat="server" ImageUrl="~/images/but_reset.gif" Text="Reset"
                                        OnClick="btnReset_Click" Style="height: 17px" />
                                </td>
                            </tr>
                            <tr>
                                <td style="height: 38px" align="center" colspan="6">
                                    <asp:ValidationSummary ID="ValidationSummary1" ValidationGroup="g1" runat="server"
                                        ShowMessageBox="True" ShowSummary="False" />
                                </td>
                            </tr>
                            <%-- <tr>
                                    <td align="center" colspan="1" style="width: 5%;">
                                    </td>
                                    <td align="center" colspan="6" style="height: 5px">
                                        &nbsp;
                                    </td>
                                </tr>--%>
                        </tbody>
                    </table>
                    <asp:Label ID="lblMsg" runat="server" Font-Size="Small" EnableViewState="False"></asp:Label>
                </td>
            </tr>
        </table>
        <br />
        <br />
       
        <table align="right">
            <tr>
                <td align="right" style="padding-right: 40px;">
                    <asp:ImageButton ID="imageexcel" Style="margin-left: 50px;" runat="server" ImageUrl="~/images/Excel-32-d.gif"
                        ToolTip="Export To Excel" OnClick="imageexcel_Click" />
                </td>
            </tr>
        </table>
        <br />
        <br />
        <table id="tblpgrid" cellpadding="0" align="center" cellspacing="0" style="width: 100%;">
            <tr>
                <td style="width: 100%">
                    <asp:Repeater ID="repeter1" runat="server">
                        <HeaderTemplate>
                            <table id="tblDataTables" cellpadding="0" cellspacing="0" class="display format"
                                style="width: 100%;">
                                <thead>
                                    <tr>
                                        <th align="center" style="width: 4%">
                                            S.No.
                                        </th>
                                        <th align="center" style="padding-left: 7px; width: 10%">
                                            PO Number
                                        </th>
                                        <th align="right" style="padding-left: 7px; width: 15%">
                                            Purchase Date
                                        </th>
                                        <th align="right" style="padding-left: 7px; width: 11%">
                                            Amount
                                        </th>
                                        <th align="center" style="padding-left: 7px; width: 7%">
                                            No. of Quantity
                                        </th>
                                        <th align="left" style="padding-left: 7px; width: 15%">
                                            Remarks
                                        </th>
                                        <th align="center" style="padding-left: 7px; width: 10%">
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
                                    <%# Eval("podate","{0:dd/MM/yyyy}")%>
                                </td>
                                <td>
                                    <%# Eval("Amount", "{0:f}")%>
                                </td>
                                <td>
                                    <%# Eval("Quantity")%>
                                </td>
                                <td>
                                    <%# Eval("remark")%>
                                </td>
                                <td>
                               <asp:HyperLink ID="hyp" runat="server" NavigateUrl='<%# Eval("poid","Purchaseorderdetails.aspx?id={0}") %>' Text="Details" Target="_blank" ></asp:HyperLink>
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
        <div style="display: none;">
            <asp:GridView ID="gridview" runat="server" AutoGenerateColumns="false">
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
                    <asp:TemplateField HeaderText="Purchase Date">
                        <ItemTemplate>
                            <asp:Label ID="lbldistid" runat="server" Text='<%# Eval("podate")%>'></asp:Label>
                        </ItemTemplate>
                    </asp:TemplateField>
                    <asp:TemplateField HeaderText="Amount">
                        <ItemTemplate>
                            <asp:Label ID="lblname" runat="server" Text='<%# Eval("Amount")%>'></asp:Label>
                        </ItemTemplate>
                    </asp:TemplateField>
                    <asp:TemplateField HeaderText="No. of Quantity">
                        <ItemTemplate>
                            <asp:Label ID="lblsdistid" runat="server" Text='<%# Eval("Quantity")%>'></asp:Label>
                        </ItemTemplate>
                    </asp:TemplateField>
                    <asp:TemplateField HeaderText="Remarks">
                        <ItemTemplate>
                            <asp:Label ID="lblpdistid" runat="server" Text='<%# Eval("remark")%>'></asp:Label>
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
    </div>
</asp:Content>
