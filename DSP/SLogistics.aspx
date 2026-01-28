<%@ Page Title="" Language="C#" MasterPageFile="~/DSP/FRANCHdynamic.master" AutoEventWireup="true" CodeFile="SLogistics.aspx.cs" Inherits="HO_SLogistics" %>

<%@ Register Assembly="AjaxControlToolkit" Namespace="AjaxControlToolkit" TagPrefix="cc1" %>
<asp:Content ID="Content1" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">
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
						{ "sType": 'string-case', "aTargets": [11] }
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
                    Store Wise Sales Report 
                </div>
                <div class="content_pane_top_sep">
                </div>
            </div>
        </div>
    </div>
     <div class="content_pane_cont" id="contentPane">
       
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
                                        <table id="printT" runat="server" align="center" bgcolor="white" width="70%" class=""
                                            cellpadding="0" cellspacing="0" style="width: 100%; padding-top: 05px">
                                            <tr>
                                                <td align="center" style="width: 100%;" valign="top" colspan="3">
                                                    <table width="100%" class="table_pdp" style="padding-bottom: 2px; padding-top: 2px">
                                                        <tr>
                                                            <td align="center" class="table_pdp" rowspan="2" style="width: 5%;">
                                                                Filter:
                                                            </td>
                                                            <td height="30px" align="left" colspan="2" style="  width: 15%;">
                                                                <asp:DropDownList ID="ddlpdpsell" enabled="false" runat="server" AutoPostBack="true" Width="100%"
                                                                    OnSelectedIndexChanged="ddlpdpsell_SelectedIndexChanged">
                                                                </asp:DropDownList>
                                                            </td>
                                                             
                                                            <td height="30px" align="left" style=" width: 5%;">
                                                              
                                                            </td>
                                                          
                                                            
                                                            <td align="left" style="width: 10%;">
                                                                <asp:DropDownList ID="ddlFanchisee" runat="server" AutoPostBack="true" Width="100%"
                                                                    OnSelectedIndexChanged="ddlFanchisee_SelectedIndexChanged">
                                                                </asp:DropDownList>
                                                            </td>
                                                             
                                                            <td align="left" style="width: 5%;">
                                                               
                                                            </td>
                                                              <td align="left" style="width: 10%;">
                                                                <asp:DropDownList ID="ddlStockPoint" runat="server" Width="100%">
                                                                </asp:DropDownList>
                                                            </td>
                                                             
                                                            <td align="center"   style="width: 5%;">
                                                                <asp:ImageButton ID="ImageButton1" runat="server" ImageUrl="~/images/but_submit.gif"
                                                                    OnClick="ImageButton1_Click" Width="55px" />
                                                            </td>
                                                            <td align="center" rowspan="2" style="width: 5%;">
                                                            <asp:ImageButton ID="imageexcel" Style="margin-left: 50px;" runat="server" ImageUrl="~/images/Excel-32-d.gif"
                                                                ToolTip="Export To Excel" OnClick="imageexcel_Click" />
                                                        </td>
                                                        </tr>
                                                         <tr>
                                                            
                                                            <td height="30px" align="left" style="padding-left: 1px; " colspan="2">
                                                                <asp:TextBox ID="txtproductname1" runat="server" Font-Size="11px" Width="100%" onchange="SetContextKey()"
                                                                    onkeyup="SetContextKeymul()" Style="text-transform: uppercase;" placeholder="Type Product Name"></asp:TextBox>
                                                                <cc1:AutoCompleteExtender ID="AutoCompleteExtender1" runat="server" TargetControlID="txtproductname1"
                                                                    MinimumPrefixLength="1" EnableCaching="true" CompletionSetCount="10" CompletionInterval="1000"
                                                                    UseContextKey="true" ServiceMethod="getproductList" CompletionListCssClass="completionList"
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
                                                                    ID="ImageButton4" runat="server" ImageUrl="~/Images/calendar.gif" OnClientClick="return false"
                                                                    return="false" />
                                                                <cc1:CalendarExtender ID="CalendarExtender1" runat="server" Format="dd/MM/yyyy" PopupButtonID="ImageButton4"
                                                                    TargetControlID="txttodate">
                                                                </cc1:CalendarExtender> 
                                                            </td>
                                                             
                                                              <td align="center"   style="width: 5%;">
                                                                <asp:ImageButton ID="ImageButton2" runat="server" Width="55px" ImageUrl="~/images/but_reset.gif"
                                                                    OnClick="ImageButton2_Click" />
                                                            </td>
                                                             
                                                        </tr>
                                                    </table>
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
                                                            <th>Store Type</th>
                                                            <th>State</th>
                                                            <th>
                                                               Under
                                                            </th>
                                                            <th>
                                                                Store Name
                                                            </th>
                                                            <th>
                                                             From Date
                                                            </th>
                                                            <th>
                                                             To Date
                                                            </th>
                                                             <th title="Total Order">
                                                              Total Order
                                                            </th>
                                                             <th title="Total Bill Amount">
                                                               Total Bill Amount
                                                            </th>
                                                          <%--  <th>
                                                               Total Point
                                                            </th>--%>
                                                          <th title="Delivery Amount">
                                                               Delivery Amount
                                                            </th>
                                                             <th title="Delivery %">
                                                              Delivery %
                                                            </th>
                                                             
                                                             <th title="Delivery Commission">
                                                               Delivery Commission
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
                                                     <asp:Label ID="Label9" runat="server" Text='<%#Eval("StoreTYpe")%>'></asp:Label>
                                                     </td>
                                                     <td>
                                                     <asp:Label ID="Label3" runat="server" Text='<%#Eval("StateName")%>'></asp:Label>
                                                     </td>
                                                    <td>
                                                     <asp:Label ID="Label1" runat="server" Text='<%#Eval("UnderName")%>'></asp:Label>
                                                    </td>
                                                    <td>
                                                       
                                                            <asp:Label ID="lblpdp" runat="server" ForeColor="#5B5BA3" Text='<%#Eval("BRName")%>'>lblpdp</asp:Label>
                                                        
                                                    </td>
                                                    <td>
                                                     <asp:Label ID="Label4" runat="server" Text='<%#Eval("FromDate")%>'></asp:Label>
                                                    </td>
                                                    <td>
                                                     <asp:Label ID="Label5" runat="server" Text='<%#Eval("Todate")%>'></asp:Label>
                                                    </td>
                                                    <td>
                                                        <a id="anchorDIDCID" runat="server" href='<%# String.Format("DatewiseSellBF.aspx?ID={0}", Eval("BRID")) %>' target="_blank">
                                                            <asp:Label ID="Label2" runat="server" ForeColor="#5B5BA3" Text='<%#Eval("NOOFOrder","{0:0}")%>'>lblpdp</asp:Label> 
                                                        </a>
                                                    </td>
                                                    <td>
                                                       
                                                            <asp:Label ID="lbltotalAmount" runat="server" ForeColor="#5B5BA3" Text='<%#Eval("TotalAmount","{0:f}")%>'></asp:Label>
                                                        
                                                    </td>
                                                    <%--<td>
                                                       
                                                            <asp:Label ID="Label3" runat="server" ForeColor="#5B5BA3" Text='<%#Eval("TotalBV","{0:f}")%>'></asp:Label>
                                                       
                                                    </td>--%>
                                                     <td>
                                                       
                                                            <asp:Label ID="Label6" runat="server" ForeColor="#5B5BA3" Text='<%#Eval("FranchiseeCommission","{0:f}")%>'></asp:Label>
                                                       
                                                    </td>
                                                     <td>
                                                       
                                                            <asp:Label ID="Label7" runat="server" ForeColor="#5B5BA3" Text='<%#Eval("Commission","{0:f}")%>'></asp:Label>
                                                       
                                                    </td>
                                                     <td>
                                                       
                                                            <asp:Label ID="Label8" runat="server" ForeColor="#5B5BA3" Text='<%#Eval("StockPointCommission","{0:f}")%>'></asp:Label>
                                                       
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
                                                  <asp:TemplateField HeaderText="Store Type">
                                                    <ItemTemplate>
                                                        <asp:Label ID="dfdf" runat="server" Text='<%# Bind("StoreType") %>'></asp:Label>
                                                        
                                                    </ItemTemplate>
                                                    <FooterStyle HorizontalAlign="Right" VerticalAlign="Middle" CssClass=""></FooterStyle>
                                                    <HeaderStyle HorizontalAlign="Right"></HeaderStyle>
                                                    <ItemStyle HorizontalAlign="Right"></ItemStyle>
                                                </asp:TemplateField>
                                                 <asp:TemplateField HeaderText="State">
                                                    <ItemTemplate>
                                                        <asp:Label ID="sat" runat="server" Text='<%# Bind("StateName") %>'></asp:Label>
                                                        
                                                    </ItemTemplate>
                                                    <FooterStyle HorizontalAlign="Right" VerticalAlign="Middle" CssClass=""></FooterStyle>
                                                    <HeaderStyle HorizontalAlign="Right"></HeaderStyle>
                                                    <ItemStyle HorizontalAlign="Right"></ItemStyle>
                                                </asp:TemplateField>
                                                
                                                 <asp:TemplateField HeaderText="Under">
                                                    <ItemTemplate>
                                                        <asp:Label ID="llunder" runat="server" Text='<%# Bind("UnderName") %>'></asp:Label>
                                                        
                                                    </ItemTemplate>
                                                    <FooterStyle HorizontalAlign="Right" VerticalAlign="Middle" CssClass=""></FooterStyle>
                                                    <HeaderStyle HorizontalAlign="Right"></HeaderStyle>
                                                    <ItemStyle HorizontalAlign="Right"></ItemStyle>
                                                </asp:TemplateField>
                                                <asp:TemplateField HeaderText="Store Name">
                                                    <ItemTemplate>
                                                        <asp:Label ID="lblpdpmall" runat="server" Text='<%# Bind("BRNAME") %>'></asp:Label>
                                                       
                                                    </ItemTemplate>
                                                    <FooterStyle HorizontalAlign="Right" VerticalAlign="Middle" CssClass=""></FooterStyle>
                                                    <HeaderStyle HorizontalAlign="Right"></HeaderStyle>
                                                    <ItemStyle HorizontalAlign="Right"></ItemStyle>
                                                </asp:TemplateField>
                                                 <asp:TemplateField HeaderText="From Date">
                                                    <ItemTemplate>
                                                        <asp:Label ID="llfromDate" runat="server" Text='<%# Bind("FromDate") %>'></asp:Label>
                                                       
                                                    </ItemTemplate>
                                                    <FooterStyle HorizontalAlign="Right" VerticalAlign="Middle" CssClass=""></FooterStyle>
                                                    <HeaderStyle HorizontalAlign="Right"></HeaderStyle>
                                                    <ItemStyle HorizontalAlign="Right"></ItemStyle>
                                                </asp:TemplateField>
                                                 <asp:TemplateField HeaderText="To Date">
                                                    <ItemTemplate>
                                                        <asp:Label ID="llTodate" runat="server" Text='<%# Bind("Todate") %>'></asp:Label>
                                                       
                                                    </ItemTemplate>
                                                    <FooterStyle HorizontalAlign="Right" VerticalAlign="Middle" CssClass=""></FooterStyle>
                                                    <HeaderStyle HorizontalAlign="Right"></HeaderStyle>
                                                    <ItemStyle HorizontalAlign="Right"></ItemStyle>
                                                </asp:TemplateField>
                                                <asp:TemplateField HeaderText="No. of Order">
                                                    <ItemTemplate>
                                                        <asp:Label ID="lblInvoice" runat="server" Text='<%# Bind("NOOFOrder") %>'></asp:Label>
                                                    </ItemTemplate>
                                                    <FooterStyle HorizontalAlign="Right" VerticalAlign="Middle" CssClass=""></FooterStyle>
                                                    <HeaderStyle HorizontalAlign="Right"></HeaderStyle>
                                                    <ItemStyle HorizontalAlign="Right"></ItemStyle>
                                                </asp:TemplateField>
                                                <asp:TemplateField HeaderText="Total Bill Amount">
                                                    <ItemTemplate>
                                                        <asp:Label ID="lblBillAmount" runat="server" Text='<%# Bind("TotalAmount","{0:f}") %>'></asp:Label>
                                                    </ItemTemplate>
                                                    <FooterStyle HorizontalAlign="Right" VerticalAlign="Middle" CssClass=""></FooterStyle>
                                                    <HeaderStyle HorizontalAlign="Right"></HeaderStyle>
                                                    <ItemStyle HorizontalAlign="Right"></ItemStyle>
                                                </asp:TemplateField>
                                                  <%--<asp:TemplateField HeaderText="Total Point">
                                                    <ItemTemplate>
                                                        <asp:Label ID="lblBillAmount" runat="server" Text='<%# Bind("TotalBV","{0:f}") %>'></asp:Label>
                                                    </ItemTemplate>
                                                    <FooterStyle HorizontalAlign="Right" VerticalAlign="Middle" CssClass=""></FooterStyle>
                                                    <HeaderStyle HorizontalAlign="Right"></HeaderStyle>
                                                    <ItemStyle HorizontalAlign="Right"></ItemStyle>
                                                </asp:TemplateField>--%>
                                                  <asp:TemplateField HeaderText="Delivery Amount">
                                                    <ItemTemplate>
                                                        <asp:Label ID="gg" runat="server" Text='<%# Bind("FranchiseeCommission","{0:f}") %>'></asp:Label>
                                                    </ItemTemplate>
                                                    <FooterStyle HorizontalAlign="Right" VerticalAlign="Middle" CssClass=""></FooterStyle>
                                                    <HeaderStyle HorizontalAlign="Right"></HeaderStyle>
                                                    <ItemStyle HorizontalAlign="Right"></ItemStyle>
                                                </asp:TemplateField>
                                                  <asp:TemplateField HeaderText="Delivery %">
                                                    <ItemTemplate>
                                                        <asp:Label ID="jj" runat="server" Text='<%# Bind("Commission","{0:f}") %>'></asp:Label>
                                                    </ItemTemplate>
                                                    <FooterStyle HorizontalAlign="Right" VerticalAlign="Middle" CssClass=""></FooterStyle>
                                                    <HeaderStyle HorizontalAlign="Right"></HeaderStyle>
                                                    <ItemStyle HorizontalAlign="Right"></ItemStyle>
                                                </asp:TemplateField>
                                                  <asp:TemplateField HeaderText="Delivery Commission">
                                                    <ItemTemplate>
                                                        <asp:Label ID="Label10" runat="server" Text='<%# Bind("StockPointCommission","{0:f}") %>'></asp:Label>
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
                        <input id="Button2" class="submit-btn" type="button" value="Back" onclick="javascript: return history.back(-1);" />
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

