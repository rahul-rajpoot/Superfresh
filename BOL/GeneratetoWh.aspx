<%@ Page Title="" Language="C#" MasterPageFile="~/BOL/Locmaster.master" AutoEventWireup="true" CodeFile="GeneratetoWh.aspx.cs" Inherits="HO_GeneratetoWh" %>

<%@ Register Assembly="AjaxControlToolkit" Namespace="AjaxControlToolkit" TagPrefix="cc1" %>
<asp:Content ID="Content1" ContentPlaceHolderID="ContentPlaceHolder1" runat="Server">
        <script src="../assets/js/table2excel.js"></script>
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
                               // null,
                                null,
                                null,
                                 null,
                                null, null,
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
            filename: "Purchaseorderlist.xls"
        });
     }
    </script>
    <div class="content_pane_top">
        <div class="content_pane_top_right">
            <div class="content_pane_mid">
                <div class="content_pane_top_head">
                </div>
                <div class="content_pane_top_status">
                    Transfer Order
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
                      <asp:UpdateProgress ID="UpdateProgress1" runat="server" AssociatedUpdatePanelID="UpdatePanel1">
                            <ProgressTemplate>
                                <img src="../image/progress new.gif" />
                            </ProgressTemplate>
                        </asp:UpdateProgress>
                        <asp:UpdatePanel ID="UpdatePanel1" runat="server">
                            <ContentTemplate>
                                <table border="0" cellpadding="0" cellspacing="0" width="100%" style="text-align: center;">
                                    <tr>
                                        <td align="left" style="padding-left: 25px; height: 35px;">
                                            <asp:ImageButton ID="tbcreate" runat="server" CssClass="button" ImageUrl="~/images/create.gif"
                                                OnClick="tbcreate_Click" />
                                        </td>
                                    </tr>
                                    <tr>
                                        <td align="center">
                                            <table id="Table1" runat="server" class="infoTable" visible="false" style="width: 100%;
                                                box-shadow: inset 0px 0px 8px #90B6D8; border-radius: 10px;">
                                                <tr>
                                                    <td align="center" style="width: 20%;">
                                                        <table width="100%">
                                                            <tr>
                                                                <td align="left" style="padding-left: 15px;">
                                                                    <asp:Image ID="conpanylogo" runat="server" Width="100px" Height="60px" />
                                                                </td>
                                                            </tr>
                                                            <tr>
                                                                <td align="left" style="padding-left: 15px;">
                                                                    <asp:Label ID="lblcompanyaddress" runat="server"></asp:Label>
                                                                </td>
                                                            </tr>
                                                        </table>
                                                    </td>
                                                    <td align="left" style="width: 50%;">
                                                        <table width="100%">
                                                            <tr>
                                                                <td align="left" rowspan="4">
                                                                    <div>
                                                                    </div>
                                                                </td>
                                                            </tr>
                                                        </table>
                                                    </td>
                                                    <td align="left" style="width: 30%;">
                                                        <table width="100%" style="background: #FFFFCC; color: Black; font-weight: bold;">
                                                            <tr>
                                                                <td align="left" style="width: 35%;">
                                                                    <span style="color: Red;">*</span> TO No.
                                                                </td>
                                                                <td align="center" style="width: 5%;">
                                                                    :
                                                                </td>
                                                                <td align="left" style="width: 60%;">
                                                                    <asp:TextBox ID="txtOrderno" runat="server" Enabled="false">N/A</asp:TextBox>
                                                                </td>
                                                            </tr>
                                                            <tr>
                                                                <td align="left" style="width: 35%;">
                                                                    Required By
                                                                </td>
                                                                <td align="center" style="width: 5%;">
                                                                    :
                                                                </td>
                                                                <td align="left" style="width: 60%;">
                                                                    <asp:TextBox ID="txtrequiredby" runat="server" Width="100px"></asp:TextBox>
                                                                    <asp:ImageButton ID="ImageButton2" runat="server" ImageUrl="~/images/Calendar.gif"
                                                                        OnClientClick="return false" return="false" />
                                                                    <cc1:CalendarExtender ID="CalendarExtender1" runat="server" Format="MM/dd/yyyy" PopupButtonID="ImageButton2"
                                                                        TargetControlID="txtrequiredby">
                                                                    </cc1:CalendarExtender>
                                                                </td>
                                                            </tr>
                                                            <tr>
                                                                <td align="left" style="width: 35%;">
                                                                    <span style="color: Red;">*</span> TO Status
                                                                </td>
                                                                <td align="center" style="width: 5%;">
                                                                    :
                                                                </td>
                                                                <td align="left" style="width: 60%;">
                                                                    New Order
                                                                </td>
                                                            </tr>
                                                        </table>
                                                    </td>
                                                </tr>
                                                <tr>
                                                    <td colspan="3" align="center">
                                                        <table width="100%">
                                                            <thead>
                                                                <tr style="background: #DDDDD7; border: 1px solid #DDDDD7; height: 25px; font-weight: bold;">
                                                                    <td align="center">
                                                                        <span style="color: Red;">*</span>Consignor Details
                                                                    </td>
                                                                    <td align="center">
                                                                        <span style="color: Red;">*</span>Consignee Details <asp:Label ID="lblstatetsnmessage" ForeColor="Red" runat="server"></asp:Label>
                                                                    </td>
                                                                    <td align="center">
                                                                        <span style="color: Red;">*</span>Billing Address
                                                                    </td>
                                                                </tr>
                                                            </thead>
                                                            <tbody>
                                                                <tr>
                                                                    <td align="center" style="width: 40%;">
                                                                        <table width="100%" style="height: 70px;">
                                                                            <tr>
                                                                                <td align="left" style="width: 30%">
                                                                                    <asp:DropDownList ID="ddlFromID" runat="server" Width="128px" AutoPostBack="true"
                                                                                        OnSelectedIndexChanged="ddlFromID_SelectedIndexChanged">
                                                                                        <asp:ListItem> -- Select From --</asp:ListItem>
                                                                                        <asp:ListItem Value="2">Warehouse</asp:ListItem>
                                                                                    </asp:DropDownList>
                                                                                </td>
                                                                                <td align="center" style="width: 5%">
                                                                                    :
                                                                                </td>
                                                                                <td align="left" style="width: 65%">
                                                                                    <table width="100%">
                                                                                        <tr>
                                                                                            <td align="left" style="width: 60%">
                                                                                                <asp:DropDownList ID="ddTware" runat="server" Width="158px" AutoPostBack="true" OnSelectedIndexChanged="ddTware_SelectedIndexChanged">
                                                                                                </asp:DropDownList>
                                                                                            </td>
                                                                                            <td align="center" style="width: 50%">
                                                                                                <asp:CheckBox ID="cform" runat="server" Checked="true" Text="F Form" />
                                                                                            </td>
                                                                                        </tr>
                                                                                    </table>
                                                                                </td>
                                                                            </tr>
                                                                            <tr>
                                                                                <td align="left" style="width: 30%">
                                                                                    Contact Person
                                                                                </td>
                                                                                <td align="center" style="width: 5%">
                                                                                    :
                                                                                </td>
                                                                                <td align="left" style="width: 65%">
                                                                                    <asp:Label ID="lblwarenameT" runat="server">N/A</asp:Label>
                                                                                </td>
                                                                            </tr>
                                                                            <tr>
                                                                                <td align="left" style="width: 30%">
                                                                                    Mobile
                                                                                </td>
                                                                                <td align="center" style="width: 5%">
                                                                                    :
                                                                                </td>
                                                                                <td align="left" style="width: 65%">
                                                                                    <asp:Label ID="lblwaremobileT" runat="server">N/A</asp:Label>
                                                                                </td>
                                                                            </tr>
                                                                            <tr>
                                                                                <td align="left" style="width: 30%">
                                                                                    Email Id
                                                                                </td>
                                                                                <td align="center" style="width: 5%">
                                                                                    :
                                                                                </td>
                                                                                <td align="left" style="width: 65%">
                                                                                    <asp:Label ID="lblwareemailT" runat="server">N/A</asp:Label>
                                                                                </td>
                                                                            </tr>
                                                                            <tr>
                                                                                <td align="left" style="width: 30%">
                                                                                    Address
                                                                                </td>
                                                                                <td align="center" style="width: 5%">
                                                                                    :
                                                                                </td>
                                                                                <td align="left" style="width: 65%">
                                                                                    <asp:Label ID="lblwareHaddressT" runat="server">N/A</asp:Label>
                                                                                </td>
                                                                            </tr>
                                                                        </table>
                                                                    </td>
                                                                    <td align="left" style="width: 30%;">
                                                                        <table width="100%" style="height: 70px;">
                                                                            <tr>
                                                                                <td align="left" style="width: 30%">
                                                                                    Warehouse
                                                                                </td>
                                                                                <td align="center" style="width: 5%">
                                                                                    :
                                                                                </td>
                                                                                <td align="left" style="width: 65%">
                                                                                    <table width="100%">
                                                                                        <tr>
                                                                                            <td align="left" style="width: 60%">
                                                                                                <asp:DropDownList ID="ddbranch" runat="server" AutoPostBack="true" Width="120px"
                                                                                                    OnSelectedIndexChanged="ddbranch_SelectedIndexChanged">
                                                                                                </asp:DropDownList>
                                                                                            </td>
                                                                                            <td align="center" style="width: 50%">
                                                                                            
                                                                                            </td>
                                                                                        </tr>
                                                                                    </table>
                                                                                </td>
                                                                            </tr>
                                                                            <tr>
                                                                                <td align="left" style="width: 30%">
                                                                                    Contact Person
                                                                                </td>
                                                                                <td align="center" style="width: 5%">
                                                                                    :
                                                                                </td>
                                                                                <td align="left" style="width: 65%">
                                                                                    <asp:Label ID="lblbaranchc" runat="server">N/A</asp:Label>
                                                                                </td>
                                                                            </tr>
                                                                            <tr>
                                                                                <td align="left" style="width: 30%">
                                                                                    Mobile
                                                                                </td>
                                                                                <td align="center" style="width: 5%">
                                                                                    :
                                                                                </td>
                                                                                <td align="left" style="width: 65%">
                                                                                    <asp:Label ID="lblbranchmobile" runat="server">N/A</asp:Label>
                                                                                </td>
                                                                            </tr>
                                                                            <tr>
                                                                                <td align="left" style="width: 30%">
                                                                                    Email Id
                                                                                </td>
                                                                                <td align="center" style="width: 5%">
                                                                                    :
                                                                                </td>
                                                                                <td align="left" style="width: 65%">
                                                                                    <asp:Label ID="lblbranchEmail" runat="server">N/A</asp:Label>
                                                                                </td>
                                                                            </tr>
                                                                            <tr>
                                                                                <td align="left" style="width: 30%">
                                                                                    Address
                                                                                </td>
                                                                                <td align="center" style="width: 5%">
                                                                                    :
                                                                                </td>
                                                                                <td align="left" style="width: 65%">
                                                                                    <asp:Label ID="lblbranchAddress" runat="server">N/A</asp:Label>
                                                                                </td>
                                                                            </tr>
                                                                        </table>
                                                                    </td>
                                                                    <td align="left" style="width: 20%;">
                                                                        <table width="100%" style="height: 100px;">
                                                                            <tr>
                                                                                <td align="left" style="width: 30%">
                                                                                    Address
                                                                                </td>
                                                                                <td align="center" style="width: 5%">
                                                                                    :
                                                                                </td>
                                                                                <td align="left" style="width: 65%">
                                                                                    <asp:Label ID="txtbillingaddress" runat="server" Height="50px"></asp:Label>
                                                                                </td>
                                                                            </tr>
                                                                        </table>
                                                                    </td>
                                                                </tr>
                                                            </tbody>
                                                        </table>
                                                    </td>
                                                </tr>
                                                <tr>
                                                    <td align="center" colspan="3">
                                                        <table width="100%">
                                                            <thead>
                                                                <tr style="background: #DDDDD7; border: 1px solid #DDDDD7; height: 25px; font-weight: bold;">
                                                                    <td colspan="4" align="left" style="width: 20%;">
                                                                        Select Product
                                                                    </td>
                                                                </tr>
                                                            </thead>
                                                            <tbody>
                                                                <tr>
                                                                    <td colspan="4" align="center">
                                                                        <asp:Label ID="Label1" runat="server" ForeColor="#C00000" EnableViewState="false"></asp:Label>
                                                                    </td>
                                                                </tr>
                                                                <tr>
                                                                    <td colspan="0" align="center" style="width: 8%;">
                                                                        <table width="100%">
                                                                            <tr>
                                                                                <td width=" 52%" align="right">
                                                                                    Category
                                                                                </td>
                                                                                <td width="4%">
                                                                                    :
                                                                                </td>
                                                                                <td width="51%" align="left">
                                                                                    <asp:DropDownList ID="ddcategory" runat="server" Width="94px" AutoPostBack="true"
                                                                                        OnSelectedIndexChanged="ddcategory_SelectedIndexChanged">
                                                                                    </asp:DropDownList>
                                                                                </td>
                                                                            </tr>
                                                                        </table>
                                                                    </td>
                                                                    <td align="left" style="width: 15%;">
                                                                        <table width="100%" style="">
                                                                            <tr>
                                                                                <td width="39%" align="right">
                                                                                    Product
                                                                                </td>
                                                                                <td width="4%">
                                                                                    :
                                                                                </td>
                                                                                <td width="58%" align="left">
                                                                                    <asp:DropDownList ID="ddproduct" runat="server" Width="158px" AutoPostBack="true"
                                                                                        OnSelectedIndexChanged="ddproduct_SelectedIndexChanged">
                                                                                    </asp:DropDownList>
                                                                                </td>
                                                                            </tr>
                                                                        </table>
                                                                    </td>
                                                                    <td align="center" style="width: 20%;">
                                                                        <table width="100%">
                                                                            <tr>
                                                                                <td width=" 52%" align="right">
                                                                                    Available Quantity
                                                                                </td>
                                                                                <td width="4%">
                                                                                    :
                                                                                </td>
                                                                                <td width="51%" align="left">
                                                                                    <asp:TextBox ID="txtavqty" onpaste="return false" ReadOnly="true" runat="server"
                                                                                        Width="94px"></asp:TextBox>
                                                                                </td>
                                                                            </tr>
                                                                        </table>
                                                                    </td>
                                                                </tr>
                                                                <tr>
                                                                    
                                                                    <td align="center">
                                                                        <table width="100%">
                                                                            <tr>
                                                                                <td width="48%" align="right">
                                                                                    Quantity
                                                                                </td>
                                                                                <td>
                                                                                    :
                                                                                </td>
                                                                                <td align="center">
                                                                                    <asp:TextBox ID="txtquantity" onpaste="return false" runat="server" Width="119px"></asp:TextBox>
                                                                                    <cc1:FilteredTextBoxExtender ID="FilteredTextBoxExtender4" runat="server" TargetControlID="txtquantity"
                                                                                        ValidChars="0123456789">
                                                                                    </cc1:FilteredTextBoxExtender>
                                                                                </td>
                                                                            </tr>
                                                                        </table>
                                                                    </td>
                                                                    <td align="left">
                                                                        <table width="100%">
                                                                            <tr>
                                                                                <td width="44%" align="right">
                                                                                    Unit Type
                                                                                </td>
                                                                                <td width="4%">
                                                                                    :
                                                                                </td>
                                                                                <td width="52%" align="left">
                                                                                    <asp:DropDownList ID="ddlunittype" runat="server" Width="158px" AutoPostBack="true">
                                                                                    </asp:DropDownList>
                                                                                </td>
                                                                            </tr>
                                                                        </table>
                                                                    </td>
                                                                    <td align="left">
                                                                        <table width="100%">
                                                                            <tr>
                                                                                <td align="center">
                                                                                    <asp:ImageButton ID="ImageButton3" runat="server" CssClass="button" ImageUrl="~/images/but_add.gif"
                                                                                        OnClick="ImageButton3_Click" />
                                                                                    &nbsp;
                                                                                </td>
                                                                            </tr>
                                                                        </table>
                                                                    </td>
                                                                </tr>
                                                            </tbody>
                                                        </table>
                                                    </td>
                                                </tr>
                                            </table>
                                        </td>
                                    </tr>
                                    <tr>
                                        <td align="center" colspan="3">
                                            <table id="tblStateGrid" runat="server" width="100%">
                                                <tr>
                                                    <td>
                                                      <asp:Repeater ID="StateGrid" runat="server" OnItemCommand="StateGrid_ItemCommand">
                                                            <HeaderTemplate>
                                                                <table id="tblDataTables" cellpadding="0" cellspacing="0" class="display format"
                                                                    style="width: 100%;">
                                                                    <thead>
                                                                        <tr>
                                                                            <th style="width: 30px">
                                                                                S.No.
                                                                            </th>
                                                                            <th style="width: 100px">
                                                                                Category
                                                                            </th>
                                                                            <%--<th style="width: 100px">
                                                                                Sub Category
                                                                            </th>--%>
                                                                            <th style="width: 100px">
                                                                                Product Name
                                                                            </th>
                                                                              <th style="width: 100px">
                                                                                Price
                                                                            </th>
                                                                            <th style="width: 100px">
                                                                                No.Of Qty
                                                                            </th>
                                                                          
                                                                            <th style="width: 100px">
                                                                                Unit
                                                                            </th>
                                                                            <th style="width: 100px">
                                                                                GST Rate
                                                                            </th>
                                                                            <th style="width: 100px">
                                                                                GST
                                                                            </th>
                                                                            <th style="width: 100px">
                                                                                Amount
                                                                            </th>
                                                                            <th align="center" style="width: 100px">
                                                                                ###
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
                                                                        <asp:Label ID="Lblstorename" runat="server" Text='<%# Eval("categoryname")%>'></asp:Label>
                                                                    </td>
                                                                   <%-- <td align="left" style="width: 100px">
                                                                        <asp:Label ID="Lblcntctprson" runat="server" Text='<%# Eval("scatname")%>'></asp:Label>
                                                                    </td>--%>
                                                                    <td align="left" style="width: 100px">
                                                                        <asp:Label ID="lblproductname" runat="server" Text='<%# Eval("Pname")%>'></asp:Label>
                                                                        <asp:Label ID="lblpid" runat="server" Visible="false" Text='<%# Eval("PID")%>'></asp:Label>
                                                                    </td>
                                                                    <td align="right" style="width: 50px">
                                                                        <asp:Label ID="lblMRP" runat="server" Text='<%# Eval("MRP","{0:f}") %>'></asp:Label>
                                                                    </td>
                                                                    <td align="right" style="width: 50px">
                                                                        <asp:Label ID="lblquantity" runat="server" Text='<%# Eval("Qty") %>'></asp:Label>
                                                                    </td>
                                                                    <td align="center" style="width: 100px">
                                                                        <asp:Label ID="lblunitid" runat="server" Visible="false" Text='<%# Eval("UID") %>'></asp:Label>
                                                                        <asp:Label ID="lblunit" runat="server" Text='<%# Eval("UnitType") %>'></asp:Label>
                                                                    </td>
                                                                    <td align="right" style="width: 50px">
                                                                        <asp:Label ID="lblTaxRate" runat="server" Text='<%# Eval("TAXRate","{0:f}") %>'></asp:Label>%
                                                                    </td>
                                                                    <td align="right" style="width: 50px">
                                                                        <asp:Label ID="lblTax" runat="server" Text='<%# Eval("TAX","{0:f}") %>'></asp:Label>
                                                                    </td>
                                                                    <td align="right" style="width: 50px">
                                                                        <asp:Label ID="lblrowMRP" runat="server" Text='<%# Eval("totalMRP","{0:f}") %>'></asp:Label>
                                                                    </td>
                                                                    <td align="center" style="width: 50px">
                                                                        <asp:ImageButton ID="DE1" runat="server" CommandArgument='<%# DataBinder.Eval(Container,"ItemIndex")%>'
                                                                            CommandName="Delete" ImageUrl="../Images/images.jpg" />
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
                                                        <table cellpadding="0" cellspacing="0" id="TABFOOTER" runat="server" visible="false" width="100%">
                                                            <tr class="footer">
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
                                                <tr>
                                                    <td style="height: 30px;">
                                                        <table id="FIELDSET1" runat="server" visible="false" style="width: 100%;">
                                                            <tr>
                                                                <td align="center" colspan="6">
                                                                    &nbsp;<asp:Label ID="lblMsg" Font-Size="12px" runat="server" ForeColor="#C00000"
                                                                        EnableViewState="false"></asp:Label>
                                                                </td>
                                                            </tr>
                                                             <tr>
                                                                <td colspan="6" align="right" style="padding-right:100px;">
                                                                    Transfer value of Products&nbsp;:&nbsp;<asp:Label ID="lnltransfervalues" Font-Size="12px"
                                                                        runat="server" style="font-weight: 700" >0.0</asp:Label>
                                                                </td>
                                                            </tr>
                                                            <tr>
                                                                <td align="center" colspan="6">
                                                                    <asp:ValidationSummary ID="ValidationSummary1" runat="server" ShowMessageBox="True"
                                                                        ShowSummary="False" ValidationGroup="g1" />
                                                                </td>
                                                            </tr>
                                                            <tr>
                                                                <td colspan="6" align="center" style="height: 25px;">
                                                                    <asp:HiddenField ID="HiddenField1" runat="server" />
                                                                    <asp:ImageButton ID="btnsubmit" runat="server" ImageUrl="~/images/but_submit.gif"
                                                                        OnClick="btnsubmit_Click" OnClientClick="return validate()" Text="Submit" Style="height: 17px" />
                                                                    &nbsp; &nbsp;
                                                                    <asp:ImageButton ID="btncancel1" runat="server" ImageUrl="~/images/but_cancel.gif"
                                                                        OnClick="btncancel1_Click" Text="Cancel" />
                                                                </td>
                                                            </tr>
                                                        </table>
                                                    </td>
                                                </tr>
                                                <tr>
                                                    <td style="height: 30px;">
                                                        <table id="Table2" runat="server" style="width: 100%;">
                                                            <tr>
                                                                <td align="right" style="padding-right: 40px;">
                                                                      <button id="btCreate21" type="button" value="Create" class="btn btn-sm btn-danger" onclick="Exportexcel();" style="padding: 2px 2px!important;width: 93px;font-size: 11px;color: #fff;background: #009504;">Export to Excel</button>
                                           
                                                                </td>
                                                            </tr>
                                                            <tr>
                                                                <td align="center">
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
                                                                                            TO Date
                                                                                        </th>
                                                                                        <th style="width: 100px">
                                                                                            Expected Date
                                                                                        </th>
                                                                                      
                                                                                        <th style="width: 100px">
                                                                                             From
                                                                                        </th>
                                                                                        <th style="width: 100px">
                                                                                             To
                                                                                        </th>
                                                                                       
                                                                                        <th style="width: 50px">
                                                                                            No. of ITEM
                                                                                        </th>
                                                                                        <th style="width: 100px">
                                                                                            No. of Quantity
                                                                                        </th>
                                                                                        <th style="width: 100px">
                                                                                            Status
                                                                                        </th>
                                                                                        <th style="width: 100px">
                                                                                            Invoice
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
                                                                                 
                                                                                    <asp:Label ID="Label3" runat="server"  Text='<%#Eval("PONumber") %>'></asp:Label>
                                                                                </td>
                                                                                 <td align="left" style="width: 100px">
                                                                                  <asp:Label ID="lblconfirmdate" runat="server" Text='<%# Eval("poGenerateddate","{0:dd/MM/yyyy}")%>'></asp:Label>
                                                                                   
                                                                                </td>
                                                                                <td align="left" style="width: 100px">
                                                                                   <asp:Label ID="lblorderdate" runat="server" Text='<%# Eval("POdate","{0:dd/MM/yyyy}")%>'></asp:Label>
                                                                                </td>
                                                                                
                                                                                <td align="left" style="width: 100px">
                                                                                    <asp:Label ID="lbltransferfrom" runat="server" Text='<%# Eval("warehousename")%>'></asp:Label>
                                                                                    <asp:Label ID="lblpostatus" runat="server" Visible="false" Text='<%#Eval("postatus") %>'></asp:Label>
                                                                                </td>
                                                                                <td align="left" style="width: 100px">
                                                                                    <asp:Label ID="lblrequistioner" runat="server" Text='<%# Eval("branchname")%>'></asp:Label>
                                                                                    <asp:Label ID="lblpoid" runat="server" Visible="false" Text='<%#Eval("poid") %>'></asp:Label>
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
                                                                                <td align="right" style="width: 100px">
                                                                                        <a id="grdAnchor" href="getInvoice.aspx?id=<%#Eval("poid") %>" target="_blank" rel="gb_page_center[900,300]">
                                                                                        <asp:Label ID="lblinvoiceno" runat="server" Font-Bold="false" Text="Getinvoice"
                                                                                            ForeColor="Blue"></asp:Label>
                                                                                    </a>
                                       
                                                                                </td>
                                                                                <td align="center" style="width: 100px">
                                                                                    <asp:HyperLink ID="hyp" runat="server" NavigateUrl='<%# Eval("poid","GeneratetoWhdetails.aspx?id={0}") %>'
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
                                                                                <asp:TemplateField HeaderText="Branch Name ">
                                                                                    <ItemTemplate>
                                                                                        <asp:Label ID="lbldistid" runat="server" Text='<%# Eval("branchname")%>'></asp:Label>
                                                                                    </ItemTemplate>
                                                                                </asp:TemplateField>
                                                                                <asp:TemplateField HeaderText="Order Date">
                                                                                    <ItemTemplate>
                                                                                        <asp:Label ID="lblorderdate" runat="server" Text='<%# Eval("POdate","{0:dd/MM/yyyy}")%>'></asp:Label>
                                                                                    </ItemTemplate>
                                                                                </asp:TemplateField>
                                                                                <asp:TemplateField HeaderText="Confirmed Date">
                                                                                    <ItemTemplate>
                                                                                        <asp:Label ID="lblconfirmdate" runat="server" Text='<%# Eval("POdate","{0:dd/MM/yyyy}")%>'></asp:Label>
                                                                                    </ItemTemplate>
                                                                                </asp:TemplateField>
                                                                                <asp:TemplateField HeaderText="Quantity">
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
                            </ContentTemplate>
                        </asp:UpdatePanel>
                    </td>
                </tr>
            </table>
        </div>
    </div>
</asp:Content>

