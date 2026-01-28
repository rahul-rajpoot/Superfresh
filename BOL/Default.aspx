<%@ Page Language="C#" MasterPageFile="~/BOL/Locmaster.master" EnableEventValidation = "false" AutoEventWireup="true"
    CodeFile="Default.aspx.cs" Inherits="_Default" %>

<asp:Content ID="Content1" ContentPlaceHolderID="ContentPlaceHolder1" runat="Server">
    <style type="text/css">
        .leftspace {
            padding-left: 17px;
        }

        .rightspace {
            padding-right: 17px;
        }
    </style>
    <style type="text/css">
        a[bubbletooltip]:link, a[bubbletooltip]:visited {
            text-decoration: none;
            position: relative;
            color: red;
        }

        a[bubbletooltip]:before {
        }

        a[bubbletooltip]:after {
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

        a[bubbletooltip]:hover:before, a[bubbletooltip]:hover:after {
            visibility: visible;
            -moz-transition: visibility 0s linear .3s;
        }
    </style>

    <div class="content_pane_cont" id="contentPane">
        <div class="div_form" style="max-height: 600px;">
            <table style="border: 1px solid #CAEEF3; width: 100%;" cellpadding="0" cellspacing="0">
                <tr>
                    <td style="padding-left: 15px; width: 90%" align="left">
                        <h3>Recent Whole Sale List</h3>
                    </td>
                    <td align="center" style="width: 10%;">

                        <asp:ImageButton ID="Recentordermore" runat="server" ImageUrl="~/images/More.png"
                            Height="20px" Width="20px" ToolTip="More.." Style="padding-right: 15px; float: right"
                            OnClick="Recentordermore_Click" />
                    </td>
                </tr>
                <tr>
                    <td colspan="2" align="center">
                        <asp:GridView ID="gvLastTransaction" runat="server" AutoGenerateColumns="False" Width="100%"
                            EmptyDataText="Oops No Record Found !!" OnRowDataBound="gvLastTransaction_RowDataBound">
                            <Columns>
                                <asp:TemplateField HeaderText="#" HeaderStyle-HorizontalAlign="Left">
                                    <HeaderStyle HorizontalAlign="Left" CssClass="leftspace" />
                                    <ItemStyle HorizontalAlign="Left" CssClass="leftspace" />
                                    <ItemTemplate>
                                        <asp:Label ID="Label1" runat="server" Text="<%# Container.DataItemIndex+1 %>"></asp:Label>
                                    </ItemTemplate>
                                </asp:TemplateField>
                                <asp:TemplateField HeaderText="Type" HeaderStyle-HorizontalAlign="Left">
                                    <HeaderStyle HorizontalAlign="Left" CssClass="leftspace" />
                                    <ItemStyle HorizontalAlign="Left" CssClass="leftspace" />
                                    <ItemTemplate>
                                        <asp:Label ID="lbltype" runat="server" Text='<%# Eval("potype")%>'></asp:Label>
                                    </ItemTemplate>
                                </asp:TemplateField>
                                <asp:TemplateField HeaderText="From" HeaderStyle-HorizontalAlign="Left">
                                    <HeaderStyle HorizontalAlign="Left" CssClass="leftspace" />
                                    <ItemStyle HorizontalAlign="Left" CssClass="leftspace" />
                                    <ItemTemplate>
                                        <asp:Label ID="lblfrom" runat="server" Text='<%#Eval("warehousename")%>'></asp:Label>
                                    </ItemTemplate>
                                </asp:TemplateField>
                                <asp:TemplateField HeaderText="To" HeaderStyle-HorizontalAlign="Left">
                                    <HeaderStyle HorizontalAlign="Left" CssClass="leftspace" />
                                    <ItemStyle HorizontalAlign="Left" CssClass="leftspace" />
                                    <ItemTemplate>
                                        <a id="anchorDetailsofAmount" runat="server" href="#" target="_blank">
                                            <asp:Label ID="lblAmountDetails" runat="server" Visible="false" Text=' <%# Eval("warehousedetails")%>'></asp:Label>
                                            <asp:Label ID="lblto" runat="server" Text='<%#Eval("branchname")%>'></asp:Label>
                                        </a>
                                    </ItemTemplate>
                                </asp:TemplateField>
                                <asp:TemplateField HeaderText="Order No." HeaderStyle-HorizontalAlign="Left">
                                    <HeaderStyle HorizontalAlign="Left" CssClass="leftspace" />
                                    <ItemStyle HorizontalAlign="Left" CssClass="leftspace" />
                                    <ItemTemplate>
                                        <asp:Label ID="lbltotalorder" runat="server" Text='<%#Eval("PONumber")%>'></asp:Label>
                                    </ItemTemplate>
                                </asp:TemplateField>
                                <asp:TemplateField HeaderText="Order Date" HeaderStyle-HorizontalAlign="Left">
                                    <HeaderStyle HorizontalAlign="Left" CssClass="leftspace" />
                                    <ItemStyle HorizontalAlign="Left" CssClass="leftspace" />
                                    <ItemTemplate>
                                        <asp:Label ID="lbldate" runat="server" Text='<%#Eval("POgeneratedDate","{0:dd/MM/yyyy}")%>'></asp:Label>
                                    </ItemTemplate>
                                </asp:TemplateField>
                                <asp:TemplateField HeaderText="Total Items" HeaderStyle-HorizontalAlign="Left">
                                    <HeaderStyle HorizontalAlign="Right" CssClass="leftspace" />
                                    <ItemStyle HorizontalAlign="Right" CssClass="leftspace" />
                                    <ItemTemplate>
                                        <asp:Label ID="lbltotalItems" runat="server" Text='<%#Eval("NoOfItems")%>'></asp:Label>
                                    </ItemTemplate>
                                </asp:TemplateField>
                                <asp:TemplateField HeaderText="Total Quantity" HeaderStyle-HorizontalAlign="Left">
                                    <HeaderStyle HorizontalAlign="Right" CssClass="leftspace" />
                                    <ItemStyle HorizontalAlign="Right" CssClass="leftspace" />
                                    <ItemTemplate>
                                        <asp:Label ID="lbltotalqty" runat="server" Text='<%#Eval("NoofQty")%>'></asp:Label>
                                    </ItemTemplate>
                                </asp:TemplateField>
                                <asp:TemplateField HeaderText="Total Amount" HeaderStyle-HorizontalAlign="Right">
                                    <HeaderStyle HorizontalAlign="Right" CssClass="leftspace" />
                                    <ItemStyle HorizontalAlign="Right" CssClass="leftspace" />
                                    <ItemTemplate>
                                        <asp:HyperLink ID="lnktotalamt" runat="server" Text='<%# Eval("Amount","{0:f}") %>' />
                                    </ItemTemplate>
                                </asp:TemplateField>
                                <asp:TemplateField HeaderText="Status" ItemStyle-HorizontalAlign="Center">
                                    <HeaderStyle HorizontalAlign="Left" CssClass="leftspace" />
                                    <ItemStyle HorizontalAlign="Left" CssClass="leftspace" />
                                    <ItemTemplate>
                                        <asp:LinkButton ID="LinkButton3" runat="server" Font-Bold="true" CommandName="confirm"
                                            CommandArgument='<%# Eval("POID") %>' Text='<%# Bind("Status") %>'></asp:LinkButton>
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
                                    <h3>Pending Stock</h3>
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
                                    <h3>Top Selling Products
                                    </h3>
                                </td>
                                <td align="right" style="padding-right: 15px;">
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
                        <h3>Inventory Details</h3>
                    </td>

                    <td align="right">
                          <asp:ImageButton ID="ImageButton3" Style="width:25px; margin-left: 1051px;" runat="server" ImageUrl="~/images/Excel-32-d.gif" ToolTip="Export To Excel" OnClick="Inventory_Click" />
                        <%--<button id="btCreate21" type="button" value="Create" class="btn btn-sm btn-danger" onclick="Exportexcel();" style="padding: 10px 15px!important;"><i class="fa fa-file-excel" aria-hidden="true"></i>Export to Excel</button>--%>
                        <%--<asp:UpdateProgress ID="UpdateProgress1" runat="server" AssociatedUpdatePanelID="UpdatePanel1">
                            <ProgressTemplate>
                                <img src="../image/progress new.gif" />
                            </ProgressTemplate>
                        </asp:UpdateProgress>--%>
                    </td>
                </tr>
                <tr>
                    <td colspan="2" align="center">
                        <%--   <asp:UpdatePanel ID="UpdatePanel1" runat="server">
                            <ContentTemplate>--%>
                        <table width="100%" cellpadding="0" cellspacing="0" style="background: #DDDDD7; border: 1px solid #DDDDD7;">
                            <tr>
                                <td align="right" style="width: 12%; padding-left: 15px;">Search Criteria : Warehouse :
                                </td>
                                <td align="left">
                                    <asp:DropDownList ID="ddwarehouse" runat="server" Width="158px" AutoPostBack="false">
                                    </asp:DropDownList>
                                </td>
                                <td style="width: 40%; padding-right: 15px;" align="right">
                                    <asp:Label ID="lblmsg" runat="server" ForeColor="Red" Font-Size="Smaller" EnableViewState="false"></asp:Label>
                                    <asp:TextBox ID="txtskucode" runat="server" placeholder="Search within results" Width="170px"></asp:TextBox>&nbsp;<asp:Button
                                        ID="Button1" runat="server" Text="Go" CssClass="gobtn" OnClick="Button1_Click" />
                                </td>
                            </tr>
                        </table>

                        <table width="100%"  cellpadding="0"  runat="server" cellspacing="0">
                            <tr>
                                <td align="center">
                                    <table cellpadding="0" cellspacing="0" width="100%" style="background-color: #CAEEF3;">
                                        <tr>
                                            <td style="width: 5%; text-align: center;">#
                                            </td>
                                            <td style="width: 20%; text-align: left;">SKU No.
                                            </td>
                                            <td style="width: 45%; text-align: center;">Product Name
                                            </td>
                                            <td style="width: 10%; text-align: center;">Qty. In Stock
                                            </td>
                                            <td style="width: 10%; text-align: center;">Pending Order
                                            </td>
                                            <td style="width: 10%; text-align: center;">Qty. In Hand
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
                                                            <table cellpadding="0" id="example" cellspacing="0" width="100%" style="font-family: Calibri; font-size: 12px;">
                                                                <tr>
                                                                    <td style="width: 5%; text-align: center;">
                                                                        <%# Container.DataItemIndex+1 %>
                                                                    </td>
                                                                    <td style="width: 20%; text-align: left;">
                                                                        <%# Eval("pcode") %>
                                                                    </td>
                                                                    <td style="width: 45%; text-align: left;">
                                                                        <%# Eval("Pname") %>
                                                                        <asp:HiddenField ID="hfpid" runat="server" Value='<%# Eval("pid") %>' />
                                                                    </td>
                                                                    <td style="width: 10%; text-align: center;">
                                                                        <%# Eval("QuantityInStock") %>
                                                                    </td>
                                                                    <td style="width: 10%; text-align: center;">
                                                                        <%# Eval("QuantityOnorder") %>
                                                                    </td>
                                                                    <td style="width: 10%; text-align: center;">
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
                        <%--</ContentTemplate>
                        </asp:UpdatePanel>--%>
                        <br />
                    </td>
                </tr>
            </table>
        </div>
    </div>
    <%--<script type="text/javascript" src="https://ajax.googleapis.com/ajax/libs/jquery/2.2.4/jquery.min.js"></script>

    <script src="../assets/js/table2excel.js"></script>
    <script>
        
         function Exportexcel() {
            var temtablem = $('#example').clone();
            $(temtablem).find('tr').each(function (i) {
                $(this).find('th:eq(8)').remove();
                $(this).find('td:eq(8)').remove();
                return;
            });
            $(temtablem).table2excel({
            filename: "InventoryDetails.xls"
        });
     }--%>
    </script>
</asp:Content>
