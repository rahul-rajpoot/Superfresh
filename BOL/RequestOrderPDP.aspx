<%@ Page Title="" Language="C#" MasterPageFile="~/BOL/Locmaster.master" AutoEventWireup="true"
    CodeFile="RequestOrderPDP.aspx.cs" Inherits="BO_RequestOrderPDP" %>

<%@ Register Assembly="AjaxControlToolkit" Namespace="AjaxControlToolkit" TagPrefix="cc1" %>
<asp:Content ID="Content1" ContentPlaceHolderID="ContentPlaceHolder1" runat="Server">
    <script type="text/javascript" src="http://ajax.googleapis.com/ajax/libs/jqueryui/1.8.1/jquery-ui.min.js"></script>
    <script type="text/javascript" charset="utf-8">
        jQuery.fn.dataTableExt.oSort['string-case-asc'] = function (x, y) {
            return ((x < y) ? -1 : ((x > y) ? 1 : 0));
        };

        jQuery.fn.dataTableExt.oSort['string-case-desc'] = function (x, y) {
            return ((x < y) ? 1 : ((x > y) ? -1 : 0));
        };

        $(document).ready(function () {

            var prm = Sys.WebForms.PageRequestManager.getInstance();

            prm.add_endRequest(function () {
                // re-bind your jQuery events here
                table();


            });

            table();
        });

        function table() {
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
                                null, null,
                               null,
                                 null,

                                { "bSortable": false }
                                ]
            });
        }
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
        .ajax__calendar_container
        {
            z-index:1000;
            }
    </style>
    <div class="content_pane_top">
        <div class="content_pane_top_right">
            <div class="content_pane_mid">
                <div class="content_pane_top_head">
                </div>
                <div class="content_pane_top_status">
                    Request Order
                </div>
                <div class="content_pane_top_sep">
                </div>
            </div>
        </div>
    </div>
    <div class="content_pane_cont" id="contentPane">
        <div align="center" style="width: 100%">
            <table border="0" cellpadding="0" cellspacing="0" width="100%" style="font-size: 11px;">
                <tr>
                    <td align="center" style="height: 25px;">
                        <asp:UpdateProgress ID="UpdateProgress1" runat="server" AssociatedUpdatePanelID="UpdatePanel1">
                            <ProgressTemplate>
                                <img src="../image/progress new.gif" />
                            </ProgressTemplate>
                        </asp:UpdateProgress>
                    </td>
                </tr>
                <tr>
                    <td align="center">
                        <asp:UpdatePanel ID="UpdatePanel1" runat="server">
                            <ContentTemplate>
                                <table border="0" cellpadding="0" cellspacing="0" width="100%" style="text-align: center;">
                                    <tr>
                                        <td align="left" style="padding-left: 25px; height: 15px;">
                                            <asp:ImageButton ID="tbcreate" runat="server" CssClass="button" Visible="false" ImageUrl="~/images/create.gif"
                                                OnClick="tbcreate_Click" />
                                        </td>
                                    </tr>
                                    <tr>
                                        <td align="center" style="padding-left: 25px;">
                                            <table id="Table3" runat="server" class="table_pdp" style="width: 100%;">
                                                <tr style="height: 35px;">
                                                    <td style="border: 1px solid #389Bc5; width: 10%;" align="center">
                                                        <span id="Span1" style="font-weight: bold; vertical-align: middle;">Filter :</span>
                                                    </td>
                                                    <td align="left" style="padding-right: 15px; width: 30%">
                                                        <asp:RadioButtonList ID="radioRequestTYpe" runat="server" CellPadding="2" CellSpacing="2"
                                                            RepeatDirection="Horizontal">
                                                            <asp:ListItem Value="4" Selected="True">STOCK Point</asp:ListItem>
                                                          <%--  <asp:ListItem Value="1">PDP (F)</asp:ListItem>--%>
                                                            <%--<asp:ListItem Selected="True" Value="3">ALL</asp:ListItem>--%>
                                                        </asp:RadioButtonList>
                                                    </td>
                                                    <td align="right" style="padding-right: 15px; width: 15%">
                                                        <asp:TextBox ID="txtfromdate" runat="server" Font-Size="10px" Width="80px"></asp:TextBox>
                                                        <asp:ImageButton ID="ImageButton1" runat="server" ImageUrl="~/images/Calendar.gif"
                                                            OnClientClick="return false" return="false" />
                                                        <cc1:CalendarExtender ID="CalendarExtender21" runat="server" Format="dd/MM/yyyy"
                                                            PopupButtonID="ImageButton1" PopupPosition="BottomLeft" TargetControlID="txtfromdate">
                                                        </cc1:CalendarExtender>
                                                    </td>
                                                    <td style="width: 18%;" align="center">
                                                        <asp:TextBox ID="txttodate" runat="server" Font-Size="10px" Width="80px"></asp:TextBox>
                                                        <asp:ImageButton ID="ImageButton4" runat="server" ImageUrl="~/images/Calendar.gif"
                                                            OnClientClick="return false" return="false" />
                                                        <cc1:CalendarExtender ID="CalendarExtender22" runat="server" Format="dd/MM/yyyy"
                                                            PopupButtonID="ImageButton4" TargetControlID="txttodate" PopupPosition="BottomLeft">
                                                        </cc1:CalendarExtender>
                                                    </td>
                                                    <td align="center" style="padding-right: 15px; width: 10%;">
                                                        <span id="Span2" style="font-weight: bold; vertical-align: middle;">
                                                            <asp:ImageButton ID="searchbt" runat="server" ImageUrl="~/images/but_search.gif"
                                                                OnClick="searchbt_Click" />
                                                        </span>
                                                    </td>
                                                    <td align="center" style="padding-right: 15px; width: 10%;">
                                                        <asp:ImageButton ID="imageexcel" runat="server" ImageUrl="~/images/Excel-32-d.gif"
                                                            OnClick="imageexcel_Click" Style="margin-left: 50px;" ToolTip="Export To Excel" />
                                                    </td>
                                                </tr>
                                            </table>
                                            <asp:Label ID="lblMsg" Font-Size="12px" runat="server" ForeColor="#C00000" EnableViewState="false"></asp:Label>
                                        </td>
                                    </tr>
                                    <tr>
                                        <td>
                                            <br />
                                        </td>
                                    </tr>
                                    <tr>
                                        <td style="height: 30px;">
                                            <table id="Table2" runat="server" style="width: 100%;">
                                                <tr>
                                                    <td align="center">

                                                        <asp:Repeater ID="repeter1" runat="server" OnItemCommand="repeter1_ItemCommand" OnItemDataBound="repeter1_ItemDataBound">
                                                            <HeaderTemplate>
                                                                <table id="tblDataTables" cellpadding="0" cellspacing="0" class="display format"
                                                                    style="width: 100%;">
                                                                    <thead>
                                                                        <tr>
                                                                            <th style="width: 30px">
                                                                                S.No.
                                                                            </th>
                                                                            <th style="width: 100px">
                                                                                RO No.
                                                                            </th>
                                                                            <th style="width: 100px">
                                                                                RO Date
                                                                            </th>
                                                                            <th style="width: 100px">
                                                                                Expected Date
                                                                            </th>
                                                                            <th style="width: 100px">
                                                                                From
                                                                            </th>
                                                                            <th style="width: 100px">
                                                                                To
                                                                            </th>
                                                                            <th style="width: 50px">
                                                                                No. of ITEMs
                                                                            </th>
                                                                            <th style="width: 100px">
                                                                                Total Qty.
                                                                            </th>
                                                                            <th style="width: 100px">
                                                                                Status
                                                                            </th>
                                                                            <th align="center" style="width: 100px">
                                                                                Option
                                                                            </th>
                                                                        </tr>
                                                                    </thead>
                                                            </HeaderTemplate>
                                                            <ItemTemplate>
                                                                <tr class="<%= DataUtility.RepeaterCurrentRowCssClass %> ">
                                                                    <td style="width: 30px">
                                                                        <%# Container.ItemIndex + 1%>
                                                                    </td>
                                                                    <td align="left" style="width: 100px">
                                                                        <asp:Label ID="Label3" runat="server" Text='<%#Eval("PONumber") %>'></asp:Label>
                                                                    </td>
                                                                    <td align="left" style="width: 100px">
                                                                        <asp:Label ID="lblconfirmdate" runat="server" Text='<%# Eval("poGenerateddate","{0:dd/MM/yyyy}")%>'></asp:Label>
                                                                    </td>
                                                                    <td align="left" style="width: 100px">
                                                                        <asp:Label ID="lblorderdate" runat="server" Text='<%# Eval("POdate","{0:dd/MM/yyyy}")%>'></asp:Label>
                                                                    </td>
                                                                    <td align="left" style="width: 100px">
                                                                        <asp:Label ID="lbltransferfrom" runat="server" Text='<%# Eval("warehousename")%>'></asp:Label>
                                                                        <asp:Label ID="lblpostatus" runat="server" Visible="false" Text='<%#Eval("postatus") %>'></asp:Label>
                                                                    </td>
                                                                    <td align="left" style="width: 100px">
                                                                        <asp:Label ID="lblrequistioner" runat="server" Text='<%# Eval("branchname")%>'></asp:Label>
                                                                        <asp:Label ID="lblpoid" runat="server" Visible="false" Text='<%#Eval("poid") %>'></asp:Label>
                                                                    </td>
                                                                    <td align="right" style="width: 50px">
                                                                        <%# Eval("ItemQty")%>
                                                                    </td>
                                                                    <td align="right" style="width: 50px">
                                                                        <asp:Label ID="lblQTY" runat="server" Text='<%# Eval("Qty")%>' Width="40px"></asp:Label>
                                                                    </td>
                                                                    <td align="right" style="width: 50px">
                                                                        <asp:Label ID="lblstatus" runat="server" Text='<%# Eval("status")%>'></asp:Label>
                                                                    </td>
                                                                    <td align="center" style="width: 100px">
                                                                        <asp:LinkButton ID="Ed1" runat="server" CommandArgument='<%# Eval("poid") %>' CommandName="Reject"
                                                                            Text='<%# Eval("EditPOID") %>' OnClientClick="return confirm('Are you sure you want to reject this request order?');" />
                                                                        <asp:HyperLink ID="hyp" runat="server" NavigateUrl='<%# Eval("URL")%>' Text='<%# Eval("GenerateText") %>'></asp:HyperLink>
                                                                    </td>
                                                                </tr>
                                                            </ItemTemplate>
                                                            <FooterTemplate>
                                                                </tbody> </table>
                                                            </FooterTemplate>
                                                        </asp:Repeater>
                                                    </td>
                                                </tr>
                                                <tr>
                                                    <td>
                                                        <table width="100%">
                                                            <tr>
                                                                <td style="width: 100px">
                                                                </td>
                                                                <td style="width: 100px">
                                                                </td>
                                                                <td style="width: 100px">
                                                                </td>
                                                                <td style="width: 100px">
                                                                </td>
                                                                <td style="width: 100px">
                                                                </td>
                                                                <td style="width: 100px">
                                                                </td>
                                                                <td style="width: 50px">
                                                                </td>
                                                            </tr>
                                                        </table>
                                                    </td>
                                                </tr>
                                            </table>
                                            <table>
                                                <tr>
                                                    <td>
                                                        <div id="r" runat="server" visible="false">
                                                            <asp:GridView ID="gridview" runat="server" AutoGenerateColumns="false">
                                                                <Columns>
                                                                    <asp:TemplateField HeaderText="S.NO.">
                                                                        <ItemTemplate>
                                                                            <asp:Label ID="lblsno" runat="server" Text="<%# Container.DataItemIndex+1 %>"></asp:Label>
                                                                        </ItemTemplate>
                                                                    </asp:TemplateField>
                                                                    <asp:TemplateField HeaderText="RO No.">
                                                                        <ItemTemplate>
                                                                            <asp:Label ID="Label3" runat="server" Text='<%#Eval("PONumber") %>'></asp:Label>
                                                                        </ItemTemplate>
                                                                    </asp:TemplateField>
                                                                    <asp:TemplateField HeaderText="RO Date">
                                                                        <ItemTemplate>
                                                                            <asp:Label ID="lblconfirmdate" runat="server" Text='<%# Eval("poGenerateddate","{0:dd/MM/yyyy}")%>'></asp:Label>
                                                                        </ItemTemplate>
                                                                    </asp:TemplateField>
                                                                    <asp:TemplateField HeaderText="Expected Date">
                                                                        <ItemTemplate>
                                                                            <asp:Label ID="lblorderdate" runat="server" Text='<%# Eval("POdate","{0:dd/MM/yyyy}")%>'></asp:Label>
                                                                        </ItemTemplate>
                                                                    </asp:TemplateField>
                                                                    <asp:TemplateField HeaderText="From">
                                                                        <ItemTemplate>
                                                                            <asp:Label ID="lbltransferfrom" runat="server" Text='<%# Eval("warehousename")%>'></asp:Label>
                                                                        </ItemTemplate>
                                                                    </asp:TemplateField>
                                                                    <asp:TemplateField HeaderText="To">
                                                                        <ItemTemplate>
                                                                            <asp:Label ID="lblrequistioner" runat="server" Text='<%# Eval("branchname")%>'></asp:Label>
                                                                        </ItemTemplate>
                                                                    </asp:TemplateField>
                                                                    <asp:TemplateField HeaderText="No. Of Items">
                                                                        <ItemTemplate>
                                                                            <%# Eval("ItemQty")%>
                                                                        </ItemTemplate>
                                                                    </asp:TemplateField>
                                                                    <asp:TemplateField HeaderText="Total Qty.">
                                                                        <ItemTemplate>
                                                                            <asp:Label ID="lblQTY" runat="server" Text='<%# Eval("Qty")%>' Width="40px"></asp:Label>
                                                                        </ItemTemplate>
                                                                    </asp:TemplateField>
                                                                    <asp:TemplateField HeaderText="Status">
                                                                        <ItemTemplate>
                                                                            <asp:Label ID="lblstatus" runat="server" Text='<%# Eval("status")%>'></asp:Label>
                                                                        </ItemTemplate>
                                                                    </asp:TemplateField>
                                                                </Columns>
                                                            </asp:GridView>
                                                        </div>
                                                    </td>
                                                </tr>
                                            </table>
                                        </td>
                                    </tr>
                                </table>
                            </ContentTemplate>
                        </asp:UpdatePanel>
                    </td>
                </tr>
            </table>
        </div>
    </div>
</asp:Content>
