<%@ Page Title="" Language="C#" MasterPageFile="~/WH/WHdynamic.master" AutoEventWireup="true"
    CodeFile="CreateMDSSWI.aspx.cs" Inherits="LOC_CreateMDSSWI" %>

<%@ Register Assembly="AjaxControlToolkit" Namespace="AjaxControlToolkit" TagPrefix="cc1" %>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="Server">
    <script type="text/javascript">
        function SetContextKey2() {
            $find('<%=AutoCompleteExtender4.ClientID%>').set_contextKey($get("<%=ddTware.ClientID %>").value);
        }
        function SetContextKey() {
            $find('<%=AutoCompleteExtender1.ClientID%>').set_contextKey($get("<%=ddTware.ClientID %>").value);
        }
        function SetContextKey3() {
            $find('<%=AutoCompleteExtender3.ClientID%>').set_contextKey($get("<%=ddTware.ClientID %>").value);
        }
    </script>
    <!--- PAGE SPECIFIC SCRIPTS ENDS -->

    <style type="text/css">
        .leftspace {
            padding-left: 17px;
        }

        .rightspace {
            padding-right: 17px;
        }
    </style>
    <style type="text/css">
        .completionList {
            border: solid 1px Gray;
            margin: 0px;
            padding: 3px; /*height: 120px;*/
            overflow: auto;
            font-size: 12px;
            background-color: #FFFFFF;
            font-family: Verdana;
        }

        .listItem {
            color: #191919;
        }

        .itemHighlighted {
            background-color: #ADD6FF;
        }

        .btn-success {
            background: #87bb33;
        }

        .mail-btn .btn-group > .btn + .btn {
            margin-left: 0;
        }

        .ajax__calendar_container {
            z-index: 1000;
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
                    { "bSortable": false },
                    { "bSortable": false },
                    { "bSortable": false },
                    { "bSortable": false },
                    { "bSortable": false },
                    { "bSortable": false },
                    { "bSortable": false },
                    { "bSortable": false },
                                  { "bSortable": false },
                                   { "bSortable": false },
                ]
            });
        });

    </script>

    <!-- BEGIN PAGE -->

    <!-- BEGIN PAGE HEADER-->
    <div class="content_pane_top">
        <div class="content_pane_top_right">
            <div class="content_pane_mid">
                <div class="content_pane_top_head">
                </div>
                <div class="content_pane_top_status">
                   Bill To C & F
                </div>
                <div class="content_pane_top_sep">
                </div>
            </div>
        </div>
    </div>
    <div class="content_pane_cont" id="contentPane">
         <div align="center" style="width: 100%">
                                <style type="text/css">
                                    .tableHeading {
                                        background-image: url("../../images/bullet.gif");
                                        background-repeat: no-repeat;
                                        background-position: left;
                                        font-family: Verdana;
                                        font-size: 11px;
                                        text-align: left;
                                        height: 12px;
                                        border-bottom: 1px solid #0099CC;
                                        vertical-align: middle;
                                        color: Black;
                                        font-weight: Bold;
                                        word-spacing: 2px;
                                    }

                                    .table {
                                        box-shadow: inset 0px 0px 8px #90B6D8;
                                        border: 0px solid #0099CC;
                                        font-family: Verdana;
                                        font-size: 10px;
                                        color: Black;
                                    }

                                    .button {
                                        background-image: url('../Images/but_add.gif');
                                        cursor: pointer;
                                    }

                                    .buttoncancel {
                                        background-image: url('../Images/but_cancel.gif');
                                        cursor: pointer;
                                    }

                                    .buttonsale {
                                        background-image: url('../Images/but_submit1.gif');
                                        cursor: pointer;
                                    }

                                    .buttonprint {
                                        background-image: url('../Images/buts_print.gif');
                                        cursor: pointer;
                                    }

                                    .tbody {
                                        border-color: White;
                                    }
                                </style>
                                <style type="text/css">
                                    .completionList {
                                        border: solid 1px Gray;
                                        margin: 0px;
                                        padding: 3px;
                                        height: 120px;
                                        overflow: auto;
                                        font-size: 10px;
                                        background-color: #FFFFFF;
                                    }

                                    .listItem {
                                        color: #191919;
                                    }

                                    .itemHighlighted {
                                        background-color: #ADD6FF;
                                    }

                                    .style1 {
                                        color: red;
                                    }


                                    label {
                                        display: inline-block;
                                        margin-bottom: 5px;
                                        padding: 0 10px 10px 10px;
                                    }

                                    .style2 {
                                        width: 30%;
                                    }
                                </style>
                                <%--<asp:UpdatePanel ID="UpdatePanel1" runat="server">
                                    <ContentTemplate>--%>
                                        <table width="100%">
                                            <tr>
                                                <td >
                                                    <table width="98%">
                                                        <tr>
                                                            <td align="center" style="width:50%">
                                                                <table width="100%">
                                                                  <tr>
                                                                        <td  align="center" colspan="3" class="style2">
                                                                               <span style="color: Red;">*</span>Consignor Details
                                                                        </td>
                                                                        
                                                                    </tr>
                                                                    <tr>
                                                                        <td align="right" class="style2">
                                                                            Warehouse<span class="style1">*</span>
                                                                        </td>
                                                                        <td align="right" style="width: 2%">
                                                                            :
                                                                        </td>
                                                                        <td style="width: 70%" align="left">
                                                                            <asp:DropDownList ID="ddTware" runat="server" AutoPostBack="true" Font-Size="10px"
                                                                                Width="200px" OnSelectedIndexChanged="ddTware_SelectedIndexChanged">
                                                                            </asp:DropDownList>
                                                                        </td>
                                                                    </tr>
                                                                    <tr>
                                                                        <td align="right" class="style2">
                                                                            Contact Person
                                                                        </td>
                                                                        <td align="right" style="width: 2%">
                                                                            :
                                                                        </td>
                                                                        <td style="width: 70%" align="left">
                                                                            <asp:Label ID="lblcontactFP" runat="server">CP</asp:Label>
                                                                        </td>
                                                                    </tr>
                                                                    <tr>
                                                                        <td align="right" class="style2">
                                                                            Mobile No.
                                                                        </td>
                                                                        <td align="right" style="width: 2%">
                                                                            :
                                                                        </td>
                                                                        <td style="width: 70%" align="left">
                                                                            <asp:Label ID="lblmobileF" runat="server">Mobile</asp:Label>
                                                                        </td>
                                                                    </tr>
                                                                    <tr>
                                                                        <td align="right" class="style2">
                                                                            Address
                                                                        </td>
                                                                        <td align="right" style="width: 2%">
                                                                            :
                                                                        </td>
                                                                        <td style="width: 70%" align="left">
                                                                            <asp:Label ID="lblFAddress" runat="server">CP</asp:Label>
                                                                        </td>
                                                                    </tr>
                                                                    <tr>
                                                                        <td align="right" class="style2">
                                                                        </td>
                                                                        <td align="right" style="width: 2%">
                                                                            &nbsp;
                                                                        </td>
                                                                        <td style="width: 70%" align="left">
                                                                        </td>
                                                                    </tr>
                                                                </table>
                                                            </td>
                                                            <td align="center" style="height: 30px; padding-right: 10px; width:50%;">
                                                                <table width="100%">
                                                                 <tr>
                                                                        <td  align="center" colspan="3" class="style2">
                                                                              <span style="color: Red;">*</span>Consignee Details<asp:Label ID="lblstatetsnmessage" ForeColor="Red" enableViewState="false" runat="server"></asp:Label>
                                                                        </td>
                                                                        
                                                                    </tr>
                                                                    <tr>
                                                                        <td style="width: 30%" align="right">
                                                                           C & F<span class="style1">*</span>
                                                                        </td>
                                                                        <td align="right" style="width: 2%">
                                                                            :
                                                                        </td>
                                                                        <td style="width: 70%" align="left">
                                                                            <asp:DropDownList ID="ddlMSP" runat="server" AutoPostBack="true" Font-Size="10px"
                                                                                Width="200px" OnSelectedIndexChanged="ddlMSP_SelectedIndexChanged">
                                                                            </asp:DropDownList>
                                                                            
                                                                        </td>
                                                                    </tr>
                                                                    <tr>
                                                                        <td style="width: 30%" align="right">
                                                                            Contact Person
                                                                        </td>
                                                                        <td align="right" style="width: 2%">
                                                                            :
                                                                        </td>
                                                                        <td style="width: 70%" align="left">
                                                                            <asp:Label ID="lblcontactCP" runat="server">CP</asp:Label>
                                                                        </td>
                                                                    </tr>
                                                                    <tr>
                                                                        <td style="width: 30%" align="right">
                                                                            Mobile No.
                                                                        </td>
                                                                        <td align="right" style="width: 2%">
                                                                            :
                                                                        </td>
                                                                        <td style="width: 70%" align="left">
                                                                            <asp:Label ID="lblmobileT" runat="server">Mobile</asp:Label>
                                                                        </td>
                                                                    </tr>
                                                                    <tr>
                                                                        <td style="width: 30%" align="right">
                                                                            Address
                                                                        </td>
                                                                        <td align="right" style="width: 2%">
                                                                            :
                                                                        </td>
                                                                        <td style="width: 70%" align="left">
                                                                            <asp:Label ID="lblCAddress" runat="server">CP</asp:Label>
                                                                        </td>
                                                                    </tr>
                                                                    <tr>
                                                                        <td style="width: 30%" align="right">
                                                                        Form
                                                                        </td>
                                                                        <td align="right" style="width: 2%">
                                                                           :
                                                                        </td>
                                                                        <td style="width: 70%" align="left">
                                                                            <asp:CheckBox ID="cform" runat="server" Text="C Form" /> 
                                                                            <asp:CheckBox ID="FForm" runat="server" AutoPostBack="true" Text="F Form" 
                                                                                oncheckedchanged="FForm_CheckedChanged" />
                                                                        </td>
                                                                    </tr>
                                                                </table>
                                                            </td>
                                                        </tr>
                                                    </table>
                                                </td>
                                            </tr>
                                            <tr id="trAddProduct" runat="server">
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
                                                                    <asp:HiddenField ID="hffrom" runat="server" Value="90" />
                                                                    <asp:HiddenField ID="Hf_Sessionval" runat="server" /> 
                                                                    <asp:Label ID="Label1" runat="server" ForeColor="#C00000" font-bold="true" EnableViewState="false"></asp:Label>
                                                                </td>
                                                            </tr>
                                                            <tr>
                                                                <td colspan="4">
                                                                 <table width="100%">
                                                                            <tr>
                                                                                <td align="right" style="width: 10%;">
                                                                                    BARCODE
                                                                                </td>
                                                                                <td>
                                                                                    :
                                                                                </td>
                                                                                <td align="left" colspan="2" style="width: 20%;">
                                                                                    <asp:TextBox ID="txtbarcode" runat="server" Font-Size="12px" AutoPostBack="true" placeholder="Scan BARCODE" Width="200px" Style="text-transform: capitalize;" onkeyup="SetContextKey2()" OnTextChanged="txtbarcode_TextChanged1"></asp:TextBox>
                                                                                    <cc1:AutoCompleteExtender ServiceMethod="GetBARCODEList" MinimumPrefixLength="2" CompletionInterval="100" EnableCaching="false" CompletionSetCount="10" TargetControlID="txtbarcode" UseContextKey="true" ID="AutoCompleteExtender4" runat="server" FirstRowSelected="false" CompletionListCssClass="completionList" CompletionListHighlightedItemCssClass="itemHighlighted" CompletionListItemCssClass="listItem">
                                                                                    </cc1:AutoCompleteExtender>
                                                                                </td>
                                                                                <td align="right" style="width: 10%;">
                                                                                    SKU No.
                                                                                </td>
                                                                                <td align="left" style="width: 2%;">
                                                                                    :
                                                                                </td>
                                                                                <td align="left" colspan="0" style="padding-right: 5px; width: 2%;">
                                                                                    <asp:TextBox ID="txtskuno" runat="server" AutoPostBack="true" Font-Size="12px" TabIndex="1" Width="150px" Style="text-transform: capitalize;" onkeyup="SetContextKey()" placeholder="Type SKU No." OnTextChanged="txtskuno_TextChanged"></asp:TextBox>
                                                                                    
                                                                                    <cc1:AutoCompleteExtender ServiceMethod="GetSKUNOList" MinimumPrefixLength="2" CompletionInterval="100" EnableCaching="false" CompletionSetCount="10" TargetControlID="txtskuno" UseContextKey="true" ID="AutoCompleteExtender1" runat="server" FirstRowSelected="false" CompletionListCssClass="completionList" CompletionListHighlightedItemCssClass="itemHighlighted" CompletionListItemCssClass="listItem">
                                                                                    </cc1:AutoCompleteExtender>
                                                                                </td>
                                                                                <td align="right" style=" width: 40%">
                                                                                    Product Name
                                                                                </td>
                                                                                <td align="left" style="width:2px">
                                                                                    :
                                                                                </td>
                                                                                  <td colspan="4"  align="left" style="width: 20%">
                                                                                    <asp:TextBox ID="txtprodname" runat="server" AutoPostBack="true" Font-Size="12px" onkeyup="SetContextKey3()" placeholder="Type Product Name" Width="313px" OnTextChanged="txtprodname_TextChanged1"></asp:TextBox>
                                                                                    <cc1:AutoCompleteExtender ServiceMethod="getproductList" MinimumPrefixLength="2" CompletionInterval="100" EnableCaching="false" CompletionSetCount="10" TargetControlID="txtprodname" UseContextKey="true" ID="AutoCompleteExtender3" runat="server" FirstRowSelected="false" CompletionListCssClass="completionList" CompletionListHighlightedItemCssClass="itemHighlighted" CompletionListItemCssClass="listItem">
                                                                                    </cc1:AutoCompleteExtender>
                                                                                </td>
                                                                            </tr>
                                                                             <tr>
                                                                            <td align="right" width="30%">
                                                                                    TEVP
                                                                                    <asp:Label ID="txtmargin" visible="false" runat="server"></asp:Label>
                                                                                </td>
                                                                                <td width="2%">
                                                                                    :
                                                                                </td>
                                                                                <td align="left" width="10%">
                                                                                    <asp:TextBox ID="txtTEVP" runat="server" Enabled="true" width="70px" Font-Size="12px" ></asp:TextBox>
                                                                                </td>
                                                                                
                                                                                <td align="left" width="10%">
                                                                                   MRP: <asp:Label ID="txtmrpshow" runat="server"></asp:Label>
                                                                                </td>
                                                                                 <td width="20%" align="right">
                                                                                     Available Quantity
                                                                                </td>
                                                                                <td width="2%">
                                                                                    :
                                                                                </td>
                                                                                <td width="5%" align="left">
                                                                                    <asp:TextBox ID="txtavqty" onpaste="return false" ReadOnly="true" Font-Size="12px" runat="server" Width="70px" ></asp:TextBox>
                                                                                </td>
                                                                                  <td width="10%" align="right">
                                                                                    Quantity
                                                                                </td>
                                                                                <td width="1%">
                                                                                    :
                                                                                </td>   
                                                                                  <td width="10%" align="center">
                                                                                    <asp:TextBox ID="txtquantityentry" onpaste="return false" runat="server" onfocus="javascript:this.value='';" Font-Size="12px" Width="78px"></asp:TextBox>
                                                                                    <cc1:FilteredTextBoxExtender ID="FilteredTextBoxExtender4" runat="server" TargetControlID="txtquantityentry" ValidChars="0123456789">
                                                                                    </cc1:FilteredTextBoxExtender>
                                                                                </td>
                                                                                <td width="40%" align="right">
                                                                                    Unit Type
                                                                                </td>
                                                                                <td width="4%">
                                                                                    :
                                                                                </td>
                                                                                <td width="52%" align="left">
                                                                                    <asp:DropDownList ID="ddlunittype" runat="server" Width="100px" Font-Size="12px" AutoPostBack="true">
                                                                                    </asp:DropDownList>
                                                                                </td>
                                                                                  <td align="center">
                                                                                    <asp:ImageButton ID="ImageButton3" runat="server" CssClass="button" ImageUrl="~/images/but_add.gif" OnClick="Button1_Click" />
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
                                            <tr>
                                                <td align="center" style="height: 20px;">
                                                    <%--<asp:UpdateProgress ID="UpdateProgress1" runat="server" AssociatedUpdatePanelID="UpdatePanel1">
                                                        <ProgressTemplate>
                                                        <img src="../image/progress new.gif" />
                                                            
                                                        </ProgressTemplate>
                                                    </asp:UpdateProgress>--%>
                                                    <asp:Label ID="lblerror" runat="server" ForeColor="Red" EnableViewState="false"></asp:Label>
                                                </td>
                                            </tr>
                                            <tr>
                                                <td align="center">
                                                    <table id="tblStateGrid" runat="server" width="100%">
                                                        <tr>
                                                            <td>
                                                                <asp:Repeater ID="StateGrid" runat="server" OnItemCommand="StateGrid_ItemCommand" OnItemDataBound="StateGrid_ItemDataBound">
                                                                    <HeaderTemplate>
                                                                      <table id="tblDataTables" cellpadding="0" cellspacing="0" class="display format" style="width: 100%;">
                                                                            <thead>
                                                                                <tr>
                                                                                    <th style="width: 30px">
                                                                                        S.No.
                                                                                    </th>
                                                                                    <th style="width: 200px">
                                                                                        Product Name (SKU No.)
                                                                                    </th>
                                                                                    <th style="width: 50px">
                                                                                        MRP
                                                                                    </th>
                                                                                    <th style="width: 50px">
                                                                                        DP
                                                                                    </th>
                                                                                    <th style="width: 50px">
                                                                                        C & F Price
                                                                                    </th>
                                                                                    <th>
                                                                                   TEWP
                                                                                    </th>
                                                                                    <th style="width: 100px">
                                                                                        Tax (%)
                                                                                    </th>
                                                                                    <th style="width: 100px">
                                                                                        Tax Amount
                                                                                    </th>
                                                                                    <th style="width: 100px">
                                                                                        Require Qty.
                                                                                    </th>
                                                                                     <th style="width: 100px">
                                                                                        Amount
                                                                                    </th>
                                                                                    <th align="center" style="width: 50px">
                                                                                        ###
                                                                                    </th>
                                                                                </tr>
                                                                            </thead>
                                                                    </HeaderTemplate>
                                                                    <ItemTemplate>
                                                                        <tr >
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
                                                                                <asp:Label ID="lbldp" runat="server" Text='<%# Eval("DP","{0:f}") %>'></asp:Label>
                                                                            </td>
                                                                            <td align="right" style="width: 50px">
                                                                                <asp:Label ID="lblCNFP" runat="server" Text='<%# Eval("CNFPRICE","{0:f}") %>'></asp:Label>
                                                                              
                                                                            </td>
                                                                            <td align="right" style="width: 50px">
                                                                                <asp:Label ID="lblPrice" runat="server" Text='<%# Eval("FP","{0:f}") %>' ></asp:Label>
                                                                            </td>
                                                                            <td align="right" style="width: 100px">
                                                                                <asp:Label ID="showTaxType" runat="server" Text='<%# Eval("ShowTax" ) %>'> </asp:Label>
                                                                                <asp:Label ID="lbltaxrate" runat="server" Visible="false" Text='<%# Eval("taxrate","{0:f}") %>'>0</asp:Label>
                                                                                <asp:Label ID="lbltaxhead" runat="server" Visible="false" Text='<%# Eval("TaxHead","{0:f}") %>'> </asp:Label>
                                                                            </td>
                                                                            <td align="right" style="width: 100px">
                                                                                <asp:Label ID="lbltaxAmount" runat="server" Visible="true" Text='<%# Eval("TaxAmount","{0:f}") %>'>0</asp:Label>
                                                                            </td>
                                                                            <td align="right" style="width: 50px">
                                                                                <asp:TextBox ID="txtquantity" runat="server" AutoPostBack="true" ontextchanged="txtquantity_TextChanged" Width="50px" Text='<%# Eval("requestQTY") %>'></asp:TextBox>
                                                                                <cc1:FilteredTextBoxExtender ID="FilteredTextBoxExtender2" TargetControlID="txtquantity"
                                                                                    FilterType="Numbers" runat="server">
                                                                                </cc1:FilteredTextBoxExtender>
                                                                            </td>
                                                                              <td align="right" style="width: 100px">
                                                                                <asp:Label ID="lbltotalAmount" runat="server" Visible="true">0</asp:Label>
                                                                            </td>
                                                                            <td align="center" style="width: 50px">
                                                                                <asp:Button ID="DE1" runat="server" CommandArgument='<%# DataBinder.Eval(Container,"ItemIndex")%>'
                                                                                    CommandName="Delete" Text="Remove" />
                                                                            </td>
                                                                        </tr>
                                                                        <tr id="trcombo" runat="server">
                                                                    <td colspan="10" style="font-size:10px;">
                                                                        <asp:GridView ID="GridView2" runat="server" AutoGenerateColumns="false" ForeColor="#3366CC" OnRowDataBound="GridView2_RowDataBound" ShowFooter="false" ShowHeader="false" Width="100%">
                                                                            <Columns>
                                                                                <asp:TemplateField HeaderText="S.No" HeaderStyle-HorizontalAlign="Center">
                                                                                    <HeaderStyle />
                                                                                    <ItemStyle HorizontalAlign="Left" Width="2%" />
                                                                                    <ItemTemplate>
                                                                                        <asp:Label ID="Label5" runat="server" Text="<%#Container.DataItemIndex+1 %>"></asp:Label>
                                                                                    </ItemTemplate>
                                                                                </asp:TemplateField>

                                                                                 <asp:TemplateField HeaderText="Product Name" HeaderStyle-HorizontalAlign="Left">
                                                                                    <ItemStyle HorizontalAlign="Left" Width="10%" />
                                                                                    <ItemTemplate>
                                                                                        <asp:Label ID="Label6" runat="server" Text='<%# Eval("Pname")%>'></asp:Label>
                                                                                        (<asp:Label ID="Label7" runat="server" Text='<%# Eval("Pcode")%>'></asp:Label>)
                                                                                        
                                                                                    </ItemTemplate>
                                                                                </asp:TemplateField>
                                                                                <asp:TemplateField HeaderText="MRP" HeaderStyle-HorizontalAlign="Left">
                                                                                    <ItemStyle HorizontalAlign="Left" Width="3%" />
                                                                                    <ItemTemplate>
                                                                                        <asp:Label ID="Label8" runat="server" Text='<%# Eval("CMRP","{0:f}") %>'></asp:Label>
                                                                                    </ItemTemplate>
                                                                                </asp:TemplateField>
                                                                                  <asp:TemplateField HeaderText="DP" HeaderStyle-HorizontalAlign="Left">
                                                                                    <ItemStyle HorizontalAlign="Left" Width="2%" />
                                                                                    <ItemTemplate>
                                                                                         <asp:Label ID="lbldp" runat="server" Text='<%# Eval("DP","{0:f}") %>'></asp:Label>
                                                                                    </ItemTemplate>
                                                                                </asp:TemplateField>
                                                                               <%--  <asp:TemplateField HeaderText="Margin" HeaderStyle-HorizontalAlign="Left">
                                                                                    <ItemStyle HorizontalAlign="Left" Width="50px" />
                                                                                    <ItemTemplate>
                                                                                          
                                                                                        <asp:Label ID="lblGmargin" runat="server" Text='<%# Eval("CMargin","{0:f}")%>'></asp:Label>
                                                                                    </ItemTemplate>
                                                                                </asp:TemplateField>--%>
                                                                                <asp:TemplateField HeaderText="CNF Margin" HeaderStyle-HorizontalAlign="Left">
                                                                                    <ItemStyle HorizontalAlign="Left" Width="3%" />
                                                                                    <ItemTemplate>
                                                                                          <asp:Label ID="lblcnfmarginG" runat="server">0.00</asp:Label>                                                                                          
                                                                                        <%--  <asp:Label ID="lblcomoid" runat="server" Text='<%# Eval("COMOID") %>' Visible="false"></asp:Label>--%>
                                                                                        <asp:Label ID="lblGmargin" runat="server" visible="false" Text='<%# Eval("CMargin","{0:f}")%>'></asp:Label>
                                                                                    </ItemTemplate>
                                                                                </asp:TemplateField>
                                                                                 <asp:TemplateField HeaderText="TEVP" HeaderStyle-HorizontalAlign="Left">
                                                                                    <ItemStyle HorizontalAlign="Left" Width="3%" />
                                                                                    <ItemTemplate>
                                                                                          <asp:Label ID="lblTEWP" runat="server" Text='<%#Eval("TEWPSP","{0:f}") %>' >0.00</asp:Label>
                                                                                    </ItemTemplate>
                                                                                </asp:TemplateField>

                                                                                <asp:TemplateField HeaderText="Tax(%)" HeaderStyle-HorizontalAlign="Left">
                                                                                    <ItemStyle HorizontalAlign="Left" Width="5%" />
                                                                                    <ItemTemplate>
                                                                                          <asp:Label ID="lbltaxheadG" runat="server" Text='<%#Eval("TaxHead")%>' Visible="true"></asp:Label>
                                                                                          <asp:Label ID="lbltaxrateG" runat="server" Text='<%#Eval("TaxRate","{0:f}") %>' Visible="true"></asp:Label>                                                                                          
                                                                                        <%--<asp:Label ID="showTaxType" runat="server" Text='<%#Eval("Showtax") %>'></asp:Label>--%>
                                                                                    </ItemTemplate>
                                                                                </asp:TemplateField>
                                                                                    <asp:TemplateField HeaderText="Tax Amount" HeaderStyle-HorizontalAlign="Left">
                                                                                    <ItemStyle HorizontalAlign="Left" Width="5%" />
                                                                                    <ItemTemplate>                                                                                     
                                                                                          <asp:Label ID="lblGtaxAmount" runat="server" Text='<%#Eval("TaxAmount","{0:f}") %>' Visible="true"></asp:Label>                                                                                        
                                                                                    </ItemTemplate>
                                                                                </asp:TemplateField>
                                                                                <asp:TemplateField HeaderText="Qty" HeaderStyle-HorizontalAlign="Left">
                                                                                    <ItemStyle HorizontalAlign="Left" Width="5%" />
                                                                                    <ItemTemplate>
                                                                                          <asp:Label ID="lblquantityG" runat="server" Text='<%# Eval("quantity")%>'></asp:Label>                                                                                    
                                                                                    </ItemTemplate>
                                                                                </asp:TemplateField>
                                                                                 <asp:TemplateField HeaderText="Net Amount" HeaderStyle-HorizontalAlign="Left">
                                                                                    <ItemStyle HorizontalAlign="Left" Width="5%" />
                                                                                    <ItemTemplate>                                                                                         
                                                                                        <asp:Label ID="Netamount" runat="server">0.00</asp:Label>
                                                                                    </ItemTemplate>
                                                                                </asp:TemplateField>                                                                                                                                                             
                                                                            </Columns>


                                                                        </asp:GridView>
                                                                    </td>
                                                                    </tr>
                                                                    </ItemTemplate>
                                                                    <FooterTemplate>
                                                                        </tbody> </table>
                                                                    </FooterTemplate>
                                                                </asp:Repeater>
                                                            </td>
                                                        </tr>
                                                    </table>
                                                </td>
                                            </tr>
                                            <tr>
                                                <td style="height: 30px;">
                                                    <table id="FIELDSET1" runat="server" style="width: 100%;">
                                                        <tr>
                                                            <td colspan="6" style="border-bottom: #389Bc5 1px solid; width: 1000px;">
                                                                &nbsp; &nbsp;
                                                            </td>
                                                        </tr>
                                                        <tr>
                                                            <td colspan="6" align="right" style="width: 100%;">
                                                                <table id="TB1" cellpadding="0" cellspacing="0" runat="server" style="width: 100%;
                                                                    font-family: Verdana; font-size: x-small; border-bottom: 1px solid">
                                                                     <tr>
                                                                                    <td colspan="4" align="right">
                                                                                        TEVP: Tax Exclusive Vendor Price, TEWP: Tax Exclusive Whosale Price
                                                                                    </td>
                                                                                </tr>
                                                                    <tr>
                                                                        <td align="right" style="width: 80%; border-top: 1px solid #4DA7C4; height: 25px">
                                                                            <strong>TEWP (Rs.)</strong>
                                                                        </td>
                                                                        <td align="left" axis="left" style="width: 2%; border-top: 1px solid #4DA7C4;">
                                                                            :
                                                                        </td>
                                                                        <td align="right" colspan="2" style="width: 18%; border-top: 1px solid #4DA7C4;">
                                                                            <asp:Label ID="lblSubT" runat="server" Text="0.00"></asp:Label>
                                                                        </td>
                                                                    </tr>
                                                                    <tr>
                                                                        <td align="right" style="width: 80%; height: 25px;">
                                                                            <strong>(+) Tax Amount (Rs.)</strong>
                                                                        </td>
                                                                        <td align="left" axis="left" style="width: 2%;">
                                                                            :
                                                                        </td>
                                                                        <td align="left">
                                                                        </td>
                                                                        <td align="right">
                                                                            <asp:Label ID="lblTax" runat="server" Text="0.00"></asp:Label>
                                                                        </td>
                                                                    </tr>
                                                                    
                                                                    <tr>
                                                                        <td align="right" style="width: 80%; height: 25px">
                                                                            <strong style="color: Blue;">Total Net (Rs.)&nbsp; </strong>
                                                                        </td>
                                                                        <td style="width: 2%;" axis="left" align="left">
                                                                            :
                                                                        </td>
                                                                        <td align="right" colspan="2" style="width: 18%;">
                                                                            <asp:Label ID="lbltotalnet" runat="server" Width="71px">0.00</asp:Label>
                                                                        </td>
                                                                    </tr>
                                                                    <tr>
                                                                        <td align="right" style="width: 80%; height: 25px">
                                                                            <strong>Shipping/Handling Charge (Rs.)&nbsp; </strong>
                                                                        </td>
                                                                        <td style="width: 2%;" axis="left" align="left">
                                                                            :
                                                                        </td>
                                                                        <td align="left">
                                                                            <asp:TextBox ID="txthandling" runat="server" AutoPostBack="true" Width="70px" OnTextChanged="txthandling_TextChanged">0</asp:TextBox>
                                                                            <cc1:FilteredTextBoxExtender ID="FilteredTextBoxExtender3" runat="server" TargetControlID="txthandling"
                                                                                ValidChars="01.23456789">
                                                                            </cc1:FilteredTextBoxExtender>
                                                                        </td>
                                                                        <td align="right">
                                                                            <asp:Label ID="lblhandling" runat="server" Text="0.00"></asp:Label>
                                                                        </td>
                                                                    </tr>
                                                                    <tr>
                                                                        <td align="right" style="width: 80%; height: 25px">
                                                                            <strong>Grand Total (Rs.)</strong>
                                                                        </td>
                                                                        <td style="width: 2%;" axis="left" align="left">
                                                                            :
                                                                        </td>
                                                                        <td align="right" colspan="2" style="width: 18%; color: Black">
                                                                            <asp:Label ID="lblGT" runat="server" Width="71px">0.00</asp:Label>
                                                                        </td>
                                                                    </tr>
                                                                </table>
                                                            </td>
                                                        </tr>
                                                        <tr style="background: #DDDDD7; border: 1px solid #DDDDD7; height: 25px; font-weight: bold;">
                                                            <td colspan="6">
                                                            </td>
                                                        </tr>
                                                        <tr>
                                                            <td align="center" colspan="6">
                                                                <table width="100%">
                                                                    <tr>
                                                                        <td align="right" style="height: 5px" colspan="6">
                                                                            &nbsp;
                                                                        </td>
                                                                    </tr>
                                                                    <tr>
                                                                        <td align="right" style="width: 100px; height: 32px">
                                                                            <span style="color: Red;">*</span>Remark
                                                                        </td>
                                                                        <td style="width: 3px; height: 32px">
                                                                            :
                                                                        </td>
                                                                        <td align="left" style="width: 100px; height: 32px">
                                                                            <asp:TextBox ID="txtremark" runat="server" TabIndex="15" TextMode="MultiLine" Width="200px"
                                                                                Height="80px"></asp:TextBox>
                                                                        </td>
                                                                        <td align="right" style="width: 150px; height: 32px">
                                                                            <span style="color: Red;">*</span>Term &amp; Condition
                                                                        </td>
                                                                        <td style="width: 3px; height: 32px">
                                                                            :
                                                                        </td>
                                                                        <td align="left" style="width: 100px; height: 32px">
                                                                            <asp:TextBox ID="txtTerms" runat="server" TabIndex="16" TextMode="MultiLine" Width="200px"
                                                                                Height="80px"></asp:TextBox>
                                                                        </td>
                                                                    </tr>
                                                                </table>
                                                            </td>
                                                        </tr>
                                                        <tr>
                                                            <td align="center" colspan="6">
                                                                &nbsp;<asp:Label ID="lblMsg" runat="server" ForeColor="#C00000" EnableViewState="false"></asp:Label>
                                                            </td>
                                                        </tr>
                                                        <tr>
                                                            <td align="center" colspan="6">
                                                                &nbsp;
                                                            </td>
                                                        </tr>
                                                        <tr>
                                                            <td align="center" colspan="6" style="height: 25px;">
                                                                <asp:HiddenField ID="HiddenField1" runat="server" />
                                                                <%--<asp:Button ID="btnsubmit" runat="server" Text="Submit" CssClass="btn btn-success"
                                                                    OnClick="btnsubmit_Click" TabIndex="10" OnClientClick="return validate()" />--%>
                                                                    <asp:ImageButton ID="btnsubmit" runat="server" ImageURL="images/but_submit.GIF"  
                                                                    OnClick="btnsubmit_Click" TabIndex="10" OnClientClick="return validate()"></asp:ImageButton>

                                                                &nbsp;<asp:ImageButton ID="btncancel1" runat="server" ImageURL="images/but_cancel.GIF" 
                                                                    OnClick="btncancel1_Click" TabIndex="18"></asp:ImageButton>
                                                            </td>
                                                        </tr>
                                                    </table>
                                                </td>
                                            </tr>
                                        </table>
                                    <%--</ContentTemplate>
                                </asp:UpdatePanel>--%>
                            </div>
    </div>
    

</asp:Content>

