<%@ Page Title="" Language="C#" MasterPageFile="~/CNF/CNFdynamic.master" AutoEventWireup="true"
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
						{ "sType": 'string-case', "aTargets": [7] }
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
            color: #FF0066;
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
                    Account Statement
                </div>
                <div class="content_pane_top_sep">
                </div>
            </div>
        </div>
    </div>
    <div class="content_pane_cont" id="contentPane">
        <table style="width: 100%" id="TABLE2" runat="server">
            <tr>
                <td align="left" style="padding-left: 50px; height: 25px; margin-top: 50px;">
                </td>
            </tr>
            <tr>
                <td align="center">
                    <asp:Label ID="lblmessage" runat="server" EnableViewState="false"></asp:Label>
                </td>
            </tr>
            <tr>
                <td align="left" style="padding-left: 30px; font-size: 12px; display: none;">
                    &nbsp;</td>
            </tr>
            <tr>
                <td align="center" colspan="2" style="font-size: 12px;">
                    <table width="90%" class="table_pdp">
                        <tr>
                            <td height="30px" align="center" style="width: 8%; box-shadow: inset 0px 0px 8px #90B6D8;
                                border: 1px solid #0099CC; height: 60px;" rowspan="3">Filter:
                            </td>
                            <td height="30px" align="center" style="width: 10%;">

                                <asp:DropDownList ID="ddlaccount" runat="server" Font-Size="12px" Width="110px" AutoPostBack="True"
                                    OnSelectedIndexChanged="ddlaccount_SelectedIndexChanged">
                                    <asp:ListItem Value="0">--Account--</asp:ListItem>
                                  <%--  <asp:ListItem Value="2">Company</asp:ListItem>--%>
                                     <asp:ListItem Value="3">CNF</asp:ListItem>
                                   <%--  <asp:ListItem Value="1">Franchisee</asp:ListItem>
                                    <asp:ListItem Value="4">Stock Point</asp:ListItem>--%>
                                    
                                
                                </asp:DropDownList>
                            </td>
                            <td height="30px" align="center" style="width: 15%;">
                                <span style="color: Red;"></span>
                                <asp:DropDownList ID="ddlaccountAccount" Font-Size="12px" TabIndex="1" runat="server"
                                    Width="160px">
                                    <asp:ListItem> --Account Name--</asp:ListItem>
                                </asp:DropDownList>
                            </td>
                            <td height="30px" align="right" style="width: 6%;">
                                
                                From Date :</td>
                            <td height="30px" align="center" style="width: 10%;">
                                   <asp:TextBox ID="txtfromdate" runat="server" Width="100px"></asp:TextBox>
                                  <asp:ImageButton ID="ImageButton3" runat="server" ImageUrl="~/images/Calendar.gif"
                                                            OnClientClick="return false" return="false" />
                                                        <cc1:CalendarExtender ID="CalendarExtender1" runat="server" Format="dd/MM/yyyy" PopupButtonID="ImageButton3"
                                                            TargetControlID="txtfromdate">
                                                        </cc1:CalendarExtender>
                            </td>
                            <td align="center" style="width: 10%;">
                                <asp:ImageButton ID="ImageButton1" runat="server" ImageUrl="~/images/but_submit.gif"
                                    Text="Save" OnClick="ImageButton1_Click" Style="height: 17px" />&nbsp;
                                
                      
                            </td>
                            <td align="center" style="width: 5%;" rowspan="3">
                                <asp:ImageButton ID="imageexcel" runat="server" ImageUrl="~/images/Excel-32-d.gif"
                                    ToolTip="Export To Excel" OnClick="imageexcel_Click" />
                            </td>
                        </tr>
                          <tr>
                            <td height="30px" align="center" style="width: 10%;">

                                <asp:DropDownList ID="ddlPAccount" runat="server" Font-Size="12px" Style="width: 110px" 
                                    OnSelectedIndexChanged="ddlPAccount_SelectedIndexChanged" AutoPostBack="True"  >
                                    <asp:ListItem Value="0">--Party--</asp:ListItem>
                                     <asp:ListItem Value="2">Company</asp:ListItem>
                                     <asp:ListItem Value="3">CNF</asp:ListItem>
                                     <asp:ListItem Value="1">Franchisee</asp:ListItem>
                                    <asp:ListItem Value="4">Stock Point</asp:ListItem>

                                </asp:DropDownList>
                            </td>
                            <td height="30px" align="center" style="width: 15%;">
                                <span style="color: Red;"></span>
                                 <asp:DropDownList ID="ddlaccountparty" Font-Size="12px" TabIndex="1" runat="server"
                                    Width="160px">
                                    <asp:ListItem>--Party Name-- </asp:ListItem>
                                </asp:DropDownList>
                            </td>
                            <td height="30px" align="right" style="width: 6%;">
                                 
                                To Date :</td>
                            <td height="30px" align="center" style="width: 10%;">
                                     <asp:TextBox ID="txttodate" runat="server" Width="100px"></asp:TextBox>
                                 <asp:ImageButton ID="ImageButton4" runat="server" ImageUrl="~/images/Calendar.gif"
                                                            OnClientClick="return false" return="false" />
                                                        <cc1:CalendarExtender ID="CalendarExtender2" runat="server" Format="dd/MM/yyyy" PopupButtonID="ImageButton4"
                                                            TargetControlID="txttodate">
                                                        </cc1:CalendarExtender>
                            </td>
                            <td align="center" style="width: 10%;">
                                
                               <asp:ImageButton ID="ImageButton2" runat="server" ImageUrl="~/images/but_reset.gif"
                                    OnClick="ImageButton2_Click" />
                              
                            </td>
                        </tr>
                        <tr>
                            <td height="30px" align="center" style="width: 10%;">

                                Head :&nbsp;&nbsp;
                            </td>
                            <td height="30px" align="center" style="width: 15%;">
                                <span style="color: Red;"></span>
                                 <asp:TextBox ID="txtHeadType" Font-Size="10px"  runat="server" Width="160px" onchange="SetContextKey()" onkeyup="SetContextKeymul()" placeholder="Type Head Type"></asp:TextBox>
                                <cc1:AutoCompleteExtender ID="AutoCompleteExtender1" runat="server" TargetControlID="txtHeadType"
                                  MinimumPrefixLength="1" EnableCaching="true" CompletionSetCount="10" CompletionInterval="1000"
                                 UseContextKey="true" ServiceMethod="getheadlist" CompletionListCssClass="completionList"
                                    CompletionListHighlightedItemCssClass="itemHighlighted" CompletionListItemCssClass="listItem">
                                     </cc1:AutoCompleteExtender>
                            </td>
                            <td height="30px" align="right" style="width: 6%;">
                                 
                               </td>
                            <td height="30px" align="center" style="width: 10%;">
                                                        <cc1:CalendarExtender ID="CalendarExtender3" runat="server" Format="dd/MM/yyyy" PopupButtonID="ImageButton4"
                                                            TargetControlID="txttodate">
                                                        </cc1:CalendarExtender>
                            </td>
                            <td align="center" style="width: 10%;">
                                
                                &nbsp;</td>
                        </tr>
                    </table>
                </td>
            </tr>
            <tr>
                <td align="center">
                    <asp:GridView ID="GridView1" runat="server" Visible="false" AutoGenerateColumns="false">
                <Columns>
        <asp:BoundField DataField="ACcount" HeaderText="Account" />
        <asp:BoundField DataField="AccountName" HeaderText="AccountName" />
        <asp:BoundField DataField="PartyName" HeaderText="Party Name" />
        <asp:BoundField DataField="trdate" HeaderText="Transaction Date" DataFormatString="{0:dd-M-yyyy}" />
        <asp:BoundField DataField="Head" HeaderText="Transaction Head" />
        <asp:BoundField DataField="Particulars" HeaderText="Particulars" />
        <asp:BoundField DataField="Credit" HeaderText="Credit" />
        <asp:BoundField DataField="Debit" HeaderText="Debit" />
        <asp:BoundField DataField="Status" HeaderText="Status" />
        </Columns>
                    </asp:GridView>
                </td>
            </tr>
            <tr>
                <td align="center">
                    <table width="100%">
                        <tr>
                            <td style="width:10%;" align="right">
                                Credit :
                            </td>
                            <td style="width:10%;" align="left">
                                <asp:Label ID="lblcredit" runat="server"></asp:Label>
                            </td>
                            <td style="width:10%;" align="right">
                                Debit :
                            </td>
                            <td style="width:10%;" align="left">
                                <asp:Label ID="lbldebit" runat="server"></asp:Label>
                            </td>
                            <td style="width:30%;" align="right">
                                <asp:Label ID="lblAcountNameAddress" runat="server"></asp:Label>
                            </td>
                            <td style="width:10%;" align="right">
                            Balance : 
                            </td>                             
                              <td style="width:20%;" align="left">
                              <asp:Label ID="lblavialablebalance" runat="server"></asp:Label>
                            </td>
                        </tr>
                    </table>
                </td>
            </tr>
            <tr>
                <td align="center">
                     <asp:Repeater ID="StateGrid" runat="server">
                        <HeaderTemplate>
                            <table id="tblDataTables" cellpadding="0" cellspacing="0" class="display format"
                                style="width: 100%;">
                                <thead>
                                    <tr>
                                        <th align="center" style="width: 20px">
                                            S.No.
                                        </th>
                                        <th align="center" style="width: 100px">
                                            Account
                                        </th>                                        
                                        <%-- <th align="center" style="width: 100px">
                                            Account
                                        </th>--%>
                                        <th align="center" style="width: 80px">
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
                            <tr class="<%= DataUtility.RepeaterCurrentRowCssClass %> input_noborder">
                                <td align="center" style="width: 20px; vertical-align: middle;">
                                    <%# Container.ItemIndex + 1 %>
                                </td>
                                <td align="center" style="width: 50px; vertical-align: middle;">
                                    <%# Eval("Account")%>
                                    <%-- <%# Eval("Ledger")%>--%>
                                </td>
                              <%--  <td align="left" style="width: 150px; vertical-align: middle;">
                                    <%# Eval("PartyName")%>
                                </td>--%>
                                <%--  <td align="right" style="width: 80px; vertical-align: middle;">
                                    <%# Eval("Account" )%>
                                </td>--%>
                                <td align="right" style="width: 80px; vertical-align: middle;">
                                    <%# Eval("Head")%>
                                </td>
                                <td align="left" style="width: 150px; vertical-align: middle;">
                                    <%# Eval("Particulars")%>
                                </td>
                                <td align="center" style="width: 80px; vertical-align: middle;">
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