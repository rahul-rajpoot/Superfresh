<%@ Page Title="" Language="C#" MasterPageFile="~/SP/dynamicBF.master" AutoEventWireup="true"
    CodeFile="LProduct.aspx.cs" Inherits="BO_LProduct" %>

<%@ Register Assembly="AjaxControlToolkit" Namespace="AjaxControlToolkit" TagPrefix="cc1" %>
<asp:Content ID="Content1" ContentPlaceHolderID="ContentPlaceHolder1" runat="Server">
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
        #trrows
        {
            display: none;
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
            color: #FF3300;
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
						{ "sType": 'string-case', "aTargets": [5] }
					],
                "aoColumns": [{ "bSortable": false },
                                { "bSortable": false },
                                { "bSortable": false },
                                { "bSortable": false },
                                { "bSortable": false },
                                { "bSortable": false },
                               // { "bSortable": false },
                               // { "bSortable": false },
                                  //{ "bSortable": false },

                                ]
            });
        });

    </script>
    <script language="javascript" type="text/javascript">

        function enterNumeric(txt) {

            var sText = txt.value
            validText = sText.substring(0, sText.length - 1)
            var ValidChars = "0123456789.";
            var Char;
            for (i = 0; i < sText.length; i++) {
                Char = sText.charAt(i);
                if (ValidChars.indexOf(Char) == -1) {
                    txt.value = validText
                }
            }
        }
       
    </script>
    <style type="text/css">
        .completionList
        {
            border: solid 1px Gray;
            margin: 0px;
            padding: 3px; /*height: 120px;*/
            overflow: auto;
            font-size: 8px;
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
    </style>
    <div class="content_pane_top">
        <div class="content_pane_top_right">
            <div class="content_pane_mid">
                <div class="content_pane_top_head">
                </div>
                <div class="content_pane_top_status">
                    Product List&nbsp;
                </div>
                <div class="content_pane_top_sep">
                </div>
            </div>
        </div>
    </div>
    <div class="content_pane_cont" id="contentPane" align="center">
        <%--  <asp:UpdatePanel ID="UpdatePanel1" runat="server">
            <ContentTemplate>--%>
        <table width="100%">
            <tr>
                <td height="25px" colspan="2" align="center">
                    <%--  <asp:UpdateProgress ID="UpdateProgress1" runat="server" AssociatedUpdatePanelID="UpdatePanel1">
                                <ProgressTemplate>
                                    <img src="images/progress new.gif" />
                                </ProgressTemplate>
                            </asp:UpdateProgress>--%>
                    <asp:Label ID="lblsms" runat="server" EnableViewState="False" ForeColor="Red"></asp:Label>
                </td>
            </tr>
            <tr>
                <td align="center">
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
                                        <td style="width: 19%;" align="center">
                                            <asp:DropDownList ID="ddlcategory" runat="server" Width="160px">
                                            </asp:DropDownList>
                                        </td>
                                        <td height="16px" valign="middle" align="center" style="padding-left: 15px; padding-top: 5px;
                                            width: 20%;">
                                            <asp:TextBox ID="txtsku" runat="server" Font-Size="10px" Width="135px" placeholder="Enter SKU No."></asp:TextBox>
                                            <cc1:AutoCompleteExtender ServiceMethod="GetSKUNOList" MinimumPrefixLength="2" CompletionInterval="100"
                                                EnableCaching="false" CompletionSetCount="10" TargetControlID="txtsku" UseContextKey="true"
                                                ID="AutoCompleteExtender1" runat="server" FirstRowSelected="false" CompletionListCssClass="completionList"
                                                CompletionListHighlightedItemCssClass="itemHighlighted" CompletionListItemCssClass="listItem">
                                            </cc1:AutoCompleteExtender>
                                        </td>
                                        <td height="16px" valign="middle" align="center" style="padding-left: 15px; padding-top: 5px;
                                            width: 30%;">
                                            <asp:TextBox ID="txtpname" runat="server" Font-Size="10px" Width="255px" placeholder="Enter Product Name"></asp:TextBox>
                                            <cc1:AutoCompleteExtender ServiceMethod="getproductList" MinimumPrefixLength="2"
                                                CompletionInterval="100" EnableCaching="false" CompletionSetCount="10" TargetControlID="txtpname"
                                                UseContextKey="true" ID="AutoCompleteExtender3" runat="server" FirstRowSelected="false"
                                                CompletionListCssClass="completionList" CompletionListHighlightedItemCssClass="itemHighlighted"
                                                CompletionListItemCssClass="listItem">
                                            </cc1:AutoCompleteExtender>
                                        </td>
                                        <td align="right" style="width: 20%; padding-right: 20px; padding-top: 4px;" valign="middle">
                                            <asp:ImageButton ID="btnSearch" ValidationGroup="g1" runat="server" ImageUrl="images/but_submit.gif"
                                                Text="Search" Style="height: 17px" OnClick="btnSearch_Click" />&nbsp;&nbsp
                                        </td>
                                          <td width="6%">
                                        <asp:ImageButton ID="reset" runat="server" ImageUrl="~/images/but_reset.gif" Height="17px" OnClick="reset_Click" />
                                    </td>
                                    <td width="6%" align="right" style="padding-right: 10px;">
                                        <asp:ImageButton ID="imageexcel" Style="margin-left: 50px;" runat="server" ImageUrl="~/images/Excel-32-d.gif"
                                            ToolTip="Get Product List" OnClick="imageexcel_Click" />
                                    </td>
                                    </tr>
                                </table>
                            </td>
                        </tr>
                    </table>
                </td>
            </tr>
            <tr id="trGridHead" runat="server">
                <td colspan="2" style="padding: 0 0 10px 15px; font-weight: bold;" align="left">
                </td>
            </tr>
            <tr id="trGridbind" runat="server">
                <td height="25px" colspan="2" align="center">
                    <asp:Label ID="lblresult" runat="server" EnableViewState="False" ForeColor="Red"></asp:Label>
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
                                            SKU No.
                                        </th>
                                        <th align="left" width="20%">
                                            Product Name
                                        </th>
                                        <th align="left" width="5%">
                                            MRP
                                        </th>
                                        <th align="left" width="5%">
                                            DP
                                        </th>
                                        <th align="left" width="5%">
                                            BV
                                        </th>
                                       <%-- <th align="left" width="5%">
                                            Courier Charge
                                        </th>--%>
                                        <%--<th align="left" width="5%">
                                            MSS/ DSP Margin
                                        </th>
                                        <th align="left" width="8%">
                                            MSS/ DSP Price
                                        </th>--%>
                                    </tr>
                                </thead>
                        </HeaderTemplate>
                        <ItemTemplate>
                            <tr class="repOdd">
                                <td width="3%">
                                    <%# Container.ItemIndex+1 %>
                                </td>
                                <td align="left" width="8%">
                                    <asp:HiddenField ID="Hf_pid" runat="server" Value='<%# Eval("pid")%>' />
                                    <%--  <asp:HiddenField ID="Hf_Vid" runat="server" Value='<%# Eval("vid")%>' />
                                    <asp:HiddenField ID="Hf_SSIMID" runat="server" Value='<%# Eval("ssimid")%>' />--%>
                                    <%# Eval("pcode")%>
                                </td>
                                <td align="left" width="15%">
                                    <%# Eval("pname")%>
                                </td>
                                <td align="left" width="5%">
                                    <%# Eval("mrp","{0:f}")%>
                                </td>
                                <td align="left" width="5%">
                                    <%# Eval("DP","{0:f}")%>
                                </td>
                                <td align="left" width="5%">
                                    <%# Eval("DP", "{0:f}")%>
                                </td>
                               <%-- <td align="left" width="5%">
                                    <%# Eval("Handlingcostst", "{0:f}")%>
                                </td>--%>
                               <%-- <td align="left" width="5%">
                                    <%# Eval("Commission", "{0:f}")%>
                                </td>--%>
                               <%-- <td align="left" width="8%">
                                    <%# Eval("DmarginPrice", "{0:f}")%>
                                </td>--%>
                            </tr>
                        </ItemTemplate>
                        <FooterTemplate>
                            </tbody> </table>
                        </FooterTemplate>
                    </asp:Repeater>
                </td>
            </tr>
            <tr>
                <td height="25px">
                    &nbsp;
                </td>
                <td>
                    &nbsp;
                </td>
            </tr>
            <tr>
                <td>
                    &nbsp;
                </td>
                <td>
                    &nbsp;
                </td>
            </tr>
            <tr>
                <td>
                </td>
                <td>
                </td>
            </tr>
        </table>
        <%-- </ContentTemplate>
            
        </asp:UpdatePanel>--%>
    </div>
</asp:Content>
