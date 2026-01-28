<%@ Page Title="" Language="C#" MasterPageFile="~/DSP/FRANCHdynamic.master"
    AutoEventWireup="true" CodeFile="DatewiseSellBF.aspx.cs" Inherits="DatewiseSellBF" %>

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
						{ "sType": 'string-case', "aTargets": [10] }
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
        .ajax__calendar_container
        {
            z-index: 1000;
        }
    </style>
    <div class="content_pane_cont" id="contentPane">
        <div class="content_pane_mid">
            <div class="content_pane_top_head">
            </div>
            <div class="content_pane_top_status">
                Date Wise Sale
            </div>
            <div class="content_pane_top_sep">
            </div>
        </div>
        <div align="center" style="width: 100%">
            <table border="0" cellpadding="0" cellspacing="0" width="100%">
                <tr>
                    <td align="center">
                        <table border="0" cellpadding="0" cellspacing="0" width="100%" style="text-align: center;">
                            <tr>
                                <td align="center">
                                    <table id="tblStateGrid" runat="server" width="100%">
                                        <tr>
                                            <td align="center" style="padding: 30px 0 0 0;">
                                                <table width="95%" class="table_pdp" style="height:70px;">
                                                    <tr>
                                                        <td align="center" class="table_pdp" height="30px" style="width: 10%; font-weight: bold;">
                                                            Filter:
                                                        </td>
                                                         <td align="center" style="width: 20%;">
                                                             <asp:DropDownList ID="ddlstore" runat="server" Width="142px"></asp:DropDownList>
                                                        </td>
                                                        <td align="right" style="width: 5%;">
                                                            From:&nbsp;
                                                        </td>
                                                        <td align="left" style="width: 20%;">
                                                            <asp:TextBox ID="txtfromdate" runat="server" Width="150px"></asp:TextBox>&nbsp;<asp:ImageButton
                                                                ID="ImageButton3" runat="server" ImageUrl="~/Images/calendar.gif" OnClientClick="return false"
                                                                return="false" />
                                                            <cc1:CalendarExtender ID="CalendarExtender2" runat="server" Format="dd/MM/yyyy" PopupButtonID="ImageButton3"
                                                                TargetControlID="txtfromdate">
                                                            </cc1:CalendarExtender>
                                                        </td>
                                                        <td align="right" style="width: 5%;">
                                                            To:&nbsp;
                                                        </td>
                                                        <td align="left" style="width: 20%;">
                                                            <asp:TextBox ID="txttodate" runat="server" Width="150px"></asp:TextBox>
                                                            <asp:ImageButton ID="imagebutton7" runat="server" ImageUrl="~/images/Calendar.gif"
                                                                OnClientClick="return false" return="false" />
                                                            <cc1:CalendarExtender ID="CalendarExtender1" runat="server" Format="dd/MM/yyyy" PopupButtonID="imagebutton7"
                                                                TargetControlID="txttodate">
                                                            </cc1:CalendarExtender>
                                                        </td>
                                                        <td align="center" style="width: 20%;">
                                                            <asp:ImageButton ID="ImageButton1" runat="server" ImageUrl="~/images/but_submit.gif"
                                                                OnClick="ImageButton1_Click" />&nbsp;
                                                            <asp:ImageButton ID="ImageButton2" runat="server" ImageUrl="~/images/but_reset.gif"
                                                                OnClick="ImageButton2_Click" />
                                                        </td>
                                                        <td>
                                                            <asp:ImageButton ID="imageexcel" Style="margin-left: 50px;" runat="server" ImageUrl="~/images/Excel-32-d.gif"
                                                                ToolTip="Export To Excel" OnClick="imageexcel_Click" />
                                                        </td>
                                                    </tr>
                                                </table>
                                                <br />
                                            </td>
                                        </tr>
                                        <tr>
                                            <td>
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
                                                                        DID/CID
                                                                    </th>
                                                                    <th>
                                                                        Invoice No.
                                                                    </th>
                                                                    <th>
                                                                        Invoice Date
                                                                    </th>
                                                                    <th>
                                                                       Customer Name
                                                                    </th>
                                                                    <th>
                                                                        Mobile
                                                                    </th>
                                                                   <th>
                                                                        Discount
                                                                    </th>
                                                                    <th>
                                                                        Tax
                                                                    </th>
                                                                    <th>
                                                                        Bill Amount
                                                                    </th>
                                                                      <th>
                                                                        Delivery Comm.
                                                                    </th>
                                                                    <th>
                                                                        Points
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
                                                                <a id="anchorDIDCID" runat="server" href="#">
                                                                    <asp:Label ID="lblcidDid" runat="server" ForeColor="#5B5BA3" Text="N/A"></asp:Label>
                                                                    <asp:HiddenField ID="hf_regno" runat="server" Value='<%# Eval("regno")%>' />
                                                                    <asp:HiddenField ID="Hiddencustid" runat="server" Value='<%#Eval("custloginid")%>' />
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
                                                                <%# Eval("custname")%>
                                                            </td>
                                                            <td>
                                                                <%# Eval("custMobile")%>
                                                            </td>
                                                            <td>
                                                                <%# Eval("TotalDiscount","{0:f}") %>
                                                            </td>
                                                            <td>
                                                                <%# Eval("taxvalue", "{0:f}")%>
                                                            </td>
                                                            <td>
                                                                <asp:HyperLink ID="hylkoffer" runat="server" ToolTip="Print Receipt" NavigateUrl='<%# Eval("mpoid", 
                                                              "printPOSprinter.aspx?id={0}") %>' Target="_blank"><%# Eval("offerprice", "{0:f}")%></asp:HyperLink>
                                                                <%--  <%# Eval("offerprice","{0:f}") %>--%>
                                                            </td>
                                                            <td>
                                                                <asp:Label ID="Label6" runat="server" ForeColor="#5B5BA3" Text='<%#Eval("FranchiseeCommission","{0:f}")%>'></asp:Label>
                                                            </td>
                                                            <td>
                                                                <%# Eval("points","{0:f}") %>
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
                                                       
                                                        <asp:TemplateField HeaderText="Discount">
                                                            <ItemTemplate>
                                                                <asp:Label ID="lblDiscount" runat="server" Text='<%# Bind("TotalDiscount","{0:f}") %>'></asp:Label>
                                                            </ItemTemplate>
                                                            <FooterStyle HorizontalAlign="Right" VerticalAlign="Middle" CssClass=""></FooterStyle>
                                                            <HeaderStyle HorizontalAlign="Right"></HeaderStyle>
                                                            <ItemStyle HorizontalAlign="Right"></ItemStyle>
                                                        </asp:TemplateField>
                                                        <asp:TemplateField HeaderText="Tax">
                                                            <ItemTemplate>
                                                                <asp:Label ID="lbltax" runat="server" Text='<%# Bind("taxvalue") %>'></asp:Label>
                                                            </ItemTemplate>
                                                            <FooterStyle HorizontalAlign="Right" VerticalAlign="Middle" CssClass=""></FooterStyle>
                                                            <HeaderStyle HorizontalAlign="Right"></HeaderStyle>
                                                            <ItemStyle HorizontalAlign="Right"></ItemStyle>
                                                        </asp:TemplateField>
                                                        <asp:TemplateField HeaderText="Bill Amount">
                                                            <ItemTemplate>
                                                                <asp:Label ID="lblQty" runat="server" Text='<%# Bind("offerprice","{0:f}") %>'></asp:Label>
                                                                <asp:Label ID="hidnsubid" runat="server" Visible="false" Text='<%# Bind("subid") %>'></asp:Label>
                                                                <asp:Label ID="hf_regno" runat="server" Visible="false" Text='<%# Bind("regno") %>'></asp:Label>
                                                                <asp:Label ID="Hiddencustid" runat="server" Visible="false" Text='<%# Bind("custid") %>'></asp:Label>
                                                            </ItemTemplate>
                                                            <FooterStyle HorizontalAlign="Right" VerticalAlign="Middle" CssClass=""></FooterStyle>
                                                            <HeaderStyle HorizontalAlign="Right"></HeaderStyle>
                                                            <ItemStyle HorizontalAlign="Right"></ItemStyle>
                                                        </asp:TemplateField>
                                                             <asp:TemplateField HeaderText="Delivery Comm.">
                                                            <ItemTemplate>
                                                                 <td>
                                                                <asp:Label ID="Label6" runat="server" ForeColor="#5B5BA3" Text='<%#Eval("FranchiseeCommission","{0:f}")%>'></asp:Label>
                                                            </td>
                                                            </ItemTemplate>
                                                            <FooterStyle HorizontalAlign="Right" VerticalAlign="Middle" CssClass=""></FooterStyle>
                                                            <HeaderStyle HorizontalAlign="Right"></HeaderStyle>
                                                            <ItemStyle HorizontalAlign="Right"></ItemStyle>
                                                        </asp:TemplateField>
                                                        <asp:TemplateField HeaderText="Points">
                                                            <ItemTemplate>
                                                                <asp:Label ID="lblpoints" runat="server" Text='<%# Bind("points","{0:f}") %>'></asp:Label>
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
                                    </table>
                                    <br />
                                    <br />
                                </td>
                            </tr>
                        </table>
                    </td>
                </tr>
            </table>
        </div>
    </div>
</asp:Content>
