<%@ Page Title="" Language="C#" MasterPageFile="~/BOL/Locmaster.master" AutoEventWireup="true" CodeFile="DsalesReport.aspx.cs" Inherits="SP_DsalesReport" %>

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
    <style type="text/css">
        .completionList
        {
            border: solid 1px Gray;
            margin: 0px;
            padding: 3px; /*height: 120px;*/
            overflow: auto;
            font-size: 12px;
            background-color: #FFFFFF;
            font-family: Verdana;
        }
        
        .listItem
        {
            color: #191919;
        }
        
        .itemHighlighted
        {
            background-color: #ADD6FF;
        }
        .btn-success
        {
            background: #87bb33;
        }
        .mail-btn .btn-group > .btn + .btn
        {
            margin-left: 0;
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
						{ "sType": 'string-case', "aTargets": [11] }
					],
                   "aoColumns": [{ "bSortable": false },
                                { "bSortable": false },
                                { "bSortable": false },
                                { "bSortable": false },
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
    <div class="content_pane_top">
        <div class="content_pane_top_right">
            <div class="content_pane_mid">
                <div class="content_pane_top_head">
                </div>
                <div class="content_pane_top_status">
                    Sales Report
                </div>
                <div class="content_pane_top_sep">
                </div>
            </div>
        </div>
    </div>
    <div class="content_pane_cont" id="contentPane">
        <div class="div_form" style="max-height: 600px;">
            <table style="border: 1px solid #CAEEF3; width: 100%;" cellpadding="0" cellspacing="0">
                <tr>
                    <br />
                    <td align="center" colspan="2">
                        <table id="printT" runat="server" align="center" bgcolor="white" class="" cellpadding="0"
                            cellspacing="0" style="width: 100%; padding-top: 10px">
                            <tr>
                                <td align="center" style="width: 98%; height: 55px;" valign="top" colspan="3">
                                    <table width="95%" class="table_pdp" style="padding-bottom: 2px; padding-top: 2px">
                                        <tr>
                                            <td height="30px" align="center" style="width: 10%; box-shadow: inset 0px 0px 8px #90B6D8;
                                                border: 1px solid #0099CC;">
                                                Filter :
                                            </td>
                                            <td style="width: 15%;" align="center">
                                                <asp:DropDownList ID="ddlstatus" runat="server" Width="150px">
                                                    <asp:ListItem   >Select Order Status</asp:ListItem>
                                                    <asp:ListItem Value="0">Pending</asp:ListItem>
                                                    <asp:ListItem Value="1">Confirmed</asp:ListItem>
                                                    <asp:ListItem Value="2">Reject</asp:ListItem>
                                                </asp:DropDownList>
                                            </td>
                                            <td height="16px" valign="middle" align="center" style="padding-left: 15px; padding-top: 5px;
                                                width: 20%;">
                                                <asp:TextBox ID="GetUID" runat="server" Font-Size="10px" Width="135px" placeholder="Type Stockist"></asp:TextBox>
                                                <cc1:AutoCompleteExtender ServiceMethod="grahakMember" MinimumPrefixLength="2" CompletionInterval="100"
                                                    EnableCaching="false" CompletionSetCount="10" TargetControlID="GetUID" UseContextKey="true"
                                                    ID="AutoCompleteExtender1" runat="server" FirstRowSelected="false" CompletionListCssClass="completionList"
                                                    CompletionListHighlightedItemCssClass="itemHighlighted" CompletionListItemCssClass="listItem">
                                                </cc1:AutoCompleteExtender>
                                            </td>
                                            <td height="16px" valign="middle" align="center" style="padding-left: 15px; padding-top: 5px;
                                                width: 12%;">
                                                <asp:TextBox ID="txtorderno" runat="server" Font-Size="10px" Width="135px" placeholder="Enter Order No."></asp:TextBox>
                                            </td>
                                            <td height="16px" valign="middle" align="center" style="padding-left: 15px; padding-top: 5px;
                                                width: 13%;">
                                                <asp:TextBox ID="txtinvoiceno" runat="server" Font-Size="10px" Width="135px" placeholder="Enter Invoice No."></asp:TextBox>
                                            </td>
                                            <td height="16px" valign="middle" align="center" style="padding-left: 15px; padding-top: 5px;
                                                width: 15%;">
                                                <asp:TextBox ID="txtfromdate" runat="server" Width="90px"></asp:TextBox>&nbsp;<asp:ImageButton
                                                    ID="ImageButton3" runat="server" ImageUrl="~/SP/images/Calendar.gif" OnClientClick="return false"
                                                    return="false" />
                                                <cc1:CalendarExtender ID="tctfromextender" TargetControlID="txtfromdate" Format="dd/MM/yyyy"
                                                    runat="server" PopupButtonID="ImageButton3" PopupPosition="BottomLeft">
                                                </cc1:CalendarExtender>
                                            </td>
                                            <td height="16px" valign="middle" align="center" style="padding-left: 15px; padding-top: 5px;
                                                width: 15%;">
                                                <asp:TextBox ID="txttodate" runat="server" Width="90px"></asp:TextBox>&nbsp;<asp:ImageButton
                                                    ID="ImageButton1" runat="server" ImageUrl="~/SP/images/Calendar.gif" OnClientClick="return false"
                                                    return="false" />
                                                <cc1:CalendarExtender ID="CalendarExtender1" TargetControlID="txttodate" Format="dd/MM/yyyy"
                                                    runat="server" PopupButtonID="ImageButton1" PopupPosition="BottomLeft">
                                                </cc1:CalendarExtender>
                                            </td>
                                            <td align="center" style="width: 10%; padding-right: 20px; padding-top: 4px;" valign="middle">
                                                <asp:ImageButton ID="btnSearch" ValidationGroup="g1" runat="server" ImageUrl="images/but_submit.gif"
                                                    Text="Search" Style="height: 17px" OnClick="btnSearch_Click" />&nbsp;&nbsp
                                            </td>
                                        </tr>
                                    </table>
                                </td>
                            </tr>
                        </table>
                    </td>
                    <br />
                </tr>
                <tr>
                
                    <td colspan="2" align="center">
                    <asp:Label ID="lblmessage" runat="server" Text=""></asp:Label>
                        <asp:Repeater ID="StateGrid" runat="server">
                            <HeaderTemplate>
                                <table id="tblDataTables" cellpadding="0" cellspacing="0" class="display format"
                                    style="width: 100%;">
                                    <thead>
                                        <tr class="repHeader">
                                            <th width="3%">
                                                S. No.
                                            </th>
                                            <th align="left" width="8%">
                                                DID/UID
                                            </th>
                                            <th align="left" width="10%">
                                                Name
                                            </th>
                                            <th align="left" width="8%">
                                                City
                                            </th>
                                            <th align="center" width="8%">
                                                Order No.
                                            </th>
                                            <th align="center" width="8%">
                                                Order Date
                                            </th>
                                            <th align="center" width="8%">
                                                Invoice No.
                                            </th>
                                            <th align="center" width="8%">
                                                Invoice Date
                                            </th>
                                            <th align="right" width="5%">
                                                Tax Amount
                                            </th>
                                            <th align="right" width="5%">
                                                Retail BV
                                            </th>
                                            <th align="right" width="8%">
                                                Bill Amount
                                            </th>
                                            <th align="center" width="5%">
                                                Status
                                            </th>
                                        </tr>
                                    </thead>
                            </HeaderTemplate>
                            <ItemTemplate>
                                <tr class="repOdd">
                                    <td width="3%">
                                        <%# Container.ItemIndex+1 %>
                                    </td>
                                    <td align="left" width="8%">
                                        <asp:Label ID="lblagentid" runat="server" Text='<%#Eval("loginID") %>'></asp:Label>
                                        <asp:HiddenField ID="hf" runat="server" Value='<%#Eval("regno")%>' />
                                        <asp:HiddenField ID="hdfieldmpoid" runat="server" Value='<%#Eval("mpoid")%>' />
                                        
                                    </td>
                                    <td align="left" width="10%">
                                        <asp:Label ID="Label2" runat="server" Text='<%#Eval("Name")%>'></asp:Label>
                                    </td>
                                    <td align="left" width="8%">
                                        <asp:Label ID="Label4" runat="server" Text='<%#Eval("ocity")%>'></asp:Label>
                                    </td>
                                    <td align="center" width="8%">
                                        <a href='<%# Eval("UrlO") %>' target="_blank" rel="gb_page_center[1100,850]">
                                        <asp:Label ID="Label3" runat="server" Text='<%#Eval("orderno")%>'></asp:Label>
                                        </a>
                                    </td>
                                    <td align="center" width="8%">
                                        <asp:Label ID="Label5" runat="server" Text='<%#Eval("orderdate","{0:dd/MM/yyyy}")%>'></asp:Label>
                                    </td>
                                    <td align="left" width="8%">
                                      <a href='<%# Eval("Url") %>' target="_blank" rel="gb_page_center[1100,850]">
                                        <asp:Label ID="Label6" runat="server" Text='<%#Eval("Invno")%>'></asp:Label>
                                        </a>
                                    </td>
                                    <td align="center" width="8%">
                                        <asp:Label ID="Label7" runat="server" Text='<%#Eval("InvoiceDate")%>'></asp:Label>
                                    </td>
                                    <td align="right" width="5%">
                                        <asp:Label ID="Label8" runat="server" Text='<%#Eval("TaxAmount","{0:f}")%>'></asp:Label>
                                    </td>
                                    <td align="right" width="5%">
                                        <asp:Label ID="Label10" runat="server" Text='<%#Eval("TotalBV","{0:f}")%>'></asp:Label>
                                    </td>
                                    <td align="right" width="8%">
                                        <asp:Label ID="Label11" runat="server" Text='<%#Eval("TotalAmount","{0:f}")%>'></asp:Label>
                                    </td>
                                    <td align="center" width="5%">
                                        <asp:Label ID="Label9" runat="server" Text='<%#Eval("poStatus")%>'></asp:Label>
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
            <br />
        </div>
    </div>
</asp:Content>