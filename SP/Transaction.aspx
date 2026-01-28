<%@ Page Title="" Language="C#" MasterPageFile="~/SP/dynamicBF.master" AutoEventWireup="true" CodeFile="Transaction.aspx.cs" Inherits="SP_Transaction" %>


<%@ Register Assembly="AjaxControlToolkit" Namespace="AjaxControlToolkit" TagPrefix="cc1" %>

<asp:Content ID="Content1" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">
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
            color: #FF0000;
        }
    </style>
    <div class="content_pane_top">
        <div class="content_pane_top_right">
            <div class="content_pane_mid">
                <div class="content_pane_top_head">
                </div>
                <div class="content_pane_top_status">
                    Transaction</div>
                <div class="content_pane_top_sep">
                </div>
            </div>
        </div>
    </div>
    <div class="content_pane_cont" id="contentPane">
        <%--<div align="center" class="input_content" id="FIELDSET1" runat="server" style="width: 100%">--%>
        <table style="width: 100%" id="TABLE2" runat="server">
            <tr>
                <td align="left" style="padding-left: 50px; height: 25px; margin-top: 50px;">
                </td>
            </tr>
            <tr>
                <td align="left" style="padding-left: 30px; margin-top: 50px; height: 25px;">
                    <asp:ImageButton ID="but_new_receive" runat="server" ImageUrl="~/images/but_new_receive.gif"
                        OnClick="opentrasaction_Click" Text="Submit" />
                    <asp:ImageButton ID="but_new_transaction" runat="server" ImageUrl="~/images/but_new_transaction.gif"
                        OnClick="opentrasaction_Click" Text="Submit" Style="height: 17px" />
                </td>
            </tr>
            <tr>
                <td align="center">
                    <asp:Label ID="lblmessage" runat="server" EnableViewState="false"></asp:Label>
                </td>
            </tr>
            <tr>
                <td id="tabopenTransaction" runat="server" visible="false">
                      <asp:UpdatePanel ID="updatecust" runat="server">
                <ContentTemplate>
                    <table width="100%">
                        <tr>
                            <td align="center" style="width: 100%">
                                <table class="infoTable" style="width: 80%; padding: 5PX; border: 1px solid #0099CC;
                                    box-shadow: inset 0px 0px 8px #90B6D8; border-radius: 10px;">
                                    <tr>
                                        <td align="left" style="height: 27px" colspan="6">
                                            <strong><asp:Label ID="lbltrashead" runat="server" ></asp:Label> </strong>
                                            <hr />
                                        </td>
                                    </tr>
                                    <tr>
                                        <td align="right" style="width: 18%; font-size: 10px;">
                                            Account<span class="style1">*</span>
                                        </td>
                                        <td align="center" style="width: 2%;">
                                            :
                                        </td>
                                        <td align="left" style="width: 30%;">
                                            <asp:DropDownList ID="ddlaccount" runat="server" AutoPostBack="true"  Style="width: 165px;
                                                font-size: 10px;" >
                                                <asp:ListItem>-- Select --</asp:ListItem>
                                                <asp:ListItem Value="4"  Selected="true">MSP</asp:ListItem>
                                               <%-- <asp:ListItem Value="Company">Company</asp:ListItem>--%>
                                            </asp:DropDownList>
                                        </td>
                                        <td align="right" style="width: 18%; font-size: 10px;">
                                            Type<span class="style1">*</span>
                                        </td>
                                        <td align="center" style="width: 2%; height: 27px; font-weight: 100; font-size: 10px;">
                                            :
                                        </td>
                                        <td align="left" style="width: 30%;">
                                            <asp:DropDownList ID="ddltype" AutoPostBack="true" runat="server" Font-Size="10px"
                                                Style="width: 165px" OnSelectedIndexChanged="ddltype_SelectedIndexChanged">
                                                <asp:ListItem>-- Type --</asp:ListItem>
                                          <asp:ListItem Value="Payment">Payment</asp:ListItem>
                                                <asp:ListItem Value="Receive">Recieve</asp:ListItem>
                                            </asp:DropDownList>
                                        </td>
                                    </tr>
                                    <tr>
                                        <td align="right" style="width: 18%; font-size: 10px;">
                                            Acccount Party<span class="style1">*</span>
                                        </td>
                                        <td align="center" style="width: 2%; height: 27px; font-weight: 100; font-size: 10px;">
                                            :
                                        </td>
                                        <td align="left" style="width: 30%">
                                            <asp:DropDownList ID="ddlaccountparty" runat="server" AutoPostBack="true" Style="width: 165px;
                                                font-size: 10px;" 
                                                onselectedindexchanged="ddlaccountparty_SelectedIndexChanged" >
                                                <asp:ListItem >-- Party Name--</asp:ListItem>
                                            </asp:DropDownList>
                                        </td>
                                        <td align="right" style="width: 18%; font-size: 10px;">
                                            Head<span class="style1">*</span>
                                        </td>
                                        <td align="center" style="width: 2%;">
                                            :
                                        </td>
                                        <td align="left" style="width: 30%;">
                                            <asp:DropDownList ID="ddlhead" AutoPostBack="true" runat="server" 
                                                Style="width: 165px; font-size: 10px;" 
                                                onselectedindexchanged="ddlhead_SelectedIndexChanged">
                                                <asp:ListItem>-- Head --</asp:ListItem>
                                            </asp:DropDownList>
                                        </td>
                                    </tr>
                                    <tr>
                                        <td align="right" colspan="6">
                                            <table id="tabdetails" runat="server" visible="false" width="100%">
                                                <tr>
                                                    <td align="left" colspan="6" style="font-size: 10px;">
                                                        <hr />
                                                        Account Party Details :
                                                        <hr />
                                                    </td>
                                                </tr>
                                                <tr id="Tr3" runat="server" visible="true">
                                                    <td align="right" style="width: 18%; font-size: 10px;">
                                                        Party Name
                                                    </td>
                                                    <td align="center" style="width: 2%;">
                                                        :
                                                    </td>
                                                    <td align="left" style="width: 30%;" colspan="4">
                                                        <asp:Label ID="lblpartyname" runat="server" Font-Size="10px" Text="Label"></asp:Label>
                                                    </td>
                                                </tr>
                                                <tr id="a1" runat="server" visible="true">
                                                    <td align="right" style="width: 18%; font-size: 10px;">
                                                        Contact Person
                                                    </td>
                                                    <td align="center" style="width: 2%;">
                                                        :
                                                    </td>
                                                    <td align="left" style="width: 30%;">
                                                        <asp:Label ID="lblcontactperson" runat="server" Font-Size="10px" Text="Label"></asp:Label>
                                                    </td>
                                                    <td align="right" style="width: 18%; font-size: 10px;">
                                                        Code/TIN/GRN&nbsp;No.
                                                    </td>
                                                    <td align="center" style="width: 2%; height: 27px; font-weight: 100; font-size: 10px;">
                                                        :
                                                    </td>
                                                    <td align="left" style="width: 30%;">
                                                        <asp:Label ID="lblcodeTinGrn" runat="server" Font-Size="10px" Text="Label"></asp:Label>
                                                    </td>
                                                </tr>
                                                <tr>
                                                    <td align="right" style="width: 18%; font-size: 10px; height: 27px;">
                                                        Address
                                                    </td>
                                                    <td align="center" width="2%">
                                                        :
                                                    </td>
                                                    <td align="left" colspan="3" style="width: 40%;">
                                                        <asp:Label ID="lblpartyaddess" runat="server" Font-Size="10px" Text="Label"></asp:Label>
                                                    </td>
                                                     <td align="left" colspan="1" style="width:60%;">
                                                         
                                                    </td>
                                                </tr>
                                                <tr>
                                                    <td align="right" style="width: 18%; font-size: 10px; height: 27px;">
                                                        Email
                                                    </td>
                                                    <td align="center" style="width: 1%;">
                                                        :
                                                    </td>
                                                    <td align="left">
                                                        <asp:Label ID="lblemail" runat="server" Font-Size="10px" Text="Label"></asp:Label>
                                                    </td>
                                                    <td align="right" style="width: 18%; font-size: 10px;">
                                                        Mobile No.
                                                    </td>
                                                    <td align="center" style="width: 2%; height: 27px; font-weight: 100; font-size: 10px;">
                                                        :
                                                    </td>
                                                    <td align="left" style="width: 30%;">
                                                        <asp:Label ID="lblmobile" runat="server" Font-Size="10px" Text="Label"></asp:Label>
                                                    </td>
                                                </tr>
                                                <tr>
                                                    <td align="left" colspan="6" style="font-size: 10px;">
                                                        <hr>
                                                        Payment Details :
                                                        <hr />
                                                    </td>
                                                </tr>
                                                <tr id="Tr1" runat="server" visible="true">
                                                    <td align="right" style="width: 18%; font-size: 10px;">
                                                        Amount<span class="style1">*</span>
                                                    </td>
                                                    <td align="center" style="width: 2%;">
                                                        :
                                                    </td>
                                                    <td align="left" style="width: 30%;">
                                                        <asp:TextBox ID="txtamount" runat="server" Font-Size="10px" Width="163px"></asp:TextBox>
                                                        <cc1:FilteredTextBoxExtender ID="FilteredTextBoxExtender4" runat="server" TargetControlID="txtamount"
                                                            ValidChars="0.123456789">
                                                        </cc1:FilteredTextBoxExtender>
                                                    </td>
                                                    <td align="right" style="width: 18%; font-size: 10px;">
                                                        Mode of Payment<span class="style1">*</span>
                                                    </td>
                                                    <td align="center" style="width: 2%; height: 27px; font-weight: 100; font-size: 10px;">
                                                        :
                                                    </td>
                                                    <td align="left" style="width: 30%;">
                                                        <asp:DropDownList ID="ddlmodeofpayment" runat="server" AutoPostBack="true" Style="width: 165px;
                                                            font-size: 10px;" OnSelectedIndexChanged="ddlmodeofpayment_SelectedIndexChanged">
                                                            <asp:ListItem Value="0">-- Mode --</asp:ListItem>
                                                            <asp:ListItem Value="BankDeposit">Bank Deposit</asp:ListItem>
                                                            <asp:ListItem Value="Transfer">Bank Transfer</asp:ListItem>
                                                             <asp:ListItem Value="Geteway">Payment Gateway</asp:ListItem>
                                                            <asp:ListItem Value="Cash">Cash</asp:ListItem>
                                                            <asp:ListItem Value="Cheque">Cheque</asp:ListItem>
                                                            <asp:ListItem Value="Draft">Demand Draft</asp:ListItem>
                                                        </asp:DropDownList>
                                                    </td>
                                                </tr>
                                                <tr id="trbank" runat="server" visible="false">
                                                    <td align="right" style="width: 18%; font-size: 10px;">
                                                        Bank Name<span class="style1">*</span>
                                                    </td>
                                                    <td align="center" style="width: 2%;">
                                                        :
                                                    </td>
                                                    <td align="left" style="width: 30%;">
                                                        <asp:TextBox ID="txtbankname" runat="server" Font-Size="10px" Width="163px"></asp:TextBox>
                                                    </td>
                                                    <td align="right" style="width: 18%; font-size: 10px;">
                                                        Reference No.<span class="style1">*</span>
                                                    </td>
                                                    <td align="center" style="width: 2%; height: 27px; font-weight: 100; font-size: 10px;">
                                                        :
                                                    </td>
                                                    <td align="left" style="width: 30%;">
                                                        <asp:TextBox ID="txtreferno" runat="server" Font-Size="10px" Width="163px"></asp:TextBox>
                                                    </td>
                                                </tr>
                                                <tr id="Tr4" runat="server" visible="true">
                                                    <td align="right" style="width: 18%; font-size: 10px;">
                                                        Payment Date<span class="style1">*</span>
                                                    </td>
                                                    <td align="center" style="width: 2%;">
                                                        :
                                                    </td>
                                                    <td align="left" style="width: 30%;">
                                                        <asp:TextBox ID="txtdate" runat="server" Font-Size="10px" Width="100px"></asp:TextBox>
                                                        <asp:ImageButton ID="ImageButton2" runat="server" ImageUrl="~/images/Calendar.gif"
                                                            OnClientClick="return false" return="false" onclick="ImageButton2_Click" />
                                                        <cc1:CalendarExtender ID="CalendarExtender1" runat="server" Format="dd/MM/yyyy" PopupButtonID="ImageButton2"
                                                            TargetControlID="txtdate">
                                                        </cc1:CalendarExtender>
                                                    </td>
                                                    <td align="right" style="width: 18%; font-size: 10px;">
                                                        Transfer By<span class="style1">*</span>
                                                    </td>
                                                    <td align="center" style="width: 2%; height: 27px; font-weight: 100; font-size: 10px;">
                                                        :
                                                    </td>
                                                    <td align="left" style="width: 30%;">
                                                        <asp:TextBox ID="txttransferby" runat="server" Font-Size="10px" Width="163px"></asp:TextBox>
                                                    </td>
                                                </tr>
                                                <tr id="Tr2" runat="server" visible="true">
                                                    <td align="right" style="width: 18%; font-size: 10px;">
                                                        Transaction Status<span class="style1">*</span>
                                                    </td>
                                                    <td align="center" style="width: 2%;">
                                                        :
                                                    </td>
                                                    <td align="left" style="width: 30%;">
                                                        <asp:RadioButtonList ID="radioTRstatus" runat="server" Font-Size="10px" Enabled="false" RepeatDirection="Horizontal">
                                                            <asp:ListItem Value="Confirmed">Confirm</asp:ListItem>
                                                            <asp:ListItem Value="Pending" Selected="True">Pending</asp:ListItem>
                                                            <asp:ListItem Value="Reject">Reject</asp:ListItem>
                                                        </asp:RadioButtonList>
                                                    </td>
                                                    <td align="right" style="width: 18%; font-size: 10px;">
                                                        Desc.<span class="style1">*</span>
                                                    </td>
                                                    <td align="center" style="width: 2%; height: 27px; font-weight: 100; font-size: 10px;">
                                                        :
                                                    </td>
                                                    <td align="left" style="width: 30%;">
                                                        <asp:TextBox ID="txtdesc" runat="server" Font-Size="10px" TextMode="MultiLine" Height="35px"
                                                            Width="163px"></asp:TextBox>
                                                    </td>
                                                </tr>
                                            </table>
                                        </td>
                                    </tr>
                                    <tr>
                                        <td align="right" colspan="6">
                                            &nbsp;
                                        </td>
                                    </tr>
                                </table>
                            </td>
                        </tr>
                        <tr>
                              <td align="center">
                                  <asp:UpdateProgress ID="UpdateProgress1" AssociatedUpdatePanelID="updatecust" runat="server">
                                                <ProgressTemplate>
                                                    <img src="images/progress new.gif" alt="Please Wait.." />
                                                    <%--<img src="../BOA/Images/Progressbar_Content.gif" />--%>
                                                </ProgressTemplate>
                                            </asp:UpdateProgress>
                            </td>
                        <tr>
                            <td align="center">
                                <asp:ImageButton ID="btnsubmit" runat="server" ImageUrl="~/images/but_submit.gif"
                                    OnClick="btnsubmit_Click" Text="Submit" />
                                &nbsp; &nbsp;
                                <asp:ImageButton ID="btncancel1" runat="server" ImageUrl="~/images/but_reset.gif"
                                    Text="Cancel" OnClick="btncancel1_Click" />
                            </td>
                        </tr>
                    </table>
                    </ContentTemplate>
                          </asp:UpdatePanel>
                </td>
            </tr>
            <tr>
                <td>
                    <table id="tabTransaction" runat="server" width="100%" style="font-size: 10px;">
                        <tr>
                            <td>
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
                                                        Ledger
                                                    </th>
                                                    <th align="center" style="width: 150px">
                                                        Party Name
                                                    </th>
                                                    <th align="center" style="width: 100px">
                                                        Transaction date
                                                    </th>
                                                    <th align="center" style="width: 100px">
                                                        Head
                                                    </th>
                                                    <th align="center" style="width: 150px">
                                                        Particulars
                                                    </th>
                                                    <th align="center" style="width: 80px">
                                                        Amount
                                                    </th>
                                                    <th align="center" style="width: 80px">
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
                                            <%--  <td align="center" style="width: 80px; vertical-align: middle;">
                                               
                                            </td>--%>
                                            <td align="center" style="width: 80px; vertical-align: middle;">
                                                <%# Eval("Ledger")%>
                                            </td>
                                            <td align="left" style="width: 150px; vertical-align: middle;">
                                                <%# Eval("PartyName")%>
                                            </td>
                                            <td align="right" style="width: 80px; vertical-align: middle;">
                                                <%# Eval("transdate")%>
                                            </td>
                                            <td align="right" style="width: 80px; vertical-align: middle;">
                                                <%# Eval("Head")%>
                                            </td>
                                            <td align="left" style="width: 80px; vertical-align: middle;">
                                                <%# Eval("Descriptions")%>
                                            </td>
                                            <td align="center" style="width: 80px; vertical-align: middle;">
                                                <%# Eval("Amount", "{0:f}")%>
                                            </td>
                                            <td align="center" style="width: 80px; vertical-align: middle;">
                                                <%# Eval("transStatus")%>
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
                </td>
            </tr>
        </table>
        <%--</div>--%>
    </div>

</asp:Content>

