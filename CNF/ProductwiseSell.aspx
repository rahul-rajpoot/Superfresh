<%@ Page Title="" Language="C#" MasterPageFile="~/CNF/CNFdynamic.master" AutoEventWireup="true" CodeFile="ProductWiseSell.aspx.cs" Inherits="HO_ProductWiseSell" %>

<%@ Register Assembly="AjaxControlToolkit" Namespace="AjaxControlToolkit" TagPrefix="cc1" %>
<asp:Content ID="Content1" ContentPlaceHolderID="ContentPlaceHolder1" runat="Server">
     <script src="js/table2excel.js"></script>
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
    <script type="text/javascript">
        function SetContextKeymul() {
            $find('<%=AutoCompleteExtender1.ClientID%>').set_contextKey($get("<%=ddlpdpsell.ClientID %>").value);
        }
        
    </script>
    <style type="text/css">
        a[bubbletooltip]:link, a[bubbletooltip]:visited
        {
            text-decoration: none;
            position: relative;
            color: red;
        }
        
        a[bubbletooltip]:before
        {
        }
        
        a[bubbletooltip]:after
        {
            position: absolute;
            content: attr(bubbletooltip);
            color: #FFF;
            text-align: left; /*top: -35px;
             
            left: -26px;*/
            white-space: pre;
            background: #5B5BA3;
            padding: 5px 10px;
            -moz-border-radius: 6px;
            -webkit-border-radius: 6px;
            -khtml-border-radius: 6px;
            border-radius: 6px;
            visibility: hidden;
            min-width: 200px;
        }
        
        a[bubbletooltip]:hover:before, a[bubbletooltip]:hover:after
        {
            visibility: visible;
            -moz-transition: visibility 0s linear .3s;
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
						{ "sType": 'string-case', "aTargets": [9] }
					],
                "aoColumns": [
                                null,
                                null,
                                null,
                                 null,
                                null,
                                null,
                                 null,
                                null,
                                null,



                                { "bSortable": false }
                                ]
            });
        });

      
                function Exportexcel() {
            var temtablem = $('#tblDataTables').clone();
            $(temtablem).find('tr').each(function (i) {
                $(this).find('th:eq(8)').remove();
                $(this).find('td:eq(8)').remove();
                return;
            });
            $(temtablem).table2excel({
                filename: "ProductwisesellReport.xls"
            });
        }

    </script>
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
        .style1
        {
            color: #FF0066;
        }
        .submit-btn
        {
        }
    </style>
    <div class="content_pane_top">
        <div class="content_pane_top_right">
            <div class="content_pane_mid">
                <div class="content_pane_top_head">
                </div>
                <div class="content_pane_top_status">
                    Product Wise Sale Report  
                </div>
                <div class="content_pane_top_sep">
                </div>
            </div>
        </div>
    </div>
    <div class="content_pane_cont" id="contentPane">
        <br />
        <br />
        <div align="center" style="width: 100%" class="">
            <table style="width: 100%;" align="center">
                <tr style="height: 30px;">
                    <td align="center">
                        <asp:Label ID="lblMsg" runat="server" ForeColor="Red" CssClass="errorMsg" EnableViewState="False"></asp:Label>
                        <asp:UpdateProgress ID="UpdateProgress2" runat="server" AssociatedUpdatePanelID="UpdatePanel1">
                            <ProgressTemplate>
                                <img src="../image/progress new.gif" />
                            </ProgressTemplate>
                        </asp:UpdateProgress>
                    </td>
                </tr>
                <tr>
                    <td>
                        <asp:UpdatePanel ID="UpdatePanel1" runat="server">
                            <ContentTemplate>
                                <tr>
                                    <td align="center" style="width: 100%;" valign="middle">
                                        <table id="printT" runat="server" align="center" bgcolor="white" width="70%" class="" cellpadding="0" cellspacing="0" style="width: 100%; padding-top: 05px">
                                            <tr>
                                                <td align="center" style="width: 70%; height: 145px;" valign="top" colspan="3">
                                                    <table width="95%" class="table_pdp" style="padding-bottom: 2px; padding-top: 2px; height:70px;">
                                                        <tr>
                                                            <td height="30px" align="center" style="width: 5%; box-shadow: inset 0px 0px 8px #90B6D8; border: 1px solid #0099CC;">
                                                                Filter:
                                                            </td>
                                                            <td height="15px" valign="middle" align="right" style="padding-left: 15px; padding-top: 5px; width: 10%;">
                                                                <asp:DropDownList ID="ddlpdpsell" runat="server" Width="150px">
                                                                </asp:DropDownList>
                                                            </td>
                                                            <td height="16px" valign="middle" align="right" style="padding-left: 15px; padding-top: 5px; width: 24%;">
                                                                <asp:TextBox ID="txtproductname1" runat="server" Font-Size="10px" Width="210px" onchange="SetContextKey()" onkeyup="SetContextKeymul()" Style="text-transform: uppercase;" placeholder="Type Product Name"></asp:TextBox>
                                                                <cc1:AutoCompleteExtender ID="AutoCompleteExtender1" runat="server" TargetControlID="txtproductname1" MinimumPrefixLength="1" EnableCaching="true" CompletionSetCount="10" CompletionInterval="1000" UseContextKey="true" ServiceMethod="getproductList" CompletionListCssClass="completionList" CompletionListHighlightedItemCssClass="itemHighlighted" CompletionListItemCssClass="listItem">
                                                                </cc1:AutoCompleteExtender>
                                                            </td>
                                                            <td style="width: 18%;" align="right">
                                                                <asp:TextBox ID="txtfromdate" runat="server" Font-Size="10px" Width="115px"></asp:TextBox>
                                                                <asp:ImageButton ID="ImageButton1" runat="server" ImageUrl="~/images/Calendar.gif" OnClientClick="return false" return="false" />
                                                                <cc1:CalendarExtender ID="CalendarExtender21" runat="server" Format="dd/MM/yyyy" PopupButtonID="ImageButton1" PopupPosition="BottomLeft" TargetControlID="txtfromdate">
                                                                </cc1:CalendarExtender>
                                                            </td>
                                                            <td style="width: 18%;" align="center">
                                                                <asp:TextBox ID="txttodate" runat="server" Font-Size="10px" Width="115px"></asp:TextBox>
                                                                <asp:ImageButton ID="ImageButton4" runat="server" ImageUrl="~/images/Calendar.gif" OnClientClick="return false" return="false" />
                                                                <cc1:CalendarExtender ID="CalendarExtender22" runat="server" Format="dd/MM/yyyy" PopupButtonID="ImageButton4" TargetControlID="txttodate" PopupPosition="BottomLeft">
                                                                </cc1:CalendarExtender>
                                                            </td>
                                                            <td align="left" style="width: 27%; padding-right: 20px; padding-top: 4px;" valign="middle">
                                                                <asp:ImageButton ID="btnSearch" runat="server" ImageUrl="~/images/but_submit.gif" ToolTip="Search" Font-Bold="true" CssClass="submit-btn" OnClick="btnSearch_Click" Height="17px" />
                                                                <asp:ImageButton ID="Button1" runat="server" ImageUrl="~/images/but_reset.gif" ToolTip="Reset" CssClass="submit-btn" Text="Reset" OnClick="Button1_Click" />
                                                            </td>
                                                            <td align="left" style="width: 4%; padding-right: 20px; padding-top: 4px;" valign="middle">

                                                                 <button id="imageexcel" runat="server" type="button" value="Create" class="btn btn-sm btn-danger" onclick="Exportexcel();" style="padding: 2px 2px!important; width: 93px; font-size: 11px; color: #fff; background: #009504;"><i class="fa fa-file-excel" aria-hidden="true"></i>Export to Excel</button>
                                                             
                                                            </td>
                                                        </tr>
                                                    </table>
                                                </td>
                                            </tr>
                                            <%--<tr style="height: 35px;">
                                                <td align="right" style="width: 18%;">
                                                    <b>Filter Criteria &nbsp;: &nbsp;</b>
                                                </td>
                                                <td align="center" style="width: 18%;">
                                                    <asp:DropDownList ID="ddlpdpsell" runat="server" Width="155px">
                                                    </asp:DropDownList>
                                                </td>
                                                <td align="center" style="width: 28%; padding-top:12px;">
                                                <asp:Label runat="server" Text="Product" Font-Bold="true"></asp:Label> 
                                                    <span class="style1">*</span>:
                                                    <asp:TextBox ID="txtproductname1" runat="server" Font-Size="10px" Width="210px" onchange="SetContextKey()"
                                                        onkeyup="SetContextKeymul()" Style="text-transform: uppercase;" placeholder="Type Product Name"></asp:TextBox>
                                                    <cc1:AutoCompleteExtender ID="AutoCompleteExtender1" runat="server" TargetControlID="txtproductname1"
                                                        MinimumPrefixLength="1" EnableCaching="true" CompletionSetCount="10" CompletionInterval="1000"
                                                        UseContextKey="true" ServiceMethod="getproductList" CompletionListCssClass="completionList"
                                                        CompletionListHighlightedItemCssClass="itemHighlighted" CompletionListItemCssClass="listItem">
                                                    </cc1:AutoCompleteExtender>
                                                    &nbsp; &nbsp;
                                                </td>
                                                <td align="right" style="width: 8%;">
                                                    <asp:ImageButton ID="btnSearch" runat="server" ImageUrl="~/images/but_submit.gif"
                                                        ToolTip="Search" Font-Bold="true" CssClass="submit-btn" OnClick="btnSearch_Click"
                                                        Height="17px" />
                                                    &nbsp;
                                                </td>
                                                <td align="left" style="width: 8%;">
                                                    <asp:ImageButton ID="Button1" runat="server" ImageUrl="~/images/but_reset.gif" ToolTip="Reset"
                                                        CssClass="submit-btn" Text="Reset" OnClick="Button1_Click" />
                                                </td>
                                                <td align="right" style="width: 18%; padding-right: 30px;">
                                                    <asp:ImageButton ID="ImageButton4" runat="server" ImageUrl="~/Images/Excel-32-d.gif"
                                                        OnClick="ImageButton4_Click" />
                                                </td>
                                            </tr>--%>
                                        </table>
                                    </td>
                                </tr>
                                <tr>
                                    <td>
                                        <br />
                                    </td>
                                </tr>
                                <tr>
                                    <td width="100%" align="center" style="height: 19px;">
                                        <asp:Repeater ID="Repeater1" runat="server" OnItemDataBound="Repeater1_ItemDataBound">
                                            <HeaderTemplate>
                                                <table id="tblDataTables" cellpadding="0" cellspacing="0" class="display format" style="width: 100%;">
                                                    <thead>
                                                        <tr>
                                                            <th>
                                                                #
                                                            </th>
                                                            <th>
                                                                Category
                                                            </th>
                                                            <th>
                                                                SKU No.
                                                            </th>
                                                            <th>
                                                                Product
                                                            </th>
                                                            <th>
                                                                Quantity
                                                            </th>
                                                            <th>
                                                                PDP/Mall
                                                            </th>
                                                            <th>
                                                                DID/CID
                                                            </th>
                                                            <th>
                                                                Invoice No.
                                                            </th>
                                                            <th>
                                                                Invoice Date
                                                            </th>
                                                            <th>
                                                                Mobile
                                                            </th>
                                                        </tr>
                                                    </thead>
                                            </HeaderTemplate>
                                            <ItemTemplate>
                                                <tr>
                                                    <td>
                                                        <%# Container.ItemIndex + 1 %>
                                                    </td>
                                                    <td>
                                                        <%# Eval("CategoryName")%>
                                                    </td>
                                                    <td>
                                                        <%# Eval("pcode")%>
                                                    </td>
                                                    <td>
                                                        <%# Eval("pname")%>
                                                    </td>
                                                    <td>
                                                        <%# Eval("Quantity")%>
                                                    </td>
                                                    <td>
                                                        <a id="anchorPDPMALL" runat="server" href="#">
                                                            <asp:Label ID="lblpdpdetails1" runat="server" Visible="false" Text='<%#Eval("Address")%>'></asp:Label>
                                                            <asp:Label ID="lblpdpdetails2" runat="server" Visible="false" Text='<%#Eval("Address1")%>'></asp:Label>
                                                            <asp:Label ID="lblpdp" runat="server" ForeColor="#5B5BA3" Text='<%#Eval("pdpmall")%>'>lblpdp</asp:Label>
                                                        </a>
                                                    </td>
                                                    <td>
                                                        <a id="anchorDIDCID" runat="server" href="#">
                                                            <asp:Label ID="lblcidDid" runat="server" ForeColor="#5B5BA3" Text="N/A"></asp:Label>
                                                            <asp:HiddenField ID="hf_regno" runat="server" Value='<%# Eval("regno")%>' />
                                                     <%--       <asp:HiddenField ID="Hiddencustid" runat="server" Value='<%#Eval("custid")%>' />
                                                            <asp:HiddenField ID="hidnsubid" runat="server" Value='<%#Eval("subid")%>' />--%>
                                                            <asp:HiddenField ID="hf_Sname" runat="server" Value='<%#Eval("Sname")%>' />
                                                            <asp:HiddenField ID="hf_Smail" runat="server" Value='<%#Eval("Smail")%>' />
                                                            <asp:HiddenField ID="hf_Saddress" runat="server" Value='<%#Eval("Saddress")%>' />
                                                        </a>
                                                    </td>
                                                    <td>
                                                        <a href='<%# Eval("Url") %>' rel="gb_page_center[1000,700]">
                                                            <asp:Label ID="lblorder" runat="server" ForeColor="#5B5BA3" Text='<%#Eval("Invoice")%>'></asp:Label>
                                                        </a>
                                                    </td>
                                                    <td>
                                                        <%# Eval("InvoiceDate")%>
                                                    </td>
                                                    <td>
                                                        <%# Eval("Mobile")%>
                                                    </td>
                                                </tr>
                                            </ItemTemplate>
                                            <FooterTemplate>
                                                </tbody> </table>
                                            </FooterTemplate>
                                        </asp:Repeater>
                                    </td>
                                </tr>
                                <tr style="display: none">
                                    <td align="center" style="width: 100%; text-align: center;" valign="middle">
                                        <asp:GridView ID="GridView2" runat="server" AutoGenerateColumns="False" EnableModelValidation="True" Font-Names="Verdana" Font-Size="Small" FooterStyle-BorderColor="black" FooterStyle-BorderStyle="Solid" FooterStyle-BorderWidth="2px" FooterStyle-CssClass="" GridLines="Vertical" ShowFooter="True" Width="85%" OnRowDataBound="GridView2_RowDataBound">
                                            <PagerSettings Position="TopAndBottom" />
                                            <RowStyle CssClass="repOdd" Font-Names="Verdana" Font-Size="9px" />
                                            <Columns>
                                                <asp:TemplateField HeaderText="Sl.No.">
                                                    <ItemTemplate>
                                                        <asp:Label ID="lbsr" runat="server" Text='<%#Container.DataItemIndex+1%>' />
                                                    </ItemTemplate>
                                                    <FooterStyle HorizontalAlign="Right" VerticalAlign="Middle" CssClass=""></FooterStyle>
                                                </asp:TemplateField>
                                                <asp:TemplateField HeaderText="Category">
                                                    <ItemTemplate>
                                                        <asp:Label ID="lblategoryName" runat="server" Text='<%# Bind("CategoryName") %>'></asp:Label>
                                                    </ItemTemplate>
                                                    <FooterStyle HorizontalAlign="Right" VerticalAlign="Middle" CssClass=""></FooterStyle>
                                                    <HeaderStyle HorizontalAlign="Right"></HeaderStyle>
                                                    <ItemStyle HorizontalAlign="Right"></ItemStyle>
                                                </asp:TemplateField>
                                                <asp:TemplateField HeaderText="SKU No.">
                                                    <ItemTemplate>
                                                        <asp:Label ID="lblpcode" runat="server" Text='<%# Bind("pcode") %>'></asp:Label>
                                                    </ItemTemplate>
                                                    <FooterStyle HorizontalAlign="Right" VerticalAlign="Middle" CssClass=""></FooterStyle>
                                                    <HeaderStyle HorizontalAlign="Right"></HeaderStyle>
                                                    <ItemStyle HorizontalAlign="Right"></ItemStyle>
                                                </asp:TemplateField>
                                                <asp:TemplateField HeaderText="Product">
                                                    <ItemTemplate>
                                                        <asp:Label ID="lblpname" runat="server" Text='<%# Bind("pname") %>'></asp:Label>
                                                    </ItemTemplate>
                                                    <FooterStyle HorizontalAlign="Right" VerticalAlign="Middle" CssClass=""></FooterStyle>
                                                    <HeaderStyle HorizontalAlign="Right"></HeaderStyle>
                                                    <ItemStyle HorizontalAlign="Right"></ItemStyle>
                                                </asp:TemplateField>
                                                <asp:TemplateField HeaderText="Quantity">
                                                    <ItemTemplate>
                                                        <asp:Label ID="lblQty" runat="server" Text='<%# Bind("Quantity") %>'></asp:Label>
                                                        <%--<asp:Label ID="hidnsubid" runat="server" Visible="false" Text='<%# Bind("subid") %>'></asp:Label>--%>
                                                        <asp:Label ID="hf_regno" runat="server" Visible="false" Text='<%# Bind("regno") %>'></asp:Label>
                                                        <%--<asp:Label ID="Hiddencustid" runat="server" Visible="false" Text='<%# Bind("custid") %>'></asp:Label>--%>
                                                    </ItemTemplate>
                                                    <FooterStyle HorizontalAlign="Right" VerticalAlign="Middle" CssClass=""></FooterStyle>
                                                    <HeaderStyle HorizontalAlign="Right"></HeaderStyle>
                                                    <ItemStyle HorizontalAlign="Right"></ItemStyle>
                                                </asp:TemplateField>
                                                <asp:TemplateField HeaderText="PDP/Mall Details">
                                                    <ItemTemplate>
                                                        <asp:Label ID="lblpdpmall" runat="server" Text='<%# Bind("pdpmall") %>'></asp:Label>
                                                        <asp:Label ID="lbladdresspdp" runat="server" Text='<%# Bind("Address") %>'></asp:Label>
                                                        <asp:Label ID="lblpdpadd1" runat="server" Text='<%# Bind("Address1") %>'></asp:Label>
                                                    </ItemTemplate>
                                                    <FooterStyle HorizontalAlign="Right" VerticalAlign="Middle" CssClass=""></FooterStyle>
                                                    <HeaderStyle HorizontalAlign="Right"></HeaderStyle>
                                                    <ItemStyle HorizontalAlign="Right"></ItemStyle>
                                                </asp:TemplateField>
                                                <asp:TemplateField HeaderText="DID/CID Details">
                                                    <ItemTemplate>
                                                        (<asp:Label ID="lblcidDidffff" runat="server"></asp:Label>),
                                                        <asp:Label ID="lblsname" runat="server" Text='<%# Bind("Sname") %>'></asp:Label>, Mobile: &nbsp;<asp:Label ID="lblcmobil" runat="server" Text='<%# Bind("Mobile") %>'></asp:Label>
                                                        Email:&nbsp;<asp:Label ID="lblSmail" runat="server" Text='<%# Bind("Smail") %>'></asp:Label>
                                                        <asp:Label ID="lblsaaddress" runat="server" Text='<%# Bind("Saddress") %>'></asp:Label>
                                                    </ItemTemplate>
                                                    <FooterStyle HorizontalAlign="Right" VerticalAlign="Middle" CssClass=""></FooterStyle>
                                                    <HeaderStyle HorizontalAlign="Right"></HeaderStyle>
                                                    <ItemStyle HorizontalAlign="Right"></ItemStyle>
                                                </asp:TemplateField>
                                                <asp:TemplateField HeaderText="Invoice No.">
                                                    <ItemTemplate>
                                                        <asp:Label ID="lblInvoice" runat="server" Text='<%# Bind("Invoice") %>'></asp:Label>
                                                    </ItemTemplate>
                                                    <FooterStyle HorizontalAlign="Right" VerticalAlign="Middle" CssClass=""></FooterStyle>
                                                    <HeaderStyle HorizontalAlign="Right"></HeaderStyle>
                                                    <ItemStyle HorizontalAlign="Right"></ItemStyle>
                                                </asp:TemplateField>
                                                <asp:TemplateField HeaderText="Invoice Date">
                                                    <ItemTemplate>
                                                        <asp:Label ID="lblInvoiceDate" runat="server" Text='<%# Bind("InvoiceDate","{0:dd/MM/yyyy}") %>'></asp:Label>
                                                    </ItemTemplate>
                                                    <FooterStyle HorizontalAlign="Right" VerticalAlign="Middle" CssClass=""></FooterStyle>
                                                    <HeaderStyle HorizontalAlign="Right"></HeaderStyle>
                                                    <ItemStyle HorizontalAlign="Right"></ItemStyle>
                                                </asp:TemplateField>
                                            </Columns>
                                            <FooterStyle CssClass="repFooter" />
                                            <HeaderStyle CssClass="repHeader" Wrap="False" />
                                            <PagerSettings Position="TopAndBottom" />
                                            <PagerStyle CssClass='listViewPaginationTdS1' ForeColor="DarkViolet" HorizontalAlign="Center" />
                                            <RowStyle CssClass="repOdd" />
                                            <AlternatingRowStyle CssClass="repEven" />
                                        </asp:GridView>
                                    </td>
                                </tr>
                            </ContentTemplate>
                        </asp:UpdatePanel>
                    </td>
                </tr>
                <tr>
                    <td align="left" style="display: none;">
                        <input id="Button2" class="submit-btn" type="button" value="Back" onclick="javascript:return history.back(-1);" />
                    </td>
                </tr>
                <tr>
                    <td style="width: 920px;">
                        <asp:HiddenField ID="HiddenField1" runat="server" />
                    </td>
                </tr>
            </table>
        </div>
    </div>
</asp:Content>
