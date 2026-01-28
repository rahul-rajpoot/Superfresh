<%@ Page Title="" Language="C#" MasterPageFile="~/DSP/FRANCHdynamic.master" AutoEventWireup="true"
    CodeFile="ProductwiseSellBF.aspx.cs" Inherits="HO_ProductwiseSellBF" %>

<%@ Register Assembly="AjaxControlToolkit" Namespace="AjaxControlToolkit" TagPrefix="cc1" %>
<asp:Content ID="Content1" ContentPlaceHolderID="ContentPlaceHolder1" runat="Server">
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
        
        .completionList
        {
            border: solid 1px Gray;
            margin: 0px;
            padding: 3px;
            min-height: 120px;
            min-width: 200px;
            overflow: auto;
            background-color: #FFFFFF;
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

        //_________________________________
        function SetContextKeymul() {
            var varSession = $("#<%=hf_session.ClientID %>").val();
            var varcatid = $("#<%=ddlcat.ClientID %>").val();
            var varsubid = $("#<%=ddlcommodity.ClientID %>").val();
            var contextkeydata = varcatid + "/" + varsubid;
            //            $find('AutoCompleteExtender1').set_contextKey(contextkeydata);

            $find('<%=AutoCompleteExtender1.ClientID%>').set_contextKey($("#<%=hf_session.ClientID %>").val() + '/' + $("#<%=ddlcat.ClientID %>").val() + '/' + $("#<%=ddlcommodity.ClientID %>").val());



        }

        //___________________
        function GetclientValue(sender, e) {
           
        }
        //_________________________________
        function textClick() {
            $("#<%=txtproductname.ClientID %>").val('');

            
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
                    Product Wise Sell Report :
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
                                        <table id="FIELDSET1" runat="server" class="table_pdp" style="width: 99%;">
                                            <tr style="height: 35px;">
                                                <td align="center" style="width: 10%;" class="table_pdp">
                                                    <b>Filter:</b>
                                                </td>
                                                <td align="center" style="width: 13%;">
                                                    <asp:DropDownList ID="ddlcat" runat="server" Width="85%">
                                                    </asp:DropDownList>
                                                </td>
                                                <td align="center" style="width: 13%;">
                                                    <asp:DropDownList ID="ddlcommodity" runat="server" Width="85%">
                                                    </asp:DropDownList>
                                                </td>
                                                <td align="center" style="width: 13%;">
                                                    <asp:TextBox ID="txtproductname" runat="server" Width="85%" onkeyup="SetContextKeymul()"
                                                        Font-Size="10px" placeholder="Enter product name" onclick="textClick()"></asp:TextBox>
                                                    <cc1:AutoCompleteExtender ServiceMethod="CategoryWiseproductList" MinimumPrefixLength="2"
                                                        CompletionInterval="100" EnableCaching="false" CompletionSetCount="10" TargetControlID="txtproductname"
                                                        UseContextKey="true" ID="AutoCompleteExtender1" runat="server" FirstRowSelected="false"
                                                        OnClientItemSelected="GetclientValue" CompletionListCssClass="completionList"
                                                        CompletionListItemCssClass="listItem" CompletionListHighlightedItemCssClass="itemHighlighted">
                                                    </cc1:AutoCompleteExtender>
                                                </td>
                                                <td align="center" style="width:16%;">
                                                    <asp:ImageButton ID="btnSearch" runat="server" ImageUrl="~/images/but_submit.gif"
                                                        ToolTip="Search" Font-Bold="true" CssClass="submit-btn" OnClick="btnSearch_Click"
                                                        Height="17px" />
                                                    &nbsp;
                                                    <asp:ImageButton ID="Button1" runat="server" CssClass="submit-btn" ImageUrl="~/images/but_reset.gif"
                                                        OnClick="Button1_Click" Text="Reset" ToolTip="Reset" />
                                                        <asp:HiddenField ID="hf_session" runat="server" Value="0" />
                                                </td>
                                                <td align="center" style="width: 1%;">
                                                    
                                                </td>
                                                <td align="right" style="width: 5%;">
                                                    <asp:ImageButton ID="ImageButton4" runat="server" ImageUrl="~/Images/Excel-32-d.gif"
                                                        OnClick="ImageButton4_Click" />
                                                </td>
                                            </tr>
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
                                                <table id="tblDataTables" cellpadding="0" cellspacing="0" class="display format"
                                                    style="width: 100%;">
                                                    <thead>
                                                        <tr>
                                                            <th>
                                                                #
                                                            </th>
                                                            <th>
                                                                Commodity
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
                                                        <%# Eval("commodityname")%>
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
                                                        <a id="anchorDIDCID" runat="server" href="#">
                                                            <asp:Label ID="lblcidDid" runat="server" ForeColor="#5B5BA3" Text="N/A"></asp:Label>
                                                            <asp:HiddenField ID="hf_regno" runat="server" Value='<%# Eval("regno")%>' />
                                                            <asp:HiddenField ID="Hiddencustid" runat="server" Value='<%#Eval("custid")%>' />
                                                            <asp:HiddenField ID="hidnsubid" runat="server" Value='<%#Eval("subid")%>' />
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
                                                        <%# Eval("custMobile")%>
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
                                        <asp:GridView ID="GridView2" runat="server" AutoGenerateColumns="False" EnableModelValidation="True"
                                            Font-Names="Verdana" Font-Size="Small" FooterStyle-BorderColor="black" FooterStyle-BorderStyle="Solid"
                                            FooterStyle-BorderWidth="2px" FooterStyle-CssClass="" GridLines="Vertical" ShowFooter="True"
                                            Width="85%" OnRowDataBound="GridView2_RowDataBound">
                                            <PagerSettings Position="TopAndBottom" />
                                            <RowStyle CssClass="repOdd" Font-Names="Verdana" Font-Size="9px" />
                                            <Columns>
                                                <asp:TemplateField HeaderText="Sl.No.">
                                                    <ItemTemplate>
                                                        <asp:Label ID="lbsr" runat="server" Text='<%#Container.DataItemIndex+1%>' />
                                                    </ItemTemplate>
                                                    <FooterStyle HorizontalAlign="Right" VerticalAlign="Middle" CssClass=""></FooterStyle>
                                                </asp:TemplateField>
                                                <asp:TemplateField HeaderText="Commodity">
                                                    <ItemTemplate>
                                                        <asp:Label ID="lblategoryName" runat="server" Text='<%# Bind("commodityname") %>'></asp:Label>
                                                    </ItemTemplate>
                                                    <FooterStyle HorizontalAlign="Right" VerticalAlign="Middle" CssClass=""></FooterStyle>
                                                    <HeaderStyle HorizontalAlign="Right"></HeaderStyle>
                                                    <ItemStyle HorizontalAlign="Right"></ItemStyle>
                                                </asp:TemplateField>
                                                <asp:TemplateField HeaderText="Category">
                                                    <ItemTemplate>
                                                        <asp:Label ID="lblscatname" runat="server" Text='<%# Bind("CategoryName") %>'></asp:Label>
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
                                                        <asp:Label ID="hidnsubid" runat="server" Visible="false" Text='<%# Bind("subid") %>'></asp:Label>
                                                        <asp:Label ID="hf_regno" runat="server" Visible="false" Text='<%# Bind("regno") %>'></asp:Label>
                                                        <asp:Label ID="Hiddencustid" runat="server" Visible="false" Text='<%# Bind("custid") %>'></asp:Label>
                                                    </ItemTemplate>
                                                    <FooterStyle HorizontalAlign="Right" VerticalAlign="Middle" CssClass=""></FooterStyle>
                                                    <HeaderStyle HorizontalAlign="Right"></HeaderStyle>
                                                    <ItemStyle HorizontalAlign="Right"></ItemStyle>
                                                </asp:TemplateField>
                                                <asp:TemplateField HeaderText="DID/CID Details">
                                                    <ItemTemplate>
                                                        (<asp:Label ID="lblcidDidffff" runat="server"></asp:Label>),
                                                        <asp:Label ID="lblsname" runat="server" Text='<%# Bind("Sname") %>'></asp:Label>,
                                                        Mobile: &nbsp;<asp:Label ID="lblcmobil" runat="server" Text='<%# Bind("custMobile") %>'></asp:Label>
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
