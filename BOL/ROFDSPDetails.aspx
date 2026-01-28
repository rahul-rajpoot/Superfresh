<%@ Page Title="" Language="C#" MasterPageFile="~/BOL/Locmaster.master" AutoEventWireup="true" CodeFile="ROFDSPDetails.aspx.cs" Inherits="LOC_ROFDSPDetails" %>

<%@ Register Assembly="AjaxControlToolkit" Namespace="AjaxControlToolkit" TagPrefix="cc1" %>
<asp:Content ID="Content1" ContentPlaceHolderID="ContentPlaceHolder1" runat="Server">
    <script type="text/javascript" src="http://ajax.googleapis.com/ajax/libs/jqueryui/1.8.1/jquery-ui.min.js"></script>
    <style type="text/css">
        .completionList {
            border: solid 1px Gray;
            margin: 0px;
            padding: 3px;
            height: 120px;
            overflow: auto;
            font-size: 10px;
            background-color: #FFFFFF;
            font-family: Calibri;
        }

        .listItem {
            color: #191919;
        }

        .itemHighlighted {
            background-color: #ADD6FF;
        }

        .style1 {
            color: #FF0000;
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
                           { "sType": 'string-case', "aTargets": [8] }
                   ],
                   "aoColumns": [

                                { "bSortable": false },
                                   { "bSortable": false },
                                    { "bSortable": false },
                                    { "bSortable": false },
                                   { "bSortable": false },
                                    { "bSortable": false },
                                   { "bSortable": false },
                                  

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
                    RO Details 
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
                        <asp:UpdateProgress ID="UpdateProgress1" runat="server" AssociatedUpdatePanelID="d">
                            <ProgressTemplate>
                                <img src="../image/progress new.gif" />
                            </ProgressTemplate>
                        </asp:UpdateProgress>
                    </td>
                </tr>
                <tr>
                    <td align="center">
                        <asp:UpdatePanel ID="d" runat="server">
                            <ContentTemplate>
                                <table border="0" cellpadding="0" cellspacing="0" width="100%" style="text-align: center;">
                                    <tr>
                                        <td align="left"colspan="3" style="padding-left: 25px; height: 35px;">

                                             <asp:HiddenField ID="Hf_Sessionval" runat="server" />
                                        </td>
                                    </tr>
                                   <tr>
                                        <td align="left"  style="padding-left: 25px; height: 35px;">
                                            <b>Requested By :
                                            <asp:Label ID="lblrequestedby" runat="server"></asp:Label>
                                            </b>
                                           
                                        </td>
                                        <td align="left"  style="padding-left: 25px; height: 35px;">

                                            <b>Requested Date :
                                            <asp:Label ID="lblrequestedate" runat="server"></asp:Label>
                                            </b>
                                          
                                        </td>
                                        <td align="left"  style="padding-left: 25px; height: 35px;">

                                            <b>RO Number :
                                            <asp:Label ID="lblROnumber" runat="server"></asp:Label>
                                            </b>

                                        </td>
                                    </tr>
                                       <tr>
                                        <td align="Center"  style="padding-left: 25px; height: 35px;">
                                        </td>
                                        <td align="Center"  style="padding-left: 25px; height: 35px;">
                                        </td>
                                        <td align="Center"  style="padding-left: 25px; height: 35px;">
                                        </td>
                                    </tr>
                                    <tr>
                                        <td align="center" colspan="3">
                                            <table id="tblStateGrid" runat="server" width="100%">
                                                <tr>
                                                    <td>
                                                        <asp:Repeater ID="StateGrid" runat="server" OnItemCommand="StateGrid_ItemCommand" OnItemDataBound="StateGrid_ItemDataBound1">
                                                            <HeaderTemplate>
                                                                <table id="tblDataTables" cellpadding="0" cellspacing="0" class="display format"
                                                                    style="width: 100%;">
                                                                    <thead>
                                                                        <tr>
                                                                            <th style="width: 30px">
                                                                                S.No.
                                                                            </th>
                                                                            <th style="width: 200px">
                                                                                Product Name (SKU No.)
                                                                            </th>
                                                                            <th style="width: 50px">
                                                                                MRP
                                                                            </th>
                                                                           
                                                                            <th style="width: 50px">
                                                                                DP
                                                                            </th>
                                                                          
                                                                            <th style="width: 100px">
                                                                                BV
                                                                            </th>
                                                                          <%--  <th style="width: 100px">
                                                                                Min.Qty.
                                                                            </th>
                                                                            <th style="width: 100px">
                                                                                Re-Order level
                                                                            </th>
                                                                            <th style="width: 100px">
                                                                                Max. Qty.
                                                                            </th>
                                                                            <th style="width: 100px">
                                                                                Avrg. Qty.
                                                                            </th>--%>
                                                                            <th style="width: 100px">
                                                                                Quantity In Stock
                                                                            </th>
                                                                            <th style="width: 100px">
                                                                                Require Qty.
                                                                            </th>
                                                                             <th align="center" style="width: 50px">
                                                                              Amount
                                                                            </th>
                                                                            <th align="center" style="width: 50px">
                                                                                ###
                                                                            </th>
                                                                        </tr>
                                                                    </thead>
                                                            </HeaderTemplate>
                                                            <ItemTemplate>
                                                                <tr >
                                                                    <td style="width: 30px">
                                                                        <%# Container.ItemIndex + 1%>
                                                                    </td>
                                                                    <td align="left" style="width: 100px">
                                                                        <asp:Label ID="lblproductname" runat="server" Text='<%# Eval("Pname")%>'></asp:Label>
                                                                        (<asp:Label ID="lblsKuno" runat="server" Text='<%# Eval("Pcode")%>'></asp:Label>)
                                                                        <asp:Label ID="lblpid" runat="server" Visible="false" Text='<%# Eval("PID")%>'></asp:Label>
                                                                    </td>
                                                                    <td align="right" style="width: 50px">
                                                                        <asp:Label ID="lblMRP" runat="server" Text='<%# Eval("MRP","{0:f}") %>'></asp:Label>
                                                                    </td>
                                                                   <%-- <td align="right" style="width: 50px">
                                                                        <asp:Label ID="lbloffer" runat="server" Text='<%# Eval("OfferPrice","{0:f}") %>'></asp:Label>
                                                                    </td>--%>
                                                                    <td align="right" style="width: 50px">
                                                                        <asp:Label ID="lbldp" runat="server" Text='<%# Eval("DP","{0:f}") %>'></asp:Label>
                                                                    </td>
                                                                   
                                                                    <td align="right" style="width: 50px">
                                                                        <asp:Label ID="lblfp" runat="server" Text='<%# Eval("BV","{0:f}") %>'></asp:Label>
                                                                    </td>
                                                                   <%-- <td align="right" style="width: 50px">
                                                                        <asp:Label ID="lblminqty" runat="server" Text='<%# Eval("PDP_Min_QTY") %>'></asp:Label>
                                                                    </td>
                                                                    <td align="right" style="width: 50px">
                                                                        <asp:Label ID="lblreorderlevel" runat="server" Text='<%# Eval("PDP_Reorder_qty") %>'></asp:Label>
                                                                    </td>
                                                                    <td align="right" style="width: 50px">
                                                                        <asp:Label ID="lblMaxqty" runat="server" Text='<%# Eval("PDP_Max_QTY") %>'></asp:Label>
                                                                    </td>
                                                                    <td align="right" style="width: 50px">
                                                                        <asp:Label ID="lblavergqty" runat="server" Text='<%# Eval("PDP_Avr_QTY") %>'></asp:Label>
                                                                    </td>--%>
                                                                    <td align="right" style="width: 50px">
                                                                        <asp:Label ID="lblQS" runat="server" Text='<%# Eval("QuantityInStock") %>'></asp:Label>
                                                                    </td>
                                                            <td align="right" style="width: 50px">
                                                                        <asp:TextBox ID="TextBox1" runat="server" Width="50px" AutoPostBack="true" Text='<%# Eval("requestQTY") %>' OnTextChanged="txtquantity_TextChanged"></asp:TextBox>
                                                                        <cc1:FilteredTextBoxExtender ID="FilteredTextBoxExtender2" TargetControlID="TextBox1"
                                                                            FilterType="Numbers" runat="server">
                                                                        </cc1:FilteredTextBoxExtender>
                                                                    </td> 
                                                                    <td align="right" style="width: 50px">
                                                                        <asp:Label ID="lbltotalfranchissAmount" runat="server"  >0</asp:Label>
                                                                    </td>
                                                                    <td align="center" style="width: 50px">
                                                                        <asp:Button ID="DE1" runat="server" Text="Remove" CommandArgument='<%# DataBinder.Eval(Container,"ItemIndex")%>'
                                                                            CommandName="Delete" />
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
                                                    <td style="height: 30px;">
                                                            <table id="FIELDSET1" runat="server" style="width: 100%;">
                                                            <tr>
                                                                <td align="center" colspan="6">
                                                                    &nbsp;<asp:Label ID="lblMsg" Font-Size="12px" runat="server" ForeColor="#C00000"
                                                                        EnableViewState="false"></asp:Label>
                                                                </td>
                                                            </tr>
                                                            <tr>
                                                                <td colspan="6" align="right" style="padding-right: 100px; ">
                                                                    Total MRP&nbsp;:&nbsp;<asp:Label ID="lbltotalMRP" Font-Size="12px" runat="server"
                                                                        Style="font-weight: 700">0.0</asp:Label>
                                                                </td>
                                                            </tr>
                                                            <tr>
                                                                <td colspan="6" align="right" style="padding-right: 100px; ">
                                                                    Total DP&nbsp;:&nbsp;<asp:Label ID="lbltotalmargin" Font-Size="12px" runat="server"
                                                                        Style="font-weight: 700">0.0</asp:Label>
                                                                </td>
                                                            </tr>
                                                           
                                                            <tr>
                                                                <td align="center" colspan="6">
                                                                    <asp:ValidationSummary ID="ValidationSummary1" runat="server" ShowMessageBox="True"
                                                                        ShowSummary="False" ValidationGroup="g1" />
                                                                </td>
                                                            </tr>
                                                            <tr id="trsumitRO" runat="server">
                                                                <td colspan="6" align="center" style="height: 25px;">
                                                                    <asp:HiddenField ID="HiddenField1" runat="server" />
                                                                    <asp:ImageButton ID="btnsubmit" runat="server" ImageUrl="images/but_confirm.gif"
                                                                        OnClick="btnsubmit_Click2" />
                                                                    &nbsp; &nbsp;
                                                                    <asp:ImageButton ID="btncancel1" runat="server" ImageUrl="~/images/but_cancel.gif"
                                                                        OnClick="btncancel1_Click" />
                                                                </td>
                                                            </tr>
                                                        </table>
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

