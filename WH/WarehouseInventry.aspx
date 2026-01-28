<%@ Page Title="" Language="C#" MasterPageFile="~/WH/WHdynamic.master" AutoEventWireup="true"
    CodeFile="WarehouseInventry.aspx.cs" Inherits="WH_WarehouseInventry" %>

<%@ Register Assembly="AjaxControlToolkit" Namespace="AjaxControlToolkit" TagPrefix="cc1" %>
<asp:Content ID="Content1" ContentPlaceHolderID="ContentPlaceHolder1" runat="Server">
    <script language="javascript" type="text/javascript">
        function isNumberKey(evt) {
            var charCode = (evt.which) ? evt.which : event.keyCode
            if (charCode > 31 && (charCode < 48 || charCode > 57)) {
                alert("Please Enter Only Numeric Value:");
                return false;
            }

            return true;
        }


    </script>
    <script type="text/javascript">
        function SetContextKeymul() {
            if (document.getElementById("<%=ddlbranch.ClientID %>").value == "0") {
                alert("Please select warehouse!!");
                document.getElementById("<%=txtproductname1.ClientID %>").value = "";
                document.getElementById("<%=ddlbranch.ClientID %>").focus();
            }
            else {

            } $find('<%=AutoCompleteExtender1.ClientID%>').set_contextKey($get("<%=ddcategory.ClientID %>").value);
        }
        
    </script>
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
						{ "sType": 'string-case', "aTargets": [4] }
					],
                "aoColumns": [
                                { "bSortable": false },
                                { "bSortable": false },
                                { "bSortable": false },
                                { "bSortable": false },
                                { "bSortable": false },
                                { "bSortable": false },
                                { "bSortable": false },
                    //{ "bSortable": false },
                    //{ "bSortable": false },
                    //{ "bSortable": false },
                                ]
            });
        });

    </script>
    <style type="text/css">
        .completionList
        {
            border: solid 1px Gray;
            margin: 0px;
            padding: 3px;
            height: 120px;
            overflow: auto;
            font-size: 10px;
            background-color: #FFFFFF;
            font-family: Calibri;
        }
        
        .listItem
        {
            color: #191919;
        }
        
        
        .itemHighlighted
        {
            background-color: #ADD6FF;
        }
    </style>
    <div class="content_pane_top">
        <div class="content_pane_top_right">
            <div class="content_pane_mid">
                <div class="content_pane_top_head">
                </div>
                <div class="content_pane_top_status">
                    Warehouse Inventory</div>
                <div class="content_pane_top_sep">
                </div>
            </div>
        </div>
    </div>
    <div class="content_pane_cont" id="contentPane">
        <div align="center" style="width: 100%">
            <table border="0" cellpadding="0" cellspacing="0" width="100%">
                <tr>
                    <td align="center">
                        <asp:UpdateProgress ID="UpdateProgress1" runat="server" AssociatedUpdatePanelID="UpdatePanel11">
                            <ProgressTemplate>
                                <img src="../image/progress new.gif" />
                            </ProgressTemplate>
                        </asp:UpdateProgress>
                        <table border="0" cellpadding="0" cellspacing="0" width="100%" style="text-align: center;">
                            <tr>
                                <td align="right" style="padding-right: 30px;">
                                    <br />
                                </td>
                            </tr>
                            <tr>
                                <td align="center">
                                    <table id="FIELDSET1" runat="server" class="infoTable" style="width: 70%; box-shadow: inset 0px 0px 8px #90B6D8;
                                        border-radius: 10px;">
                                        <tr>
                                            <td colspan="1" style="border-bottom: #389Bc5 1px solid; width: 1000px;" class="tableHeading">
                                                &nbsp; &nbsp; Filter Criteria :
                                            </td>
                                        </tr>
                                        <tr>
                                            <td>
                                                <asp:UpdatePanel ID="UpdatePanel11" runat="server">
                                                    <ContentTemplate>
                                                        <table width="100%">
                                                            <tr style="display:none;">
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
                                                            <tr style="display:none;">
                                                                <td align="right">
                                                                    Warehouse <span style="color: #FF3300">*</span>:
                                                                </td>
                                                                <td align="left">
                                                                    <asp:DropDownList ID="ddlbranch" runat="server" AutoPostBack="true" Width="158px"
                                                                        OnSelectedIndexChanged="ddlbranch_SelectedIndexChanged">
                                                                    </asp:DropDownList>
                                                                </td>
                                                                
                                                            </tr>
                                                            <tr>
                                                                <td align="right">
                                                                    Category:
                                                                    <span id="spanstaratcategory" runat="server" style="color: #FF3300">
                                                                        
                                                                    </span>
                                                                </td>
                                                                <td align="left">
                                                                    <asp:DropDownList ID="ddcategory" runat="server" Width="158px" AutoPostBack="true">
                                                                    </asp:DropDownList>
                                                                </td>
                                                                <td align="right">
                                                                    Product <span style="color: #FF3300"></span>:
                                                                </td>
                                                                <td align="left">
                                                                    <asp:TextBox ID="txtproductname1" runat="server" Font-Size="10px" Width="210px" onchange="SetContextKey()"
                                                                        onkeyup="SetContextKeymul()" Style="text-transform: uppercase;" placeholder="Type Product Name"></asp:TextBox>
                                                                    <cc1:AutoCompleteExtender ID="AutoCompleteExtender1" runat="server" TargetControlID="txtproductname1"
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
                                                                <td colspan="3" align="left">
                                                                    &nbsp;
                                                                </td>
                                                            </tr>
                                                        </table>
                                                    </ContentTemplate>
                                                </asp:UpdatePanel>
                                            </td>
                                        </tr>
                                        <tr>
                                            <td align="center" style="height: 10px">
                                                <asp:ImageButton ID="btnSearch" runat="server" CssClass="button" ImageUrl="~/images/but_search.gif"
                                                    OnClick="btnSearch_Click" OnClientClick="javascript:return validateForm();" Text="Search"
                                                    ValidationGroup="g1" Style="height: 17px" />
                                                &nbsp; &nbsp;&nbsp; &nbsp;
                                                <asp:ImageButton ID="Button1" runat="server" CssClass="button" ImageUrl="~/images/but_reset.gif"
                                                    OnClick="Button1_onclick" />
                                            </td>
                                        </tr>
                                        <tr>
                                            <td align="center" colspan="1">
                                                &nbsp;<asp:Label ID="lblMsg" runat="server" ForeColor="#C00000" EnableViewState="false"></asp:Label>
                                            </td>
                                        </tr>
                                    </table>
                                    <table width="100%" cellpadding="0" cellspacing="0">
                                        <tr>
                                            <td align="right" style="width: 100%;">
                                                <table width="100%" cellpadding="0" cellspacing="0">
                                                    <tr>
                                                        <td style="width: 100%;" align="right">
                                                            <asp:ImageButton ID="imageexcel" Style="margin-left: 15px;" runat="server" ImageUrl="~/images/Excel-32-d.gif"
                                                                ToolTip="Export To Excel" OnClick="imageexcel_Click1" Visible="False" />
                                                        </td>
                                                    </tr>
                                                </table>
                                            </td>
                                        </tr>
                                    </table>
                                    <table id="tblStateGrid" runat="server" width="100%">
                                        <tr>
                                            <td align="center" style="padding-right: 20px;">
                                                <table width="100%" cellpadding="0" cellspacing="0">
                                                    <tr>
                                                        <td align="left" style="width: 100%;">
                                                            <table width="100%">
                                                                <tr>
                                                                    <td style="width: 15%;" align="right">
                                                                        Store Point :&nbsp;
                                                                    </td>
                                                                    <td style="width: 30%;" align="left">
                                                                        <asp:Label ID="lblStoreName" runat="server"></asp:Label>,&nbsp; (<asp:Label ID="lblfromdate"
                                                                            runat="server"></asp:Label>&nbsp;To&nbsp;<asp:Label ID="lbltodate" runat="server">TOdate</asp:Label>)
                                                                    </td>
                                                                    <td style="width:55%" align="right">
                                                                        <asp:ImageButton ID="ImageButton1" Style="margin-left: 50px;" runat="server" ImageUrl="~/images/Excel-32-d.gif"
                                                                        ToolTip="Export To Excel" OnClick="imageexcel_Click" />
                                                                    </td>
                                                                </tr>
                                                            </table>
                                                        </td>
                                                    </tr>
                                                </table>
                                            </td>
                                        </tr>
                                        <tr>
                                            <td>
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
                                                                        Warehouse
                                                                    </th>
                                                                    <th style="width: 100px">
                                                                        SKU No.
                                                                    </th>
                                                                    <th style="width: 100px">
                                                                        Product Name
                                                                    </th>
                                                                    <th style="width: 100px">
                                                                        Qty. In
                                                                    </th>
                                                                    <th style="width: 100px">
                                                                        Qty. Out
                                                                    </th>
                                                                    <th style="width: 100px">
                                                                        Qty. InStock
                                                                    </th>
                                                                    <%--<th style="width: 100px">
                                                                        Qty. Onorder
                                                                    </th>
                                                                    <th style="width: 100px">
                                                                        Qty. InHand
                                                                    </th>
                                                                    <th style="width: 100px">
                                                                        Qty. OnRequest
                                                                    </th>--%>
                                                                </tr>
                                                            </thead>
                                                    </HeaderTemplate>
                                                    <ItemTemplate>
                                                        <tr class="<%= DataUtility.RepeaterCurrentRowCssClass %> ">
                                                            <td style="width: 30px">
                                                                <%# Container.ItemIndex + 1 %>
                                                            </td>
                                                            <td align="center" style="width: 100px">
                                                                <asp:Label ID="lblwarehouse" runat="server" Text='<%# Eval("brname") %>'></asp:Label>
                                                            </td>
                                                            <td align="left" style="width: 100px">
                                                                <asp:Label ID="Label3" runat="server" Text='<%# Eval("Pcode")%>'></asp:Label>
                                                            </td>
                                                            <td align="left" style="width: 100px">
                                                                <asp:Label ID="Lbladdress" runat="server" Text='<%# Eval("Pname")%>'></asp:Label>
                                                                <asp:Label ID="lblpid" runat="server" Visible="false" Text='<%# Eval("pid")%>'></asp:Label>
                                                            </td>
                                                            <td align="center" style="width: 100px">
                                                                <asp:Label ID="Label5" runat="server" Text='<%# Eval("QuantityIn") %>'></asp:Label>
                                                            </td>
                                                            <td align="center" style="width: 100px">
                                                                <asp:Label ID="Label6" runat="server" Text='<%# Eval("QuantityOut") %>'></asp:Label>
                                                            </td>
                                                            <td align="center" style="width: 100px">
                                                                <asp:Label ID="lblVCost" runat="server" Text='<%# Eval("QuantityInStock") %>'></asp:Label>
                                                            </td>
                                                            <%--<td align="center" style="width: 100px">
                                                                <asp:Label ID="Label1" runat="server" Text='<%# Eval("QuantityOnorder") %>'></asp:Label>
                                                            </td>
                                                            <td align="center" style="width: 100px">
                                                                <asp:Label ID="Label2" runat="server" Text='<%# Eval("QuantityInHand") %>'></asp:Label>
                                                            </td>
                                                            <td align="center" style="width: 100px">
                                                                <asp:Label ID="lblCommision" runat="server" Text='<%# Eval("QuantityOnRequest") %>'></asp:Label>
                                                            </td>--%>
                                                        </tr>
                                                    </ItemTemplate>
                                                    <FooterTemplate>
                                                        </tbody> </table>
                                                    </FooterTemplate>
                                                </asp:Repeater>
                                            </td>
                                        </tr>
                                        <tr style="display:none;">
                                            <td>
                                                <asp:GridView ID="GV1" runat="server" AutoGenerateColumns="false">
                                                    <Columns>
                                                        <asp:BoundField HeaderText="SKU No" DataField="Pcode" />
                                                        <asp:BoundField HeaderText="Product Name" DataField="PName" />
                                                        <asp:BoundField HeaderText="Qty In" DataField="QuantityIn" />
                                                        <asp:BoundField HeaderText="Qty Out" DataField="QuantityOut" />
                                                        <asp:BoundField HeaderText="Qty In Stock" DataField="QuantityInStock" />
                                                    </Columns>
                                                </asp:GridView>
                                            </td>
                                        </tr>
                                        <tr>
                                            <td id="tdexcelhead" runat="server" visible="false">
                                                <asp:GridView ID="gridview" runat="server" AutoGenerateColumns="false" Width="100%"
                                                    ShowFooter="true" ShowHeader="true" GridLines="Both" OnRowDataBound="gridview_RowDataBound1">
                                                    <Columns>
                                                        <asp:TemplateField>
                                                            <HeaderTemplate>
                                                                <table width="100%" cellpadding="0" cellspacing="0" style="font-family: Calibri;
                                                                    font-size: 12px; border-bottom: 1px solid black;">
                                                                    <tr>
                                                                        <td style="width: 1%; text-align: center;">
                                                                        </td>
                                                                        <td style="width: 10%; text-align: left;">
                                                                            Franchisee&nbsp;:&nbsp;
                                                                        </td>
                                                                        <td style="width: 10%; text-align: left;">
                                                                            <asp:Label ID="lblStoreNameG" runat="server"></asp:Label>,&nbsp;
                                                                        </td>
                                                                        <br />
                                                                        <td style="width: 10%; text-align: left;">
                                                                            (Fromdate
                                                                            <asp:Label ID="lblfromdateG" runat="server"></asp:Label>&nbsp;To&nbsp;
                                                                        </td>
                                                                        <td style="width: 10%; text-align: left;">
                                                                            <asp:Label ID="lbltodateG" runat="server">TOdate</asp:Label>)
                                                                        </td>
                                                                    </tr>
                                                                </table>
                                                                <table cellpadding="0" cellspacing="0" width="100%" style="font-family: Calibri;
                                                                    font-size: 12px; border-bottom: 1px solid black;">
                                                                    <tr>
                                                                        <td style="width: 2%; text-align: center;">
                                                                            S.No.
                                                                        </td>
                                                                        <td style="width: 10%; text-align: left;">
                                                                            SKU No.
                                                                        </td>
                                                                        <td style="width: 10%; text-align: left;">
                                                                            Product Name
                                                                        </td>
                                                                        <td style="width: 10%; text-align: left;">
                                                                            Opening Qty
                                                                        </td>
                                                                        <td style="width: 9%; text-align: center;">
                                                                            In Qty
                                                                        </td>
                                                                        <td style="width: 9%; text-align: center;">
                                                                            Sold Qty
                                                                        </td>
                                                                        <td style="width: 20%; text-align: left;">
                                                                            Closing Qty
                                                                        </td>
                                                                    </tr>
                                                                </table>
                                                            </HeaderTemplate>
                                                            <ItemTemplate>
                                                                <table cellpadding="0" cellspacing="0" width="100%" style="font-family: Calibri;
                                                                    font-size: 12px;">
                                                                    <tr class="<%= DataUtility.RepeaterCurrentRowCssClass %> ">
                                                                        <td style="width: 30px">
                                                                            <%# Container.DataItemIndex+1 %>
                                                                        </td>
                                                                        <td align="left" style="width: 100px">
                                                                            <asp:Label ID="Label3" runat="server" Text='<%# Eval("Pcode")%>'></asp:Label>
                                                                        </td>
                                                                        <td align="left" style="width: 100px">
                                                                            <asp:Label ID="Lbladdress" runat="server" Text='<%# Eval("Pname")%>'></asp:Label>
                                                                            <asp:Label ID="lblpid" runat="server" Visible="false" Text='<%# Eval("pid")%>'></asp:Label>
                                                                        </td>
                                                                        <td align="center" style="width: 100px">
                                                                            <asp:Label ID="lblVCost" runat="server" Text='<%# Eval("OpeningQuantity") %>'></asp:Label>
                                                                        </td>
                                                                        <td align="center" style="width: 100px">
                                                                            <asp:Label ID="Label1" runat="server" Text='<%# Eval("InQuantity") %>'></asp:Label>
                                                                        </td>
                                                                        <td align="center" style="width: 100px">
                                                                            <asp:Label ID="Label2" runat="server" Text='<%# Eval("SoldQuantity") %>'></asp:Label>
                                                                        </td>
                                                                        <td align="center" style="width: 100px">
                                                                            <asp:Label ID="Label4" runat="server" Text='<%# Eval("ClosingQuantity") %>'></asp:Label>
                                                                        </td>
                                                                    </tr>
                                                                </table>
                                                            </ItemTemplate>
                                                        </asp:TemplateField>
                                                    </Columns>
                                                </asp:GridView>
                                            </td>
                                        </tr>
                                    </table>
                                </td>
                            </tr>
                        </table>
                    </td>
                </tr>
            </table>
            <br />
            <br />
            <br />
        </div>
    </div>
   
</asp:Content>
