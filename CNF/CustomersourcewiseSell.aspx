<%@ Page Title="" Language="C#" MasterPageFile="~/CNF/CNFdynamic.master" AutoEventWireup="true"
    CodeFile="CustomersourcewiseSell.aspx.cs" Inherits="HO_Customersourcewisesell" %>

<%@ Register Assembly="AjaxControlToolkit" Namespace="AjaxControlToolkit" TagPrefix="cc1" %>
<asp:Content ID="Content1" ContentPlaceHolderID="ContentPlaceHolder1" runat="Server">
    <script src="js/table2excel.js"></script>
    <script>
              function Exportexcel() {
            var temtablem = $('#tblDataTables').clone();
            $(temtablem).find('tr').each(function (i) {
                $(this).find('th:eq(8)').remove();
                $(this).find('td:eq(8)').remove();
                return;
            });
            $(temtablem).table2excel({
                filename: "DatewisesellReportCNF.xls"
            });
        }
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
          .ajax__calendar_container
        {
            z-index: 1000;
        }
    </style>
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
        .style1
        {
            color: #FF3300;
        }
        .ajax__calendar_container
        {
            z-index:1000;
        }
    </style>
    <div class="content_pane_top">
        <div class="content_pane_top_right">
            <div class="content_pane_mid">
                <div class="content_pane_top_head">
                </div>
                <div class="content_pane_top_status">
                    Customer Wise Sales Report&nbsp;
                </div>
                <div class="content_pane_top_sep">
                </div>
            </div>
        </div>
    </div>
    <div class="content_pane_cont" id="contentPane">
        <div align="center" style="width: 100%" class="">
            <br />
            <br />
            <table class="" style="width: 100%;" align="center">
                <tr>
                                                <td align="center" style="width: 100%;" valign="top" colspan="3">
                                                    <table width="100%" class="table_pdp" style="padding-bottom: 2px; padding-top: 2px">
                                                        <tr>
                                                            <td align="center" class="table_pdp" rowspan="2" style="width: 5%;">
                                                                Filter:
                                                            </td>
                                                            <td height="30px" align="left" style=" width: 15%;">
                                                                <asp:DropDownList ID="ddlsource" Font-Size="11px" runat="server" AutoPostBack="true" Width="100%"
                                                                    OnSelectedIndexChanged="ddlsource_SelectedIndexChanged">
                                                                </asp:DropDownList>
                                                            </td>
                                                             
                                                            <td height="30px" align="left" style=" width: 5%;">
                                                              
                                                            </td>
                                                          
                                                            
                                                            <td align="left" style="width: 10%;">
                                                                <asp:DropDownList ID="ddlpdpsell" Font-Size="11px" runat="server" AutoPostBack="true" Width="100%"
                                                                    OnSelectedIndexChanged="ddlpdpsell_SelectedIndexChanged">
                                                                </asp:DropDownList>
                                                            </td>
                                                             
                                                            <td align="left" style="width: 5%;">
                                                               
                                                            </td>
                                                              <td align="left" style="width: 10%;">
                                                                <asp:DropDownList ID="ddlStockPoint" Visible="false" Font-Size="11px" runat="server" Width="100%">
                                                                </asp:DropDownList>
                                                            </td>
                                                             
                                                            <td align="center"   style="width: 5%;">
                                                                <asp:ImageButton ID="btnSearch" runat="server" ImageUrl="~/images/but_submit.gif"
                                                                    OnClick="btnSearch_Click" Width="55px" />
                                                            </td>
                                                           
                                                            <td align="center" rowspan="2" style="width: 5%;">
                                                                      <button id="imageexcel" runat="server" type="button" value="Create" class="btn btn-sm btn-danger" onclick="Exportexcel();" style="padding: 2px 2px!important;width: 93px;font-size: 11px;color: #fff;background: #009504;"><i class="fa fa-file-excel" aria-hidden="true"></i>Export to Excel</button>
                                                     
                                                        </tr>
                                                         <tr>
                                                            
                                                            <td height="30px" align="left" style="padding-left: 1px; ">
                                                                <asp:TextBox ID="txtcustomer" runat="server" Font-Size="11px" Width="100%" onchange="SetContextKey()"
                                                                    onkeyup="SetContextKeymul()" Style="text-transform: uppercase;" placeholder="Type Customer ID"></asp:TextBox>
                                                                <cc1:AutoCompleteExtender ID="AutoCompleteExtender1" runat="server" TargetControlID="txtcustomer"
                                                                    MinimumPrefixLength="1" EnableCaching="true" CompletionSetCount="10" CompletionInterval="1000"
                                                                    UseContextKey="true" ServiceMethod="grahakMember" CompletionListCssClass="completionList"
                                                                    CompletionListHighlightedItemCssClass="itemHighlighted" CompletionListItemCssClass="listItem">
                                                                </cc1:AutoCompleteExtender>  
                                                            </td>
                                                            <td align="right" style="width: 5%;">
                                                                From:&nbsp;
                                                            </td>
                                                            <td height="30px" align="left" style=" width: 10%;">
                                                                  <asp:TextBox ID="txtfromdate" runat="server" Width="80%"></asp:TextBox>&nbsp;<asp:ImageButton
                                                                    ID="ImageButton3" runat="server" ImageUrl="~/Images/calendar.gif" OnClientClick="return false"
                                                                    return="false" />
                                                                <cc1:CalendarExtender ID="CalendarExtender2" runat="server" Format="dd/MM/yyyy" PopupButtonID="ImageButton3"
                                                                    TargetControlID="txtfromdate">
                                                                </cc1:CalendarExtender> 
                                                            </td>
                                                              <td align="right" style="width: 5%;">
                                                                To:&nbsp;
                                                            </td>
                                                            <td height="30px" align="left" style=" width: 10%;">
                                                                  <asp:TextBox ID="txttodate" runat="server" Width="80%"></asp:TextBox>&nbsp;<asp:ImageButton
                                                                    ID="ImageButton5" runat="server" ImageUrl="~/Images/calendar.gif" OnClientClick="return false"
                                                                    return="false" />
                                                                <cc1:CalendarExtender ID="CalendarExtender1" runat="server" Format="dd/MM/yyyy" PopupButtonID="ImageButton5"
                                                                    TargetControlID="txttodate">
                                                                </cc1:CalendarExtender> 
                                                            </td>
                                                             
                                                              <td align="center"   style="width: 5%;">
                                                                <asp:ImageButton ID="Button1" runat="server" Width="55px" ImageUrl="~/images/but_reset.gif"
                                                                    OnClick="Button1_Click" />
                                                            </td>
                                                            
                                                        </tr>
                                                    </table>
                                                </td>
                                            </tr>
                <tr>
                    <td align="center">
                        <asp:Label ID="lblMsg" runat="server" ForeColor="Red" CssClass="errorMsg" EnableViewState="False"></asp:Label>
                    </td>
                </tr>
                <tr>
                    <td align="center" style="width: 100%;" valign="middle">
                        <asp:UpdateProgress ID="UpdateProgress2" runat="server" AssociatedUpdatePanelID="UpdatePanel1">
                            <ProgressTemplate>
                                <img src="../image/progress new.gif" />
                            </ProgressTemplate>
                        </asp:UpdateProgress>
                    </td>
                </tr>
                <tr>
                    <td align="center">
                        <asp:UpdatePanel ID="UpdatePanel1" runat="server">
                            <ContentTemplate>
                                <tr>
                                    <td align="center" style="height: 15px;">
                                        &nbsp;&nbsp;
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
                                                                Source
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
                                                                PDP/Mall
                                                            </th>
                                                            <%--  <th>
                                                        Email Id
                                                    </th>--%>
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
                                                        <%# Eval("CompanyName")%>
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
                                                        <a id="anchorPDPMALL" runat="server" href="#">
                                                            <asp:Label ID="lblpdpdetails1" runat="server" Visible="false" Text='<%#Eval("Address")%>'></asp:Label>
                                                            <asp:Label ID="lblpdpdetails2" runat="server" Visible="false" Text='<%#Eval("Address1")%>'></asp:Label>
                                                            <asp:Label ID="lblpdp" runat="server" ForeColor="#5B5BA3" Text='<%#Eval("pdpmall")%>'>lblpdp</asp:Label>
                                                        </a>
                                                    </td>
                                                    <%--   <td>
                                                <%# Eval("custemail")%>
                                            </td>--%>
                                                    <td>
                                                        <%# Eval("custMobile")%>
                                                    </td>
                                                    <td>
                                                        <%# Eval("TotalDiscount","{0:f}") %>
                                                    </td>
                                                    <td>
                                                        <%# Eval("taxvalue")%>
                                                    </td>
                                                    <td>
                                                        <asp:HyperLink ID="hylkoffer" runat="server" ToolTip="Print Receipt" NavigateUrl='<%# Eval("mpoid", 
                                                              "~/HO/printPOSprinter.aspx?id={0}") %>' Target="_blank"><%# Eval("offerprice","{0:f}") %></asp:HyperLink>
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
                                <tr>
                                    <td align="center" style="width: 100%; padding-top: 15px; padding-bottom: 5px; height: 109px;"
                                        valign="top">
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
                                                <asp:TemplateField HeaderText="Source">
                                                    <ItemTemplate>
                                                        <asp:Label ID="lblategoryName" runat="server" Text='<%# Bind("CompanyName") %>'></asp:Label>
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
                                                <%--  <asp:TemplateField HeaderText="Mobile">
                                                    <ItemTemplate>
                                                        <asp:Label ID="lblcustMobile" runat="server" Text='<%# Bind("custMobile") %>'></asp:Label>
                                                    </ItemTemplate>
                                                    <FooterStyle HorizontalAlign="Right" VerticalAlign="Middle" CssClass=""></FooterStyle>
                                                    <HeaderStyle HorizontalAlign="Right"></HeaderStyle>
                                                    <ItemStyle HorizontalAlign="Right"></ItemStyle>
                                                </asp:TemplateField>--%>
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
