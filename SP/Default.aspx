<%@ Page Title="" Language="C#" MasterPageFile="~/SP/dynamicBF.master" AutoEventWireup="true" EnableEventValidation = "false"
    CodeFile="Default.aspx.cs" Inherits="BO_Default" %>

<asp:Content ID="Content1" ContentPlaceHolderID="ContentPlaceHolder1" runat="Server">
    <style type="text/css">
        .leftspace
        {
            padding-left: 17px;
        }
        
        .rightspace
        {
            padding-right: 17px;
        }
    </style>
    <div class="content_pane_cont" id="contentPane">
        <div class="div_form" style="max-height: 600px;">
            <table style="border: 1px solid #CAEEF3; width: 100%;" cellpadding="0" cellspacing="0">
                <tr>
                    <td style="padding-left: 15px; width: 90%" align="left">
                        <h3>
                            Recent Invoice List</h3>
                    </td>
                    <td style="padding-left: 15px; width: 90%" align="left">
                  
                         <asp:ImageButton ID="imageexcel" Style="width:25px;" runat="server" ImageUrl="~/images/Excel-32-d.gif" ToolTip="Export To Excel" onclick="btnExport_Click" />
                       <asp:ImageButton ID="Recentordermore"  runat="server" ImageUrl="~/images/More.png"
                            Height="20px" Width="20px" ToolTip="More.." Style="padding-right: 15px; float:right" OnClick="Recentordermore_Click" />
                
                    </td>
                    
                </tr>
                <tr>
                    <td colspan="2" align="center">
                        <asp:GridView ID="gvLastTransaction" runat="server" AutoGenerateColumns="False" Width="100%"
                            EmptyDataText="Oops No Record Found !!" OnRowCommand="gvLastTransaction_RowCommand"
                            OnRowDataBound="gvLastTransaction_RowDataBound">
                            <Columns>
                                <asp:TemplateField HeaderText="#" HeaderStyle-HorizontalAlign="Left">
                                    <HeaderStyle HorizontalAlign="Left" CssClass="leftspace" />
                                    <ItemStyle HorizontalAlign="Left" CssClass="leftspace" />
                                    <ItemTemplate>
                                        <asp:Label ID="Label1" runat="server" Text="<%# Container.DataItemIndex+1 %>"></asp:Label>
                                    </ItemTemplate>
                                </asp:TemplateField>
                                <asp:TemplateField HeaderText="DID/UID" HeaderStyle-HorizontalAlign="Left">
                                    <HeaderStyle HorizontalAlign="Left" CssClass="leftspace" />
                                    <ItemStyle HorizontalAlign="Left" CssClass="leftspace" />
                                    <ItemTemplate>
                                        <asp:Label ID="lblorderno" runat="server" Visible="false" Text='<%#Eval("orderno")%>'></asp:Label>
                                      <%--  <asp:Label ID="lblRmpoid" runat="server" Visible="false" Text='<%#Eval("Rmpoid")%>'></asp:Label>--%>
                                        <asp:Label ID="lblagentid" runat="server" Text='<%#Eval("custid")%>'  ></asp:Label>
                                        <asp:HiddenField ID="hf" runat="server" Value='<%#Eval("regno")%>' />
                                          <asp:HiddenField ID="HFStatus" runat="server" Value='<%#Eval("POstatus")%>' />
                                         <asp:HiddenField ID="hdfieldmpoid" runat="server" Value='<%#Eval("mpoid")%>' />
                                       
                                    </ItemTemplate>
                                </asp:TemplateField>
                                  <asp:BoundField DataField="Name" HeaderText="Name">
                                    <HeaderStyle HorizontalAlign="Left" CssClass="leftspace" />
                                    <ItemStyle HorizontalAlign="Left" CssClass="leftspace" />
                                </asp:BoundField>
                                <asp:BoundField DataField="City" HeaderText="City">
                                    <HeaderStyle HorizontalAlign="Left" CssClass="leftspace" />
                                    <ItemStyle HorizontalAlign="Left" CssClass="leftspace" />
                                </asp:BoundField>
                                 <asp:TemplateField HeaderText="Order date" HeaderStyle-HorizontalAlign="Left">
                                    <HeaderStyle HorizontalAlign="Left" CssClass="leftspace" />
                                    <ItemStyle HorizontalAlign="Left" CssClass="leftspace" />
                                    <ItemTemplate>
                                      
                                            <asp:Label ID="lblorderdate" runat="server" Font-Bold="false" Text='<%#Eval("Orderdate","{0:dd/MM/yyyy}")%>'
                                                ></asp:Label>
                                    
                                    </ItemTemplate>
                                </asp:TemplateField>
                                 <asp:TemplateField HeaderText="Order No." HeaderStyle-HorizontalAlign="Left">
                                    <HeaderStyle HorizontalAlign="Left" CssClass="leftspace" />
                                    <ItemStyle HorizontalAlign="Left" CssClass="leftspace" />
                                    <ItemTemplate>
                                        <a href='<%# Eval("UrlO") %>' target="_blank" rel="gb_page_center[1100,850]">
                                            <asp:Label ID="lblorderNumber" runat="server" Font-Bold="false" Text='<%#Eval("Orderno")%>'
                                                ForeColor="Blue"></asp:Label>
                                        </a>
                                    </ItemTemplate>
                                </asp:TemplateField>
                                <asp:TemplateField HeaderText="Invoice No." HeaderStyle-HorizontalAlign="Left">
                                    <HeaderStyle HorizontalAlign="Left" CssClass="leftspace" />
                                    <ItemStyle HorizontalAlign="Left" CssClass="leftspace" />
                                    <ItemTemplate>
                                        <a href='<%# Eval("Url") %>' target="_blank" rel="gb_page_center[1100,850]">
                                            <asp:Label ID="lblinvoiceno" runat="server" Font-Bold="false" Text='<%#Eval("invno")%>'
                                                ForeColor="Blue"></asp:Label>
                                        </a>
                                    </ItemTemplate>
                                </asp:TemplateField>
                               
                                <asp:TemplateField HeaderText="Tax Amount" HeaderStyle-HorizontalAlign="Right">
                                    <HeaderStyle HorizontalAlign="Right" CssClass="leftspace" />
                                    <ItemStyle HorizontalAlign="Right" CssClass="leftspace" />
                                    <ItemTemplate>
                                        <asp:Label ID="lbltax" runat="server" Text='<%# Eval("taxAmount","{0:f}") %>' />
                                    </ItemTemplate>
                                </asp:TemplateField>
                              
                                <asp:TemplateField HeaderText="Retail BV" HeaderStyle-HorizontalAlign="Right">
                                    <HeaderStyle HorizontalAlign="Right" CssClass="leftspace" />
                                    <ItemStyle HorizontalAlign="Right" CssClass="leftspace" />
                                    <ItemTemplate>
                                        <asp:HyperLink ID="lnktotalamt" runat="server" Text='<%# Eval("totalbv","{0:f}") %>' />
                                    </ItemTemplate>
                                </asp:TemplateField>
                                  <asp:TemplateField HeaderText="Bill Amount" HeaderStyle-HorizontalAlign="Right">
                                    <HeaderStyle HorizontalAlign="Right" CssClass="leftspace" />
                                    <ItemStyle HorizontalAlign="Right" CssClass="leftspace" />
                                    <ItemTemplate>
                                       <asp:HyperLink ID="hylkoffer" runat="server" Text='<%# Eval("TotalAmount", "{0:f}")%>'></asp:HyperLink>
                                           <%-- <asp:Label ID="lblbillamt" runat="server" Text='<%# Eval("totalamount","{0:f}") %>' />--%>
                                    </ItemTemplate>
                                </asp:TemplateField>
                                <asp:TemplateField HeaderText="Status" ItemStyle-HorizontalAlign="Center">
                                    <HeaderStyle HorizontalAlign="Left" CssClass="leftspace" />
                                    <ItemStyle HorizontalAlign="Left" CssClass="leftspace" />
                                    <ItemTemplate>
                                        <asp:LinkButton ID="LinkButton3" runat="server" Font-Bold="true" CommandName="confirm"
                                            CommandArgument='<%# Eval("mpoid") %>' Text='<%# Bind("status") %>'></asp:LinkButton>
                                    </ItemTemplate>
                                </asp:TemplateField>
                                <asp:TemplateField HeaderText="Edit" ItemStyle-HorizontalAlign="Center">
                                    <HeaderStyle HorizontalAlign="Center" CssClass="leftspace" />
                                    <ItemStyle HorizontalAlign="Center" CssClass="leftspace" />
                                    <ItemTemplate>
                                        <a id="anchorInvoice" runat="server"> <asp:ImageButton ID="imagecancel" runat="server" Width="20px" Height="20px"   Visible="false"
                                            ToolTip="Edit Order" CommandArgument='<%# Eval("mpoid") %>' CommandName="cancel"
                                            ImageUrl="~/SP/images/edit_inline.gif" />
                                        </a>
                                            <%--  <img src="~/images/edit_inline.gif"/>--%>
                                            <asp:ImageButton ID="imageedit" runat="server" Width="20px" Height="20px"   Visible="false"
                                                  ImageUrl="~/images/cancel.png" />
                                       
                                    </ItemTemplate>
                                </asp:TemplateField>
                            </Columns>
                            <HeaderStyle BackColor="#CAEEF3" />
                            <RowStyle BackColor="" />
                            <AlternatingRowStyle />
                        </asp:GridView>
                    </td>
                </tr>
            </table>
            <br />
            <table width="100%" style="vertical-align: top;">
                <tr>
                    <td style="width: 50%" align="left">
                        <table style="width: 100%;" cellpadding="0" cellspacing="0">
                            <tr>
                                <td style="padding-left: 15px;" align="left">
                                    <h3>
                                        Pending Stock</h3>
                                </td>
                                <td align="right" style="padding-right: 15px;">
                                    <asp:ImageButton ID="ImageButton2" runat="server" ImageUrl="~/images/More.png" Height="20px"
                                        Width="20px" ToolTip="More.." />
                                </td>
                            </tr>
                            <tr>
                                <td valign="top" colspan="2">
                                    <asp:GridView ID="GridView1" runat="server" AutoGenerateColumns="False" Width="100%"
                                        EmptyDataText="Oops No Record Found !!" GridLines="Both" OnRowDataBound="GridView1_RowDataBound">
                                        <Columns>
                                            <asp:TemplateField HeaderText="#" HeaderStyle-HorizontalAlign="Center">
                                                <ItemStyle HorizontalAlign="Center" />
                                                <ItemTemplate>
                                                    <asp:Label ID="Label1" runat="server" Text="<%# Container.DataItemIndex+1 %>"></asp:Label>
                                                </ItemTemplate>
                                            </asp:TemplateField>
                                            <asp:TemplateField HeaderText="TO No.">
                                                <HeaderStyle HorizontalAlign="Left" CssClass="leftspace" />
                                                <ItemStyle HorizontalAlign="Left" CssClass="leftspace" />
                                                <ItemTemplate>
                                                    <asp:Label ID="lblpono" runat="server" Text='<%# Eval("PONUmber") %>'></asp:Label>
                                                    <asp:HiddenField ID="hdpoid" runat="server" Value='<%# Eval("poid") %>' />
                                                </ItemTemplate>
                                            </asp:TemplateField>
                                            <asp:BoundField DataField="poGeneratedDate" DataFormatString="{0:dd/MM/yyyy}" HeaderText="TO Date">
                                                <HeaderStyle HorizontalAlign="Left" />
                                                <ItemStyle HorizontalAlign="Left" />
                                            </asp:BoundField>
                                            <asp:BoundField DataField="FmName" HeaderText="From">
                                                <HeaderStyle HorizontalAlign="Right" />
                                                <ItemStyle HorizontalAlign="Right" />
                                            </asp:BoundField>
                                            <asp:BoundField DataField="qty" HeaderText="No. of Items">
                                                <HeaderStyle HorizontalAlign="Right" />
                                                <ItemStyle HorizontalAlign="Right" />
                                            </asp:BoundField>
                                            <asp:BoundField DataField="podate" DataFormatString="{0:dd/MM/yyyy}" HeaderText="Expected Date">
                                                <HeaderStyle HorizontalAlign="Left" />
                                                <ItemStyle HorizontalAlign="Left" />
                                            </asp:BoundField>
                                            <asp:BoundField DataField="sstatus" HeaderText="Status">
                                                <HeaderStyle HorizontalAlign="Right" />
                                                <ItemStyle HorizontalAlign="Right" />
                                            </asp:BoundField>
                                        </Columns>
                                        <HeaderStyle BackColor="#CAEEF3" />
                                        <AlternatingRowStyle />
                                    </asp:GridView>
                                </td>
                            </tr>
                        </table>
                    </td>
                    <td style="width: 50%" align="center" valign="top">
                        <table style="width: 100%;" cellpadding="0" cellspacing="0">
                            <tr>
                                <td style="padding-left: 15px;" align="left">
                                    <h3>
                                        Top Selling Products
                                    </h3>
                                </td>
                                <td style="padding-left: 15px;" align="right">
                                      <asp:ImageButton ID="ImageButton3" Style="width:25px;" runat="server" ImageUrl="~/images/Excel-32-d.gif" ToolTip="Export To Excel" onclick="topselling_Click" />   
                                       <asp:ImageButton ID="ImageButton1" runat="server" ImageUrl="~/images/More.png" Height="20px"
                                        Width="20px" ToolTip="More.." OnClick="ImageButton1_Click" />
                                    
                                </td>
                                
                            </tr>
                            <tr>
                                <td valign="top" colspan="2">
                                    <asp:GridView ID="GridView2" runat="server" AutoGenerateColumns="False" Width="100%"
                                        EmptyDataText="Oops No Record Found !!" GridLines="Both">
                                        <Columns>
                                            <asp:TemplateField HeaderText="#" HeaderStyle-HorizontalAlign="Center">
                                                <ItemStyle HorizontalAlign="center" />
                                                <ItemTemplate>
                                                    <asp:Label ID="Label1" runat="server" Text="<%# Container.DataItemIndex+1 %>"></asp:Label>
                                                </ItemTemplate>
                                            </asp:TemplateField>
                                            <asp:BoundField DataField="pcode" HeaderText="SKU No.">
                                                <HeaderStyle HorizontalAlign="Left" />
                                                <ItemStyle HorizontalAlign="Left" />
                                            </asp:BoundField>
                                            <asp:BoundField DataField="pname" HeaderText="Product Name">
                                                <HeaderStyle HorizontalAlign="Left" />
                                                <ItemStyle HorizontalAlign="Left" />
                                            </asp:BoundField>
                                          <%--  <asp:BoundField DataField="categoryname" HeaderText="Category">
                                                <HeaderStyle HorizontalAlign="Left" />
                                                <ItemStyle HorizontalAlign="Left" />
                                            </asp:BoundField>--%>
                                            <asp:BoundField DataField="count" HeaderText="Sold">
                                                <HeaderStyle HorizontalAlign="Center" />
                                                <ItemStyle HorizontalAlign="Center" />
                                            </asp:BoundField>
                                        </Columns>
                                        <HeaderStyle BackColor="#CAEEF3" />
                                        <AlternatingRowStyle />
                                    </asp:GridView>
                                </td>
                            </tr>
                        </table>
                    </td>
                </tr>
            </table>
            <br />
            <table cellpadding="0" cellspacing="0" style="border: 1px solid #CAEEF3; width: 100%;">
                <tr>
                    <td colspan="1" style="width: 15%; padding-left: 15px;" align="left">
                        <h3>
                            Inventory Details</h3>
                    </td>
                     <td align="left">
                            <%--<asp:Button ID="Button3" runat="server" Text="Export to Excel" class="btn btn-sm btn-danger" onclick="Inventory_Click" style="padding: 2px 2px!important;margin-left: 450px;background: #d1404d;color: white;font-weight: 700;" />--%>
                         <asp:ImageButton ID="ImageButton4" Style="width:25px; margin-left: 1051px;" runat="server" ImageUrl="~/images/Excel-32-d.gif" ToolTip="Export To Excel" OnClick="Inventory_Click" />   
                                    
                        </td>
                    <td align="center">
                        <asp:UpdateProgress ID="UpdateProgress1" runat="server" AssociatedUpdatePanelID="UpdatePanel1">
                            <ProgressTemplate>
                                <img src="../image/progress new.gif" />
                            </ProgressTemplate>
                        </asp:UpdateProgress>
                    </td>
                </tr>
                <tr>
                    <td colspan="2" align="center">
                        <asp:UpdatePanel ID="UpdatePanel1" runat="server">
                            <ContentTemplate>
                                <table width="100%" cellpadding="0" cellspacing="0" style="background: #DDDDD7; border: 1px solid #DDDDD7;">
                                    <tr>
                                        <td align="right" style="width: 12%; padding-left: 15px;">
                                            Search Criteria : Category :
                                        </td>
                                        <td align="left">
                                            <asp:DropDownList ID="ddcategory" runat="server" Width="158px" AutoPostBack="true"
                                                OnSelectedIndexChanged="ddcategory_SelectedIndexChanged">
                                            </asp:DropDownList>
                                            &nbsp;&nbsp;&nbsp;&nbsp;
                                            <asp:DropDownList ID="ddqty" runat="server" Width="158px" AutoPostBack="true" Visible="false" OnSelectedIndexChanged="ddqty_SelectedIndexChanged">
                                                <asp:ListItem Selected="True">-- Inventory Level --</asp:ListItem>
                                                <asp:ListItem Value="Reorder">Reorder</asp:ListItem>
                                                <asp:ListItem Value="Min">Min. Qty</asp:ListItem>
                                                <asp:ListItem Value="Max">Max. Qty</asp:ListItem>
                                            </asp:DropDownList>
                                        </td>
                                        <td style="width: 40%; padding-right: 15px;" align="right">
                                            <asp:Label ID="lblmsg" runat="server" ForeColor="Red" Font-Size="Smaller" EnableViewState="false"></asp:Label>
                                            <asp:TextBox ID="txtskucode" runat="server" placeholder="Search within results" Width="170px"></asp:TextBox>&nbsp;<asp:Button
                                                ID="Button1" runat="server" Text="Go" CssClass="gobtn" OnClick="Button1_Click" />
                                        </td>
                                    </tr>
                                </table>
                                <table width="100%" cellpadding="0" cellspacing="0">
                                    <tr>
                                        <td align="center">
                                            <table cellpadding="0" cellspacing="0" width="100%" style="background-color: #CAEEF3;">
                                                <tr>
                                                    <td style="width: 2%; text-align: center;">
                                                        #
                                                    </td>
                                                    <td style="width: 3%; text-align: left;">
                                                        SKU No.
                                                    </td>
                                                    <td style="width: 10%; text-align: center;">
                                                        Product Name
                                                    </td>
                                                   <%-- <td style="width: 10%; text-align: center;">
                                                        Category
                                                    </td>--%>
                                                    <%--<td style="width: 10%; text-align: center;">
                                                        SubCategory
                                                    </td>--%>
                                                    <%--<td style="width: 5%; text-align: center;">
                                                        Reorder Qty.
                                                    </td>--%>
                                                    <td style="width: 5%; text-align: center;">
                                                        Qty. In Stock
                                                    </td>
                                                    <td style="width: 5%; text-align: center;">
                                                        Pending Order
                                                    </td>
                                                    <td style="width: 5%; text-align: center;">
                                                        Qty. In Hand
                                                    </td>
                                                </tr>
                                            </table>
                                            <asp:Panel ID="dispatchpnl" ScrollBars="Vertical" runat="server" Height="150px" Width="100%"
                                                Font-Bold="false">
                                                <asp:GridView ID="GridView3" runat="server" AutoGenerateColumns="False" Width="100%"
                                                    EmptyDataText="No matching records found." ShowHeader="false">
                                                    <Columns>
                                                        <asp:TemplateField>
                                                            <ItemTemplate>
                                                                <table cellpadding="0" cellspacing="0" width="100%" style="font-family: Calibri;
                                                                    font-size: 12px;">
                                                                    <tr>
                                                                        <td style="width: 2%; text-align: center;">
                                                                            <%# Container.DataItemIndex+1 %>
                                                                        </td>
                                                                        <td style="width: 3%; text-align: left;">
                                                                            <%# Eval("pcode") %>
                                                                        </td>
                                                                        <td style="width: 10%; text-align: left;">
                                                                            <%# Eval("Pname") %>
                                                                            <asp:HiddenField ID="hfpid" runat="server" Value='<%# Eval("pid") %>' />
                                                                        </td>
                                                                       <%-- <td style="width: 10%; text-align: left;">
                                                                            <%# Eval("categoryname") %>
                                                                        </td>--%>
                                                                      <%--  <td style="width: 10%; text-align: left;">
                                                                            <%# Eval("scatname") %>
                                                                        </td>--%>
                                                                       <%-- <td style="width: 5%; text-align: center;">
                                                                            <%# Eval("pdp_reorder_qty") %>
                                                                        </td>--%>
                                                                        <td style="width: 5%; text-align: center;">
                                                                            <%# Eval("QuantityInStock") %>
                                                                        </td>
                                                                        <td style="width: 5%; text-align: center;">
                                                                            <%# Eval("QuantityOnorder") %>
                                                                        </td>
                                                                        <td style="width: 5%; text-align: center;">
                                                                            <%# Eval("QuantityInHand") %>
                                                                        </td>
                                                                    </tr>
                                                                </table>
                                                            </ItemTemplate>
                                                        </asp:TemplateField>
                                                    </Columns>
                                                    <RowStyle Font-Bold="false" Font-Size="11px" />
                                                </asp:GridView>
                                            </asp:Panel>
                                        </td>
                                    </tr>
                                </table>
                            </ContentTemplate>
                        </asp:UpdatePanel>
                        <br />
                    </td>
                </tr>
            </table>
        </div>
    </div>
</asp:Content>
