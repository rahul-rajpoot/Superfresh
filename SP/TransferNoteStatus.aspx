<%@ Page Title="" Language="C#" MasterPageFile="~/SP/dynamicBF.master" AutoEventWireup="true" CodeFile="TransferNoteStatus.aspx.cs" Inherits="BO_TransferNoteStatus" %>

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
						{ "sType": 'string-case', "aTargets": [8] }
					],
                "aoColumns": [
                                null,
								null,
                                null,
                                null,
                                null,
                                 null,
                                null, null,


                                { "bSortable": false }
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
                    Requested Order Status
                </div>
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
                       <%-- <asp:UpdateProgress ID="UpdateProgress1" runat="server" AssociatedUpdatePanelID="UpdatePanel1">
                            <ProgressTemplate>
                                <img src="../image/progress new.gif" />
                            </ProgressTemplate>
                        </asp:UpdateProgress>--%>
                        <%--<asp:UpdatePanel ID="UpdatePanel1" runat="server">
                            <ContentTemplate>--%>
                                <table border="0" cellpadding="0" cellspacing="0" width="100%" style="text-align: center;">
                                   
                            
                                    <tr>
                                        <td align="center" colspan="3">
                                            <table id="tblStateGrid" runat="server" width="100%">
                                                <tr>
                                                    <td style="height: 30px;">
                                                        <table id="Table2" runat="server" style="width: 100%;">
                                                         <tr>
                                                                <td align="center" colspan="6">
                                                                    &nbsp;<asp:Label ID="lblMsg" Font-Size="12px" runat="server" ForeColor="#C00000"
                                                                        EnableViewState="false"></asp:Label>
                                                                </td>
                                                            </tr>
                                                            <tr>
                                                                <td>
                                                                    <table align="center" class="table_pdp" style="width:70%; padding:20px">
                                                                        <tr>
                                                                            <td style="width:20%">
                                                                                Search
                                                                            </td>
                                                                    <td style="width:20%">
                                                                        <asp:TextBox id="txtfromdate" runat="server"></asp:TextBox>
                                                                        <asp:ImageButton id="imgcal" runat="server" ImageUrl="~/images/Calendar.gif" OnClientClick="return false" return="false" />
                                                                        <cc1:CalendarExtender ID="CalendarExtender1" runat="server" Format="dd/MM/yyyy" PopupButtonID="imgcal" TargetControlID="txtfromdate"></cc1:CalendarExtender>
                                                                    </td>
                                                                    <td style="width:20%">
                                                                        <asp:TextBox id="txttodate" runat="server"></asp:TextBox>
                                                                        <asp:ImageButton id="ImageButton1" runat="server" ImageUrl="~/images/Calendar.gif" OnClientClick="return false" return="false" />
                                                                        <cc1:CalendarExtender ID="CalendarExtender2" runat="server" Format="dd/MM/yyyy" PopupButtonID="ImageButton1" TargetControlID="txttodate"></cc1:CalendarExtender>
                                                                    </td>
                                                                <td style="width:20%">
                                                                        <asp:ImageButton ID="ImageButton2" runat="server" ImageUrl="~/images/but_submit.gif" OnClick="ImageButton1_Click"
                                                                        Text="Save"  Style="height: 17px" />
                                                                    </td>
                                                                                                                               
                                                                <td align="right" style="width:20%;">
                                                                    <asp:ImageButton ID="imageexcel" runat="server" ImageUrl="~/images/Excel-32-d.gif"
                                                                        ToolTip="Export To Excel" OnClick="imageexcel_Click" />
                                                                </td>
                                                            </tr>
                                                            
                                                                </table>
                                                                </td>
                                                            </tr>
                                                            
                                                            <tr>
                                                                <td colspan="4" align="center" style="padding-top:15px">
                                                                    <asp:Repeater ID="repeter1" runat="server" OnItemDataBound="repeter1_ItemDataBound">
                                                                        <HeaderTemplate>
                                                                            <table id="tblDataTables" cellpadding="0" cellspacing="0" class="display format"
                                                                                style="width: 100%;">
                                                                                <thead>
                                                                                    <tr>
                                                                                        <th style="width: 30px">
                                                                                            S.No.
                                                                                        </th>
                                                                                         <th style="width: 100px">
                                                                                            TO No.
                                                                                        </th>
                                                                                        <th style="width: 100px">
                                                                                             From
                                                                                        </th>
                                                                                      
                                                                                        <th style="width: 100px">
                                                                                            TO Date
                                                                                        </th>
                                                                                        <th style="width: 100px">
                                                                                            Expected Date
                                                                                        </th>
                                                                                        <th style="width: 100px">
                                                                                            No. of ITEM
                                                                                        </th>
                                                                                        <th style="width: 100px">
                                                                                            No. of Quantity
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
                                                                                <td align="left" style="width: 100px">
                                                                                 
                                                                                 
                                                                                    <asp:Label ID="lbltransferfrom" runat="server" Text='<%# Eval("PONUMBER")%>'></asp:Label>
                                                                                    <asp:Label ID="lblpostatus" runat="server" Visible="false" Text='<%#Eval("postatus") %>'></asp:Label>
                                                                                    <asp:Label ID="lblpoid" runat="server" Visible="false" Text='<%#Eval("poid") %>'></asp:Label>
                                                                                </td>
                                                                               <td align="left" style="width: 100px">
                                                                                 
                                                                                    <asp:Label ID="Label1" runat="server" Text='<%# Eval("warehousename")%>'></asp:Label>
                                                                                </td>
                                                                                <td align="left" style="width: 100px">
                                                                                    <asp:Label ID="lblconfirmdate" runat="server" Text='<%# Eval("poGenerateddate","{0:dd/MM/yyyy}")%>'></asp:Label>
                                                                                </td>
                                                                                <td align="left" style="width: 100px">
                                                                                    <asp:Label ID="lblorderdate" runat="server" Text='<%# Eval("POdate","{0:dd/MM/yyyy}")%>'></asp:Label>
                                                                                </td>
                                                                                <td align="right" style="width: 50px">
                                                                                    <%# Eval("ItemQty")%>
                                                                                </td>
                                                                                <td align="right" style="width: 50px">
                                                                                    <asp:Label ID="lblQTY" runat="server" Text='<%# Eval("Qty")%>' Width="40px"></asp:Label>
                                                                                </td>
                                                                                <td align="right" style="width: 50px">
                                                                                    <asp:Label ID="lblstatus" runat="server" Text='<%# Eval("Status")%>'></asp:Label>
                                                                                </td>
                                                                                <td align="center" style="width: 100px">
                                                                                    <asp:HyperLink ID="hyp" runat="server" NavigateUrl='<%# Eval("poid","GeneratetotoBdetails.aspx?id={0}") %>'
                                                                                        Text="Details" ></asp:HyperLink>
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
                                                                    <div style="display: none; margin-left: 40px;">
                                                                        <asp:GridView ID="gridview" runat="server" AutoGenerateColumns="false">
                                                                            <Columns>
                                                                                <asp:TemplateField HeaderText="S.NO.">
                                                                                    <ItemTemplate>
                                                                                        <asp:Label ID="lblsno" runat="server" Text="<%# Container.DataItemIndex+1 %>"></asp:Label>
                                                                                    </ItemTemplate>
                                                                                </asp:TemplateField>
                                                                                <asp:TemplateField HeaderText="TO No.">
                                                                                    <ItemTemplate>
                                                                                      
                                                                                    <asp:Label ID="lbltransferfrom" runat="server" Text='<%# Eval("PONUMBER")%>'></asp:Label>
                                                                                    <asp:Label ID="lblpostatus" runat="server" Visible="false" Text='<%#Eval("postatus") %>'></asp:Label>
                                                                                    <asp:Label ID="lblpoid" runat="server" Visible="false" Text='<%#Eval("poid") %>'></asp:Label>
                                                                                    </ItemTemplate>
                                                                                </asp:TemplateField>
                                                                                <asp:TemplateField HeaderText="From">
                                                                                    <ItemTemplate>
                                                                                          <asp:Label ID="Label1" runat="server" Text='<%# Eval("warehousename")%>'></asp:Label>
                                                                                    </ItemTemplate>
                                                                                </asp:TemplateField>
                                                                                <asp:TemplateField HeaderText="PO Date">
                                                                                    <ItemTemplate>
                                                                                        <asp:Label ID="lblorderdate" runat="server" Text='<%# Eval("POdate","{0:dd/MM/yyyy}")%>'></asp:Label>
                                                                                    </ItemTemplate>
                                                                                </asp:TemplateField>
                                                                                <asp:TemplateField HeaderText="Expected Date">
                                                                                    <ItemTemplate>
                                                                                         <asp:Label ID="lblconfirmdate" runat="server" Text='<%# Eval("poGenerateddate","{0:dd/MM/yyyy}")%>'></asp:Label>
                                                                                    </ItemTemplate>
                                                                                </asp:TemplateField>
                                                                                <asp:TemplateField HeaderText="No. Of Items">
                                                                                    <ItemTemplate>
                                                                                         <%# Eval("ItemQty")%>
                                                                                    </ItemTemplate>
                                                                                </asp:TemplateField>
                                                                                 <asp:TemplateField HeaderText="No. Of Quantity">
                                                                                    <ItemTemplate>
                                                                                         <asp:Label ID="lblQTY" runat="server" Text='<%# Eval("Qty")%>' Width="40px"></asp:Label>
                                                                                    </ItemTemplate>
                                                                                </asp:TemplateField>
                                                                                 <asp:TemplateField HeaderText="Status">
                                                                                    <ItemTemplate>
                                                                                        <asp:Label ID="lblstatus" runat="server" Text='<%# Eval("Status")%>'></asp:Label>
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
                                        </td>
                                    </tr>
                                </table>
                           <%-- </ContentTemplate>
                        </asp:UpdatePanel>--%>
                    </td>
                </tr>
            </table>
        </div>
    </div>
</asp:Content>

