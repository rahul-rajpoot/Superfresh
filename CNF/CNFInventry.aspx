<%@ Page Title="" Language="C#" MasterPageFile="~/CNF/CNFdynamic.master" AutoEventWireup="true"
    CodeFile="CNFInventry.aspx.cs" Inherits="HO_CNFInventry" %>

<%@ Register Assembly="AjaxControlToolkit" Namespace="AjaxControlToolkit" TagPrefix="cc1" %>
<asp:Content ID="Content1" ContentPlaceHolderID="ContentPlaceHolder1" runat="Server">
    <style>
        .tableHeading_pdp
        {
            background-image: url("../../images/bullet.gif");
            background-repeat: no-repeat;
            background-position: left;
            font-family: Verdana;
            font-size: small;
            text-align: left;
            padding-left: 30px;
            height: 20px;
            border-bottom: 1px solid #0099CC;
            vertical-align: middle;
            color: Black;
            word-spacing: 2px;
        }
        .table_pdp
        {
            box-shadow: inset 0px 0px 8px #90B6D8;
            border: 1px solid #0099CC;
            font-family: Verdana;
            font-size: 10px;
            color: Black;
        }
        .ajax__calendar_container
        {
            z-index: 1000;
        }
    </style>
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
                                { "bSortable": false },
                                { "bSortable": false },
                                { "bSortable": false },
                                { "bSortable": false },
                                { "bSortable": false },
                                { "bSortable": false },
                    { "bSortable": false },
                    { "bSortable": false },
                                ]
            });
        });

    </script>
    <div class="content_pane_cont" id="contentPane">
        <div class="content_pane_mid">
            <div class="content_pane_top_head">
            </div>
            <div class="content_pane_top_status">
                &nbsp; C&F Store Inventory
            </div>
            <div class="content_pane_top_sep">
            </div>
        </div>
        <div align="center" style="width: 100%">
            <table width="100%">
                <tr>
                    <td align="center" style="padding: 20px;">
                        <%--<table width="95%" class="table_pdp">
                            <tr>
                                <td align="center" style="width: 5%;">
                                    Filter:
                                </td>
                                <td height="30px" align="left" style="padding-left: 15px; width: 20%;">
                                    <asp:DropDownList ID="ddlcnf" runat="server" Width="152px">
                                    </asp:DropDownList>
                                </td>
                                <td align="right" style="width: 5%;">
                                    From:&nbsp;
                                </td>
                                <td align="left" style="width: 15%;">
                                    <asp:TextBox ID="txtfromdate" runat="server" Width="110px"></asp:TextBox>&nbsp;<asp:ImageButton ID="ImageButton3" runat="server" ImageUrl="~/Images/calendar.gif" OnClientClick="return false" return="false" />
                                    <cc1:CalendarExtender ID="CalendarExtender2" runat="server" Format="dd/MM/yyyy" PopupButtonID="ImageButton3" TargetControlID="txtfromdate">
                                    </cc1:CalendarExtender>
                                </td>
                                <td align="right" style="width: 5%;">
                                    To:&nbsp;
                                </td>
                                <td align="left" style="width: 15%;">
                                    <asp:TextBox ID="txttodate" runat="server" Width="110px"></asp:TextBox>
                                    <asp:ImageButton ID="imagebutton7" runat="server" ImageUrl="~/images/Calendar.gif" OnClientClick="return false" return="false" />
                                    <cc1:CalendarExtender ID="CalendarExtender1" runat="server" Format="dd/MM/yyyy" PopupButtonID="imagebutton7" TargetControlID="txttodate">
                                    </cc1:CalendarExtender>
                                </td>
                                <td align="center" style="width: 20%;">
                                    <asp:ImageButton ID="ImageButton1" runat="server" ImageUrl="~/images/but_submit.gif" OnClick="ImageButton1_Click" />&nbsp;
                                    <asp:ImageButton ID="ImageButton2" runat="server" ImageUrl="~/images/but_reset.gif" OnClick="ImageButton2_Click" />
                                </td>
                                <td align="center" style="width: 5%;">
                                    <asp:ImageButton ID="imageexcel" Style="margin-left: 50px;" runat="server" ImageUrl="~/images/Excel-32-d.gif" ToolTip="Export To Excel" OnClick="imageexcel_Click" />
                                </td>
                            </tr>
                        </table>--%>
                        <table width="95%" class="table_pdp">
                            <tr>
                                <td align="right" width="20%">
                                    &nbsp;
                                </td>
                                <td align="left" width="30%">
                                    &nbsp;
                                </td>
                                <td align="left" width="10%">
                                    &nbsp;
                                </td>
                                <td align="left" width="40%">
                                    &nbsp;
                                </td>
                            </tr>
                            <tr>
                                <td align="right" width="20%">
                                    Inventory :
                                </td>
                                <td align="left" width="30%">
                                    <asp:RadioButtonList ID="RadioButtonList1" runat="server" RepeatDirection="Horizontal"
                                        OnSelectedIndexChanged="RadioButtonList1_SelectedIndexChanged" AutoPostBack="true">
                                        <asp:ListItem Value="1" Selected="True"> Current Status</asp:ListItem>
                                        <asp:ListItem Value="2">Statement</asp:ListItem>
                                    </asp:RadioButtonList>
                                </td>
                                <td align="left" width="10%">
                                    &nbsp;
                                </td>
                                <td align="left" width="40%">
                                    <asp:DropDownList ID="ddqty" runat="server" Width="158px" AutoPostBack="true">
                                        <asp:ListItem Selected="True">-- Inventory Level --</asp:ListItem>
                                        <asp:ListItem Value="Reorder">Reorder</asp:ListItem>
                                        <asp:ListItem Value="Min">Min. Qty</asp:ListItem>
                                        <asp:ListItem Value="Max">Max. Qty</asp:ListItem>
                                    </asp:DropDownList>
                                </td>
                            </tr>
                            <tr id="trdate" runat="server" visible="true">
                                <td align="right">
                                    Date : From <span style="color: #FF3300">*</span>:
                                </td>
                                <td align="left">
                                    <asp:TextBox ID="txtfromdate" runat="server" Width="158px"></asp:TextBox>&nbsp;<asp:ImageButton
                                        ID="ImageButton3" runat="server" ImageUrl="~/Images/calendar.gif" OnClientClick="return false"
                                        return="false" />
                                    <cc1:CalendarExtender ID="CalendarExtender2" runat="server" Format="dd/MM/yyyy" PopupButtonID="ImageButton3"
                                        TargetControlID="txtfromdate">
                                    </cc1:CalendarExtender>
                                </td>
                                <td align="right">
                                    To <span style="color: #FF3300">*</span>:
                                </td>
                                <td align="left">
                                    <asp:TextBox ID="txttodate" runat="server" Width="158px"></asp:TextBox>
                                    <asp:ImageButton ID="imagebutton7" runat="server" ImageUrl="~/images/Calendar.gif"
                                        OnClientClick="return false" return="false" />
                                    <cc1:CalendarExtender ID="CalendarExtender1" runat="server" Format="dd/MM/yyyy" PopupButtonID="imagebutton7"
                                        TargetControlID="txttodate">
                                    </cc1:CalendarExtender>
                                </td>
                            </tr>
                            <tr>
                                <td align="right">
                                    CNF <span style="color: #FF3300">*</span>:
                                </td>
                                <td align="left">
                                    <asp:DropDownList ID="ddlcnf" runat="server" AutoPostBack="true" Width="158px">
                                    </asp:DropDownList>
                                </td>
                                <td align="right">
                                    <span id="spanstaratcategory" runat="server" visible="false" style="color: #FF3300">
                                    </span>
                                </td>
                                <td align="left">
                                    <asp:DropDownList ID="ddcategory" runat="server" Width="158px">
                                    </asp:DropDownList>
                                </td>
                            </tr>
                            <tr>
                                <td align="right">
                                    Product <span style="color: #FF3300"></span>:
                                </td>
                                <td align="left">
                                    <asp:TextBox ID="txtproductname" runat="server" Font-Size="10px" Width="210px" onchange="SetContextKey()"
                                        onkeyup="SetContextKeymul()" Style="text-transform: uppercase;" placeholder="Type Product Name"></asp:TextBox>
                                    <cc1:AutoCompleteExtender ID="AutoCompleteExtender1" runat="server" TargetControlID="txtproductname"
                                        MinimumPrefixLength="1" EnableCaching="true" CompletionSetCount="10" CompletionInterval="1000"
                                        UseContextKey="true" ServiceMethod="GetPnameList" CompletionListCssClass="completionList"
                                        CompletionListHighlightedItemCssClass="itemHighlighted" CompletionListItemCssClass="listItem">
                                    </cc1:AutoCompleteExtender>
                                </td>
                                <td align="right">
                                    <span id="spanstaratproduct" runat="server" visible="false" style="color: #FF3300">
                                    </span>
                                </td>
                                <td align="left">
                                </td>
                            </tr>
                            <tr>
                                <td>
                                </td>
                                <td>
                                    &nbsp;
                                </td>
                                <td>
                                    &nbsp;
                                </td>
                                <td>
                                    &nbsp;
                                </td>
                            </tr>
                            <tr>
                                <td colspan="4" align="center">
                                    <asp:ImageButton ID="btnSearch" runat="server" CssClass="button" ImageUrl="~/images/but_search.gif"
                                        Text="Search" OnClick="btnSearch_Click" />
                                    &nbsp;
                                    <asp:ImageButton ID="btncancel" runat="server" CssClass="button" ImageUrl="~/images/but_reset.gif" />
                                </td>
                            </tr>
                            <tr>
                                <td>
                                    &nbsp;
                                </td>
                                <td>
                                    &nbsp;
                                </td>
                                <td>
                                    &nbsp;
                                </td>
                                <td>
                                    &nbsp;
                                </td>
                            </tr>
                        </table>
                    </td>
                </tr>
                <tr id="TrStore" runat="server" visible="false">
                    <td>
                        <table width="100%">
                            <tr>
                                <td style="width: 15%;" align="right">
                                    C&F Store :&nbsp;
                                </td>
                                <td style="width: 30%;" align="left">
                                    <asp:Label ID="lblStoreName" runat="server"></asp:Label>,&nbsp; (<asp:Label ID="lblfromdate"
                                        runat="server"></asp:Label>&nbsp;To&nbsp;<asp:Label ID="lbltodate" runat="server">TOdate</asp:Label>)
                                </td>
                            </tr>
                        </table>
                    </td>
                </tr>
                <tr>
                    <td align="right">
                        <asp:ImageButton ID="ImageButton1" Style="margin-left: 50px;" runat="server" ImageUrl="~/images/Excel-32-d.gif"
                                                                        ToolTip="Export To Excel" OnClick="imageexcel_Click" />
                    </td>
                </tr>
                <tr>
                    <td align="center">
                        <asp:Label ID="lblresult" runat="server" EnableViewState="false"></asp:Label>
                        <asp:Repeater ID="StateGrid" runat="server">
                            <HeaderTemplate>
                                <table id="tblDataTables" cellpadding="0" cellspacing="0" class="display format"
                                    style="width: 100%;">
                                    <thead>
                                        <tr>
                                            <th style="width: 30px">
                                                S.No.
                                            </th>
                                        
                                            <th style="width: 100px">
                                                SKU No.
                                            </th>
                                            <th style="width: 100px">
                                                Product Name
                                            </th>
                                            <th style="width: 100px">
                                                Qty. Open
                                            </th>
                                            <th style="width: 100px">
                                                Qty. In
                                            </th>
                                            <th style="width: 100px">
                                                Qty. Out
                                            </th>
                                            <th style="width: 100px">
                                                Qty. On Order
                                            </th>
                                            <th style="width: 100px">
                                                Qty. in Hand
                                            </th>
                                        </tr>
                                    </thead>
                            </HeaderTemplate>
                            <ItemTemplate>
                                <tr class="<%= DataUtility.RepeaterCurrentRowCssClass %> ">
                                    <td style="width: 30px">
                                        <%# Container.ItemIndex + 1 %>
                                    </td>
                               
                                    <td align="left" style="width: 100px">
                                        <asp:Label ID="Label3" runat="server" Text='<%# Eval("Pcode")%>'></asp:Label>
                                    </td>
                                    <td align="left" style="width: 100px">
                                        <asp:Label ID="Lbladdress" runat="server" Text='<%# Eval("Pname")%>'></asp:Label>
                                        <asp:Label ID="lblpid" runat="server" Visible="false" Text='<%# Eval("pid")%>'></asp:Label>
                                    </td>
                                    <td align="center" style="width: 100px">
                                        <asp:Label ID="lblVCost" runat="server" Text='<%# Eval("Open") %>'></asp:Label>
                                    </td>
                                    <td align="center" style="width: 100px">
                                        <asp:Label ID="Label1" runat="server" Text='<%# Eval("In") %>'></asp:Label>
                                    </td>
                                    <td align="center" style="width: 100px">
                                        <asp:Label ID="Label2" runat="server" Text='<%# Eval("Out") %>'></asp:Label>
                                    </td>
                                    <td align="center" style="width: 100px">
                                        <asp:Label ID="lblCommision" runat="server" Text='<%# Eval("onOrder") %>'></asp:Label>
                                    </td>
                                    <td align="center" style="width: 100px">
                                        <asp:Label ID="Label4" runat="server" Text='<%# Eval("Stock") %>'></asp:Label>
                                    </td>
                                </tr>
                            </ItemTemplate>
                            <FooterTemplate>
                                </tbody> </table>
                            </FooterTemplate>
                        </asp:Repeater>
                    </td>
                </tr>
                <tr style="display:none">
                    <td>                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                            
                        <asp:GridView ID="GV1" runat="server" AutoGenerateColumns="false">
                            <Columns>
                                <asp:BoundField HeaderText="SKU No" DataField="pcode" />
                                <asp:BoundField HeaderText="Product Name" DataField="pName" />
                                <asp:BoundField HeaderText="Qty Open" DataField="Open" />
                                <asp:BoundField HeaderText="Qty In" DataField="In" />
                                <asp:BoundField HeaderText="Qty Out" DataField="Out" />
                                <asp:BoundField HeaderText="Qty in Hand" DataField="Stock" />
                            </Columns>
                        </asp:GridView>
                    </td>
                </tr>
                <tr>
                    <td>
                        &nbsp;
                    </td>
                </tr>
                <tr>
                    <td>
                        &nbsp;
                    </td>
                </tr>
                <tr>
                    <td>
                        &nbsp;
                    </td>
                </tr>
            </table>
        </div>
    </div>
</asp:Content>
