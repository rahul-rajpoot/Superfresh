<%@ Page Title="" Language="C#" MasterPageFile="~/SP/dynamicBF.master" AutoEventWireup="true"
    CodeFile="AccStatement.aspx.cs" Inherits="HO_AccStatement" %>

<%@ Register Assembly="AjaxControlToolkit" Namespace="AjaxControlToolkit" TagPrefix="cc1" %>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="Server">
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
        .style1
        {
            color: #FF0000;
        }
    </style>
    <div class="content_pane_top">
        <div class="content_pane_top_right">
            <div class="content_pane_mid">
                <div class="content_pane_top_head">
                </div>
                <div class="content_pane_top_status">
                    Account Statement:
                </div>
                <div class="content_pane_top_sep">
                </div>
            </div>
        </div>
    </div>
    <div class="content_pane_cont" id="contentPane">
        
        <table style="width: 100%" id="TABLE2" runat="server">
            <tr>
                <td align="left" style="padding-left: 50px; height: 25px; margin-top: 50px;" colspan="2">
                </td>
            </tr>
            <tr>
                <td align="center" colspan="2">
                    <asp:Label ID="lblmessage" runat="server" EnableViewState="false"></asp:Label>
                </td>
            </tr>
            <tr>
                <td align="left" style="padding-left: 30px; font-size: 12px; display: none;">
                    <asp:RadioButtonList ID="radioLedgertp" runat="server" AutoPostBack="true" RepeatDirection="Horizontal"
                        OnSelectedIndexChanged="radioLedgertp_SelectedIndexChanged">
                        <asp:ListItem Value="All">All</asp:ListItem>
                        <asp:ListItem Value="Com">Com</asp:ListItem>
                        <asp:ListItem Value="PDP-F">My Account</asp:ListItem>
                    </asp:RadioButtonList>
                </td>
                <td align="right" style="padding-right: 5px; font-size: 12px;">
                </td>
            </tr>
            <tr>
                <td align="center" colspan="2" style="font-size: 12px;">
                  
                    
                 <table width="100%" class="table_pdp">
                        <tr>
                            <td height="30px" align="center" style="width: 5%; box-shadow: inset 0px 0px 8px #90B6D8;
                                border: 1px solid #0099CC;">
                                Filter:
                            </td>
                             
                            <td height="30px" align="center" style="width: 5%;">
                             
                                <asp:DropDownList ID="ddlaccount" runat="server" Font-Size="10px" Width="130px" AutoPostBack="True"
                                    OnSelectedIndexChanged="ddlaccount_SelectedIndexChanged">
                                     <asp:ListItem   >-- Select --</asp:ListItem>
                                      <asp:ListItem Value="2"  >Company</asp:ListItem>
                                     <asp:ListItem Value="3">MSS</asp:ListItem>
                                                <asp:ListItem Value="1"  >DSP</asp:ListItem>
                            
                                               
                                </asp:DropDownList>
                            </td>
                            <td height="30px" align="center" style="width: 10%;">
                                <span style="color: Red;"></span>
                                <asp:DropDownList ID="ddlaccountparty" Font-Size="10px" TabIndex="1" runat="server"
                                    Width="160px">
                                    <asp:ListItem>-- Party Name --</asp:ListItem>
                                </asp:DropDownList>
                            </td>
                            <td height="30px" align="center" style="width: 10%;">
                                <asp:DropDownList ID="ddltype" AutoPostBack="false" runat="server" Font-Size="10px"
                                    Style="width: 115px" OnSelectedIndexChanged="ddltype_SelectedIndexChanged">
                                    <asp:ListItem>-- Type --</asp:ListItem>
                                             <asp:ListItem Value="Payment">Payment</asp:ListItem>
                                                <asp:ListItem Value="Receive">Recieve</asp:ListItem>
                                </asp:DropDownList>
                            </td>
                            <td height="30px" align="center" style="width: 10%;">
                                <asp:DropDownList ID="ddlhead" runat="server" Style="width: 105px; font-size: 10px;">
                                    <asp:ListItem>-- Head --</asp:ListItem>
                                     <asp:ListItem Value="Payment">Payment</asp:ListItem>
                                     <asp:ListItem Value="Purchase">Purchase</asp:ListItem>
                                     <asp:ListItem Value="Receive">Received</asp:ListItem>
                                       <asp:ListItem Value="W-Invoice">W-Invoice</asp:ListItem>
                                    <asp:ListItem Value="FOB">FOB</asp:ListItem>
                                </asp:DropDownList>
                            </td>
                      <td height="30px" align="center" style="width: 10%;">
                                  <asp:TextBox ID="txtfromdate" runat="server" Font-Size="10px" Width="100px"></asp:TextBox>
                                                        <asp:ImageButton ID="ImageButton3" runat="server" ImageUrl="~/images/Calendar.gif"
                                                            OnClientClick="return false" return="false" onclick="ImageButton2_Click" />
                                                        <cc1:CalendarExtender ID="CalendarExtender1" runat="server" Format="dd/MM/yyyy" PopupButtonID="ImageButton3"
                                                            TargetControlID="txtfromdate">
                                                        </cc1:CalendarExtender>
                            </td>
                              <td height="30px" align="center" style="width: 10%;">
                                 <asp:TextBox ID="txttodate" runat="server" Font-Size="10px" Width="100px"></asp:TextBox>
                                                        <asp:ImageButton ID="ImageButton4" runat="server" ImageUrl="~/images/Calendar.gif"
                                                            OnClientClick="return false" return="false" onclick="ImageButton2_Click" />
                                                        <cc1:CalendarExtender ID="CalendarExtender2" runat="server" Format="dd/MM/yyyy" PopupButtonID="ImageButton4"
                                                            TargetControlID="txttodate">
                                                        </cc1:CalendarExtender>
                            </td>
                            <td align="center" style="width: 10%;">
                                <asp:ImageButton ID="ImageButton1" runat="server" ImageUrl="~/images/but_submit.gif"
                                    Text="Save" OnClick="ImageButton1_Click" Style="height: 17px" />&nbsp;
                                <asp:ImageButton ID="ImageButton2" runat="server" ImageUrl="~/images/but_reset.gif"
                                    OnClick="ImageButton2_Click" />
                                &nbsp;
                            </td>
                            <td align="center" style="width: 5%;">
                                <asp:ImageButton ID="imageexcel" runat="server" ImageUrl="~/images/Excel-32-d.gif"
                                    ToolTip="Export To Excel" OnClick="imageexcel_Click" />
                            </td>
                        </tr>
                    </table>
                    
                </td>
            </tr>
            <tr>
                <td align="center" colspan="2">
                    <asp:GridView ID="GridView1" runat="server" Visible="false">
                    </asp:GridView>
                </td>
            </tr>
              <tr>
                <td align="center" colspan="2">
                    <table width="100%">
                        <tr>
                            <td style="width:78%;" align="right">
                            Balance
                            </td>
                              <td style="width:2%;" align="center">
                              :
                            </td>
                              <td style="width:20%;" align="left">
                              <asp:Label ID="lblavialablebalance" runat="server"></asp:Label>
                            </td>
                        </tr>
                    </table>
                </td>
            </tr>
            <tr>
                <td align="center" colspan="2">
                    <asp:Repeater ID="StateGrid" runat="server">
                        <HeaderTemplate>
                            <table id="tblDataTables" cellpadding="0" cellspacing="0" class="display format"
                                style="width: 100%;">
                                <thead>
                                    <tr>
                                        <th align="center" style="width: 20px">
                                            S.No.
                                        </th>
                                        <th align="center" style="width: 80px">
                                            Account
                                        </th>
                                        <th align="center" style="width: 150px">
                                           Account name
                                        </th>
                                        <th align="center" style="width: 150px">
                                           Party name
                                        </th>
                                        <th align="center" style="width: 100px">
                                            Head
                                        </th>
                                        <th align="center" style="width: 150px">
                                            Particulars
                                        </th>
                                        <th align="center" style="width: 100px">
                                            Transaction date
                                        </th>
                                        <th align="center" style="width: 50px">
                                            Credit
                                        </th>
                                        <th align="center" style="width: 50px">
                                            Debit
                                        </th>
                                        <th align="center" style="width: 50px">
                                            Status
                                        </th>
                                    </tr>
                                </thead>
                        </HeaderTemplate>
                        <ItemTemplate>
                            <tr class=" input_noborder">
                                <td align="center" style="width: 20px; vertical-align: middle;">
                                    <%# Container.ItemIndex + 1 %>
                                </td>
                                <td align="center" style="width: 80px; vertical-align: middle;">
                                  <%# Eval("Account" )%>
                                   <%-- <%# Eval("Ledger")%>--%>
                                </td>
                                   <td align="left" style="width: 150px; vertical-align: middle;">
                                    <%# Eval("AccountName")%>
                                </td>
                                <td align="left" style="width: 150px; vertical-align: middle;">
                                    <%# Eval("PartyName")%>
                                </td>
                                <%-- <td align="right" style="width: 80px; vertical-align: middle;">
                                    <%# Eval("Account" )%>
                                </td>--%>
                                <td align="right" style="width: 80px; vertical-align: middle;">
                                    <%# Eval("Head")%>
                                </td>
                                <td align="left" style="width: 150px; vertical-align: middle;">
                                    <%# Eval("Particulars")%>
                                </td>
                                <td align="center" style="width: 100px; vertical-align: middle;">
                                    <%# Eval("trDate","{0:dd/MM/yyyy}")%>
                                </td>
                                <td align="center" style="width: 50px; vertical-align: middle;">
                                    <%# Eval("Credit", "{0:f}")%>
                                </td>
                                <td align="center" style="width: 50px; vertical-align: middle;">
                                    <%# Eval("Debit", "{0:f}")%>
                                </td>
                                <td align="center" style="width: 50px; vertical-align: middle;">
                                    <%# Eval("status")%>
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
    </div>
</asp:Content>
