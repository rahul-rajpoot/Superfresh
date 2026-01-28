<%@ Page Title="" Language="C#" MasterPageFile="~/SP/dynamicBF.master" AutoEventWireup="true"
    CodeFile="RequestOrderPDP.aspx.cs" Inherits="BO_RequestOrderPDP" %>

<%@ Register Assembly="AjaxControlToolkit" Namespace="AjaxControlToolkit" TagPrefix="cc1" %>
<asp:Content ID="Content1" ContentPlaceHolderID="ContentPlaceHolder1" runat="Server">
    <script type="text/javascript" src="http://ajax.googleapis.com/ajax/libs/jqueryui/1.8.1/jquery-ui.min.js"></script>
    <style>
        .ajax__calendar_container{
            z-index:100;
        }
    </style>
    <script type="text/javascript">
        function selectAll(involker) {
            var inputElements = document.getElementsByTagName('input');
            for (var i = 0; i < inputElements.length; i++) {
                var myElement = inputElements[i];
                if (myElement.type === "checkbox") {
                    myElement.checked = involker.checked;
                }
            }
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
                                null, null,
                               null,
                                 null,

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
    </style>
   
    <div class="content_pane_top">
        <div class="content_pane_top_right">
            <div class="content_pane_mid">
                <div class="content_pane_top_head">
                </div>
                <div class="content_pane_top_status">
                    Request Order
                </div>
                <div class="content_pane_top_sep">
                </div>
            </div>
        </div>
    </div>
    <div class="content_pane_cont" id="contentPane" runat="server">
        <div align="center" style="width: 100%">
            <table border="0" cellpadding="0" cellspacing="0" width="100%" style="font-size: 11px;">
                <tr>
                    <td align="center" style="height: 25px;">
                        <asp:UpdateProgress ID="UpdateProgress1" runat="server" AssociatedUpdatePanelID="UpdatePanel1">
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
                                <table border="0" cellpadding="0" cellspacing="0" width="100%" style="text-align: center;">
                                    <tr>
                                        <td align="center">
                                            <table id="Table3" runat="server" class="table_pdp" style="width: 95%;">
                                                <tr style="height: 35px;">
                                                    <td style="border: 1px solid #389Bc5; width: 10%;" align="center">
                                                        <span id="Span1" style="font-weight: bold; vertical-align: middle;">Next Order Status</span>
                                                    </td>
                                                    <td align="right" style="padding-right: 15px; width: 10%">
                                                        <b>Filter Citeria &nbsp;: &nbsp;</b>
                                                    </td>
                                                    <td align="left" style="padding-right: 15px; width: 45%">
                                                        <asp:RadioButtonList ID="radioNextOrderStatus" runat="server" CellPadding="0" AutoPostBack="true"
                                                            CellSpacing="0" RepeatDirection="Horizontal" OnSelectedIndexChanged="radioNextOrderStatus_SelectedIndexChanged">
                                                            <asp:ListItem Value="MYPRODUCTLIST">My Product List</asp:ListItem>
                                                            <asp:ListItem Value="RLCROSS">Re-Order Level Crossed</asp:ListItem>
                                                            <asp:ListItem Value="MLCROSS">Min. Level Crossed</asp:ListItem>
                                                            <asp:ListItem Value="SAMEASPREVIOUS">Same as Previous Order</asp:ListItem>
                                                        </asp:RadioButtonList>
                                                    </td>
                                                    <td align="left" id="tdshow" runat="server" visible="true" style="width: 15%">
                                                        <asp:DropDownList ID="ddlrequestOrderList" runat="server" Width="120px" Font-Size="9px">
                                                        </asp:DropDownList>
                                                    </td>
                                                    <td align="center" style="padding-right: 15px; width: 10%;">
                                                        <span id="Span2" style="font-weight: bold; vertical-align: middle;">
                                                            <asp:ImageButton ID="searchbt" runat="server" ImageUrl="~/images/but_search.gif"
                                                                OnClick="searchbt_Click" />
                                                        </span>
                                                    </td>
                                                    <td align="center" style="padding-right: 15px; width: 10%;">
                                                        <span id="Span3" style="font-weight: bold; vertical-align: middle;">
                                                            <asp:ImageButton ID="imageexcel" Style="margin-left: 50px;" runat="server" ImageUrl="~/images/Excel-32-d.gif"
                                                                ToolTip="Export To Excel" OnClick="imageexcel_Click" /></span>
                                                    </td>
                                                </tr>
                                            </table>
                                            <table id="Table1" runat="server" class="infoTable" visible="false" style="width: 100%;
                                                box-shadow: inset 0px 0px 8px #90B6D8; border-radius: 10px; display: none;">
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
                                                    </td>
                                                </tr>
                                                <tr>
                                                    <td align="center" colspan="3">
                                                        <table width="100%" cellpadding="0" cellspacing="0">
                                                            <tbody>
                                                                <tr>
                                                                    <td colspan="4" align="center">
                                                                        <asp:HiddenField ID="hffrom" runat="server" Value="90" />
                                                                        <asp:Label ID="Label1" runat="server" ForeColor="#C00000" EnableViewState="false"></asp:Label>
                                                                    </td>
                                                                </tr>
                                                                <tr>
                                                                    <td colspan="4">
                                                                    </td>
                                                                </tr>
                                                                <tr>
                                                                    <td colspan="4" align="center" style="text-align: left">
                                                                    </td>
                                                                </tr>
                                                            </tbody>
                                                        </table>
                                                    </td>
                                                </tr>
                                            </table>
                                            <br />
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
                                                                            <th style="width: 200px">
                                                                                Product Name (SKU NO.)
                                                                            </th>
                                                                            <th style="width: 50px">
                                                                                MRP
                                                                            </th>
                                                                            <th style="width: 50px">
                                                                                OP
                                                                            </th>
                                                                            <th style="width: 50px">
                                                                                DP
                                                                            </th>
                                                                           <%-- <th style="width: 100px">
                                                                                Delivery Commission  
                                                                            </th>--%>
                                                                            <th style="width: 100px; display:none">
                                                                                STP P
                                                                            </th>
                                                                            <th style="width: 100px">
                                                                                Min.Qty.
                                                                            </th>
                                                                            <th style="width: 100px">
                                                                                Re-Order level
                                                                            </th>
                                                                            <th style="width: 100px">
                                                                                Max. Qty.
                                                                            </th>
                                                                            <th style="width: 100px">
                                                                                Avrg. Qty.
                                                                            </th>
                                                                            <th style="width: 100px">
                                                                                Quantity In Stock
                                                                            </th>
                                                                            <th style="width: 100px">
                                                                                Require Qty.
                                                                            </th>
                                                                            <th style="width: 100px">
                                                                                Amount
                                                                            </th>
                                                                            <th align="center" style="width: 50px">
                                                                                <asp:CheckBox ID="chkAll" onClick="javascript: return selectAll(this); " Text="All"
                                                                                    runat="server" />
                                                                            </th>
                                                                            <th align="center" style="width: 50px">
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
                                                                        <asp:Label ID="lblproductname" runat="server" Text='<%# Eval("Pname")%>'></asp:Label>
                                                                        (<asp:Label ID="lblsKuno" runat="server" Text='<%# Eval("Pcode")%>'></asp:Label>)
                                                                        <asp:Label ID="lblpid" runat="server" Visible="false" Text='<%# Eval("PID")%>'></asp:Label>
                                                                    </td>
                                                                    <td align="right" style="width: 50px">
                                                                        <asp:Label ID="lblMRP" runat="server" Text='<%# Eval("MRP","{0:f}") %>'></asp:Label>
                                                                    </td>
                                                                    <td align="right" style="width: 50px">
                                                                        <asp:Label ID="lbloffer" runat="server" Text='<%# Eval("OfferPrice","{0:f}") %>'></asp:Label>
                                                                    </td>
                                                                    <td align="right" style="width: 50px">
                                                                        <asp:Label ID="lbldp" runat="server" Text='<%# Eval("DP","{0:f}") %>'></asp:Label>
                                                                    </td>
                                                                   <%-- <td align="right" style="width: 50px">
                                                                        <asp:Label ID="lblmargin" runat="server" Visible="false" Text='<%# Eval("dcommission","{0:f}") %>'></asp:Label>
                                                                        <asp:Label ID="lblmarginamount" runat="server" Text='<%# Eval("MARGINAmount","{0:f}") %>'
                                                                            Visible="false"></asp:Label>
                                                                    </td>--%>
                                                                    <td align="right" style="width: 50px; display:none">
                                                                       <asp:Label ID="lblmargin" runat="server" Visible="false" Text='<%# Eval("dcommission","{0:f}") %>'></asp:Label>
                                                                        <asp:Label ID="lblmarginamount" runat="server" Text='<%# Eval("MARGINAmount","{0:f}") %>'
                                                                            Visible="false"></asp:Label>
                                                                        <asp:Label ID="lblfp" runat="server" Text='<%# Eval("FP","{0:f}") %>'></asp:Label>
                                                                    </td>
                                                                    <td align="right" style="width: 50px">
                                                                        <asp:Label ID="lblminqty" runat="server" Text='<%# Eval("PDP_Min_QTY") %>'></asp:Label>
                                                                    </td>
                                                                    <td align="right" style="width: 50px">
                                                                        <asp:Label ID="lblreorderlevel" runat="server" Text='<%# Eval("PDP_Reorder_qty") %>'></asp:Label>
                                                                    </td>
                                                                    <td align="right" style="width: 50px">
                                                                        <asp:Label ID="lblMaxqty" runat="server" Text='<%# Eval("PDP_Max_QTY") %>'></asp:Label>
                                                                    </td>
                                                                    <td align="right" style="width: 50px">
                                                                        <asp:Label ID="lblavergqty" runat="server" Text='<%# Eval("PDP_Avr_QTY") %>'></asp:Label>
                                                                    </td>
                                                                    <td align="right" style="width: 50px">
                                                                        <asp:Label ID="lblQS" runat="server" Text='<%# Eval("QuantityInStock") %>'></asp:Label>
                                                                    </td>
                                                                    <td align="right" style="width: 50px">
                                                                        <asp:TextBox ID="txtquantity" runat="server" Width="50px" AutoPostBack="true" Text='<%# Eval("requestQTY") %>'
                                                                            OnTextChanged="txtquantity_TextChanged1"></asp:TextBox>
                                                                        <cc1:FilteredTextBoxExtender ID="FilteredTextBoxExtender2" TargetControlID="txtquantity"
                                                                            FilterType="Numbers" runat="server">
                                                                        </cc1:FilteredTextBoxExtender>
                                                                    </td>
                                                                    <td align="right" style="width: 50px">
                                                                        <asp:Label ID="lbltotalfranchissAmount" runat="server">0</asp:Label>
                                                                    </td>
                                                                    <td align="center" style="width: 50px">
                                                                        <asp:CheckBox ID="checkrow" runat="server" />
                                                                    </td>
                                                                    <td align="center" style="width: 50px">
                                                                        <asp:ImageButton ID="DE1" runat="server" CommandArgument='<%# DataBinder.Eval(Container,"ItemIndex")%>'
                                                                            CommandName="Delete" ImageUrl="../image/cancel.png" />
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
                                                        <table cellpadding="0" cellspacing="0" id="TABFOOTER" runat="server" visible="false"
                                                            width="100%">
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
                                                            </tr>
                                                        </table>
                                                    </td>
                                                </tr>
                                                <tr>
                                                    <td align="center">
                                                        &nbsp;<asp:Label ID="lblMsg" Font-Size="12px" runat="server" ForeColor="#C00000"
                                                            EnableViewState="false"></asp:Label>
                                                    </td>
                                                </tr>
                                                <tr>
                                                    <td style="height: 30px;">
                                                        <table id="FIELDSET1" runat="server" style="width: 100%;">
                                                            <tr>
                                                                <td colspan="6" align="right" style="padding-right: 100px; ">
                                                                    Total MRP&nbsp;:&nbsp;<asp:Label ID="lbltotalMRP" Font-Size="12px" runat="server"
                                                                        Style="font-weight: 700">0.0</asp:Label>
                                                                </td>
                                                            </tr>
                                                            <tr>
                                                                <td colspan="6" align="right" style="padding-right: 100px; ">
                                                                    Total Price&nbsp;:&nbsp;<asp:Label ID="lbltotalmargin" Font-Size="12px" runat="server"
                                                                        Style="font-weight: 700">0.0</asp:Label>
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
                                                                    <asp:ImageButton ID="btnsubmit" runat="server" ImageUrl="~/images/but_generate_new_order.GIF"
                                                                        OnClick="btnsubmit_Click" Style="height: 17px" />
                                                                    &nbsp; &nbsp;
                                                                    <asp:ImageButton ID="btncancel1" runat="server" ImageUrl="~/images/but_cancel.gif"
                                                                        OnClick="btncancel1_Click" Text="Cancel" Style="height: 17px" />
                                                                </td>
                                                            </tr>
                                                        </table>
                                                    </td>
                                                </tr>
                                              
                                                        </table>
                                                        <table>
                                                            <tr>
                                                                <td>
                                                                    <div id="r" runat="server" visible="false">
                                                                        <asp:GridView ID="gridview" runat="server" AutoGenerateColumns="false">
                                                                            <Columns>
                                                                                <asp:TemplateField HeaderText="S.NO.">
                                                                                    <ItemTemplate>
                                                                                        <asp:Label ID="lblsno" runat="server" Text="<%# Container.DataItemIndex+1 %>"></asp:Label>
                                                                                    </ItemTemplate>
                                                                                </asp:TemplateField>
                                                                                <asp:TemplateField HeaderText=" Product Name (SKU NO.)">
                                                                                    <ItemTemplate>
                                                                                        <asp:Label ID="h" runat="server" Text='<%# Eval("Pname")%>'></asp:Label>
                                                                                        (<asp:Label ID="lblsKuno" runat="server" Text='<%# Eval("Pcode")%>'></asp:Label>)
                                                                                        <asp:Label ID="lblpid" runat="server" Visible="false" Text='<%# Eval("PID")%>'></asp:Label>
                                                                                    </ItemTemplate>
                                                                                </asp:TemplateField>
                                                                                <asp:TemplateField HeaderText="MRP">
                                                                                    <ItemTemplate>
                                                                                        <asp:Label ID="lblMRP" runat="server" Text='<%# Eval("MRP","{0:f}") %>'></asp:Label>
                                                                                    </ItemTemplate>
                                                                                </asp:TemplateField>
                                                                                <asp:TemplateField HeaderText="OP">
                                                                                    <ItemTemplate>
                                                                                        <asp:Label ID="lbloffer" runat="server" Text='<%# Eval("OfferPrice","{0:f}") %>'></asp:Label>
                                                                                    </ItemTemplate>
                                                                                </asp:TemplateField>
                                                                                <asp:TemplateField HeaderText="DP">
                                                                                    <ItemTemplate>
                                                                                        <asp:Label ID="lbldp" runat="server" Text='<%# Eval("DP","{0:f}") %>'></asp:Label>
                                                                                    </ItemTemplate>
                                                                                </asp:TemplateField>
                                                                                <asp:TemplateField HeaderText="Margin">
                                                                                    <ItemTemplate>
                                                                                        <asp:Label ID="lblmargin" runat="server" Text='<%# Eval("DMARGIN","{0:f}") %>'></asp:Label>%
                                                                                        <asp:Label ID="lblmarginamount" runat="server" Text='<%# Eval("MARGINAmount","{0:f}") %>'
                                                                                            Visible="false"></asp:Label>
                                                                                    </ItemTemplate>
                                                                                </asp:TemplateField>
                                                                                <asp:TemplateField HeaderText="FB">
                                                                                    <ItemTemplate>
                                                                                        <asp:Label ID="lblfp" runat="server" Text='<%# Eval("FP","{0:f}") %>'></asp:Label>
                                                                                    </ItemTemplate>
                                                                                </asp:TemplateField>
                                                                                <asp:TemplateField HeaderText="Min.QTY">
                                                                                    <ItemTemplate>
                                                                                        <asp:Label ID="lblminqty" runat="server" Text='<%# Eval("PDP_Min_QTY") %>'></asp:Label>
                                                                                    </ItemTemplate>
                                                                                </asp:TemplateField>
                                                                                <asp:TemplateField HeaderText="Reorder QTY">
                                                                                    <ItemTemplate>
                                                                                        <asp:Label ID="lblreorderlevel" runat="server" Text='<%# Eval("PDP_Reorder_qty") %>'></asp:Label>
                                                                                    </ItemTemplate>
                                                                                </asp:TemplateField>
                                                                                <asp:TemplateField HeaderText="Max.QTy">
                                                                                    <ItemTemplate>
                                                                                        <asp:Label ID="lblMaxqty" runat="server" Text='<%# Eval("PDP_Max_QTY") %>'></asp:Label>
                                                                                    </ItemTemplate>
                                                                                </asp:TemplateField>
                                                                                <asp:TemplateField HeaderText="Avg.QTY">
                                                                                    <ItemTemplate>
                                                                                        <asp:Label ID="lblavergqty" runat="server" Text='<%# Eval("PDP_Avr_QTY") %>'></asp:Label>
                                                                                    </ItemTemplate>
                                                                                </asp:TemplateField>
                                                                                <asp:TemplateField HeaderText="Quantity In Stock">
                                                                                    <ItemTemplate>
                                                                                        <asp:Label ID="lblQS" runat="server" Text='<%# Eval("QuantityInStock") %>'></asp:Label>
                                                                                    </ItemTemplate>
                                                                                </asp:TemplateField>
                                                                                <asp:TemplateField HeaderText="Require QTY">
                                                                                    <ItemTemplate>
                                                                                        <asp:Label ID="lblrequestQTY" runat="server" Text='<%# Eval("requestQTY") %>'></asp:Label>
                                                                                    </ItemTemplate>
                                                                                </asp:TemplateField>
                                                                            </Columns>
                                                                        </asp:GridView>
                                                                        l</div>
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
        <div class="content_pane_cont" id="contentPane2" runat="server">
        <div align="center" style="width: 100%">
            <table border="0" cellpadding="0" cellspacing="0" width="100%" style="font-size: 11px;">
                
                <tr>
                    <td align="center">
                      
                                <table border="0" cellpadding="0" cellspacing="0" width="100%" style="text-align: center;">
                                    <tr>
                                        <td align="left" style="padding-left: 25px; height: 15px;">
                                            <asp:ImageButton ID="tbcreate" runat="server" CssClass="button" Visible="false" ImageUrl="~/images/create.gif"
                                                OnClick="tbcreate_Click" />
                                        </td>
                                    </tr>
                                    <tr>
                                     
                                        <td align="center" style="padding-left: 25px;">
                                            <table id="Table4" runat="server" class="table_pdp" style="width: 100%;">
                                                <tr style="height: 35px;">
                                                    <td style="border: 1px solid #389Bc5; width: 10%;" align="center">
                                                        
                                                        <asp:Button ID="Button2" runat="server" OnClick="Button2_Click" Text="Generate RO" />
                                                    </td>
                                                    <td align="left" style="padding-right: 15px; width: 30%">
                                                        <asp:RadioButtonList ID="radioRequestTYpe" runat="server" CellPadding="2" CellSpacing="2"
                                                            RepeatDirection="Horizontal">
                                                            <asp:ListItem Value="4" Selected="True">STOCK Point</asp:ListItem>
                                                          <%--  <asp:ListItem Value="1">PDP (F)</asp:ListItem>--%>
                                                            <%--<asp:ListItem Selected="True" Value="3">ALL</asp:ListItem>--%>
                                                        </asp:RadioButtonList>
                                                    </td>
                                                    <td align="right" style="padding-right: 15px; width: 15%">
                                                        <asp:TextBox ID="txtfromdate" runat="server" Font-Size="10px" Width="80px"></asp:TextBox>
                                                        <asp:ImageButton ID="ImageButton1" runat="server" ImageUrl="~/images/Calendar.gif"
                                                            OnClientClick="return false" return="false" />
                                                        <cc1:CalendarExtender ID="CalendarExtender21" runat="server" Format="dd/MM/yyyy"
                                                            PopupButtonID="ImageButton1" PopupPosition="BottomLeft" TargetControlID="txtfromdate">
                                                        </cc1:CalendarExtender>
                                                    </td>
                                                    <td style="width: 18%;" align="center">
                                                        <asp:TextBox ID="txttodate" runat="server" Font-Size="10px" Width="80px"></asp:TextBox>
                                                        <asp:ImageButton ID="ImageButton4" runat="server" ImageUrl="~/images/Calendar.gif"
                                                            OnClientClick="return false" return="false" />
                                                        <cc1:CalendarExtender ID="CalendarExtender22" runat="server" Format="dd/MM/yyyy"
                                                            PopupButtonID="ImageButton4" TargetControlID="txttodate" PopupPosition="BottomLeft">
                                                        </cc1:CalendarExtender>
                                                    </td>
                                                    <td align="center" style="padding-right: 15px; width: 10%;">
                                                        <span id="Span2" style="font-weight: bold; vertical-align: middle;">
                                                            <asp:ImageButton ID="ImageButton2" runat="server" ImageUrl="~/images/but_search.gif"
                                                                OnClick="searchbt_Click1" />
                                                        </span>
                                                    </td>
                                                    <td align="center" style="padding-right: 15px; width: 10%;">
                                                        <asp:ImageButton ID="ImageButton3" runat="server" ImageUrl="~/images/Excel-32-d.gif"
                                                            OnClick="imageexcel_Click" Style="margin-left: 50px;" ToolTip="Export To Excel" />
                                                    </td>
                                                </tr>
                                            </table>
                                            <asp:Label ID="Label2" Font-Size="12px" runat="server" ForeColor="#C00000" EnableViewState="false"></asp:Label>
                                        </td>
                                    </tr>
                                    <tr>
                                        <td>
                                            <br />
                                        </td>
                                    </tr>
                                     <tr>
                                                    <td style="height: 30px;">
                                                        <table id="Table2" runat="server" style="width: 100%;">
                                                            <tr>
                                                                <td align="center">
                                                                    <asp:Repeater ID="repeter1" runat="server">
                                                                        <HeaderTemplate>
                                                                            <table id="tblDataTables" cellpadding="0" cellspacing="0" class="display format"
                                                                                style="width: 100%;">
                                                                                <thead>
                                                                                    <tr>
                                                                                        <th style="width: 30px">
                                                                                            S.No.
                                                                                        </th>
                                                                                        <th style="width: 100px">
                                                                                            RO No.
                                                                                        </th>
                                                                                        <th style="width: 100px">
                                                                                            RO Date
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
                                                                                        <th align="center" style="width: 100px; display:none">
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
                                                                                    <asp:Label ID="Label3" runat="server" Text='<%#Eval("PONumber") %>'></asp:Label>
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
                                                                                <td align="center" style="width: 100px; display:none">
                                                                                    <asp:HyperLink ID="hyp" runat="server" NavigateUrl='<%# Eval("poid","ROPlaceOrder.aspx?id={0}") %>'
                                                                                        Text="Details"></asp:HyperLink>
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
                        
                    </td>
                </tr>
            </table>
        </div>
    </div>
</asp:Content>
