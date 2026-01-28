<%@ Page Title="" Language="C#" MasterPageFile="~/DSP/FRANCHdynamic.master" AutoEventWireup="true" CodeFile="ReturnToWHI.aspx.cs" Inherits="SP_ReturnToWHI" %>

<%@ Register Assembly="AjaxControlToolkit" Namespace="AjaxControlToolkit" TagPrefix="cc1" %>
<asp:Content ID="Content1" ContentPlaceHolderID="ContentPlaceHolder1" runat="Server">
    <script src="../js/uplodify/jquery.uploadify.js" type="text/javascript"></script>
    <link rel="stylesheet" href="../assets/data-tables/DT_bootstrap.css" />
    <link href="../assets/fancybox/source/jquery.fancybox.css" rel="stylesheet">
    <script src="../assets/chosen-bootstrap/chosen/chosen.jquery.min.js" type="text/javascript"></script>
    <link rel="stylesheet" type="text/css" href="../assets/chosen-bootstrap/chosen/chosen.css" />
    <link rel="stylesheet" type="text/css" href="../assets/uniform/css/uniform.default.css" />
    <link rel="stylesheet" type="text/css" href="../assets/jquery-ui/jquery-ui-1.10.1.custom.min.css" />
    <script type="text/javascript" src="http://ajax.googleapis.com/ajax/libs/jqueryui/1.8.1/jquery-ui.min.js"></script>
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
        <style type="text/css">
            .completionList {
                border: solid 1px Gray;
                margin: 0px;
                padding: 3px;
                height: 120px;
                overflow: auto;
                font-size: 10px;
                background-color: #FFFFFF;
                font-family: Calibri;
            }

            .listItem {
                color: #191919;
            }

            .itemHighlighted {
                background-color: #ADD6FF;
            }

            .style1 {
                color: #FF0000;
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
                               { "sType": 'string-case', "aTargets": [8] }
                       ],
                       "aoColumns": [{ "bSortable": false },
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
    <div class="content_pane_top">
        <div class="content_pane_top_right">
            <div class="content_pane_mid">
                <div class="content_pane_top_head">
                </div>
                <div class="content_pane_top_status">
                    Return Product
                </div>
                <div class="content_pane_top_sep">
                </div>
            </div>
        </div>
    </div>
    <div class="content_pane_cont" id="contentPane">
        <div align="center" style="width: 100%">
               <asp:UpdatePanel ID="UpdatePanel1" runat="server">
                <ContentTemplate>
             <table id="tableforlilst" runat="server"   style="border: 1px solid #CAEEF3; width: 100%;" cellpadding="0" cellspacing="0">
               <tr>   <td align="center" colspan="2" style="height:50px;">
                  
                      </td></tr>
                <tr>  
                    <td align="center" colspan="2">
                         <table width="95%" class="table_pdp" style="padding-bottom: 2px; padding-top: 2px">
                                        <tr>
                                            <td height="30px" align="center" style="width: 10%; box-shadow: inset 0px 0px 8px #90B6D8;
                                                border: 1px solid #0099CC;">
                                                <asp:ImageButton ID="tbcreate" runat="server" CssClass="button" ImageUrl="~/images/create.gif"
                                                    OnClick="tbcreate_Click" />
                                            </td>
                                            <td height="15px" valign="middle" align="right" style="padding-left: 15px; padding-top: 5px;
                                                width: 14%;">
                                                <asp:DropDownList ID="ddlwarehouse" runat="server" Width="130px">
                                                </asp:DropDownList>
                                            </td>
                                            <td height="16px" valign="middle" align="right" style="padding-left: 15px; padding-top: 5px;
                                                width: 14%;">
                                                <asp:DropDownList ID="ddlbranch" runat="server" Width="130px">
                                                </asp:DropDownList>
                                            </td>
                                            <td style="width: 19%;" align="right">
                                                <asp:TextBox ID="txtfromdate" runat="server" Font-Size="10px" Width="115px"></asp:TextBox>
                                                <asp:ImageButton ID="ImageButton1" runat="server" ImageUrl="~/images/Calendar.gif"
                                                    OnClientClick="return false" return="false" />
                                                <cc1:CalendarExtender ID="CalendarExtender21" runat="server" Format="dd/MM/yyyy"
                                                    PopupButtonID="ImageButton1" PopupPosition="BottomLeft" TargetControlID="txtfromdate">
                                                </cc1:CalendarExtender>
                                            </td>
                                            <td style="width: 19%;" align="center">
                                                <asp:TextBox ID="txttodate" runat="server" Font-Size="10px" Width="115px"></asp:TextBox>
                                                <asp:ImageButton ID="ImageButton4" runat="server" ImageUrl="~/images/Calendar.gif"
                                                    OnClientClick="return false" return="false" />
                                                <cc1:CalendarExtender ID="CalendarExtender22" runat="server" Format="dd/MM/yyyy"
                                                    PopupButtonID="ImageButton4" TargetControlID="txttodate" PopupPosition="BottomLeft">
                                                </cc1:CalendarExtender>
                                            </td>
                                            <td align="left" style="width: 24%; padding-right: 20px; padding-top: 4px;" valign="middle">
                                                <asp:ImageButton ID="btnSearch" ValidationGroup="g1" runat="server" ImageUrl="~/images/but_search.gif"
                                                    Text="Search" OnClick="btnSearch_Click" Style="height: 17px" />&nbsp;&nbsp
                                                <asp:ImageButton ID="btnReset" runat="server" ImageUrl="~/images/but_reset.gif" Text="Reset"
                                                    OnClick="btnReset_Click" Style="height: 17px" />
                                            </td>
                                            <td align="left" style="width: 4%; padding-right: 20px; padding-top: 4px;" valign="middle">
                                                <asp:ImageButton ID="imageexcel" Style="margin-left: 50px;" runat="server" ImageUrl="~/images/Excel-32-d.gif"
                                                    ToolTip="Export To Excel" OnClick="imageexcel_Click" />
                                            </td>
                                        </tr>
                                    </table>
                    </td>
                   
                </tr>
                   <tr>   <td align="center" colspan="2" style="height:50px;">
                  
                      </td></tr>
                <tr>
                    <td colspan="2" align="center" style=" width:98%">
                        <asp:Repeater ID="Repeater1" runat="server" >
                            <HeaderTemplate>
                                <table id="tblDataTables" cellpadding="0" cellspacing="0" class="display format"
                                    style="width: 100%;">
                                    <thead>
                                        <tr class="repHeader">
                                            <th width="3%">
                                                S. No.
                                            </th>
                                             
                                            <th align="left" width="10%">
                                                From
                                            </th>
                                            <th align="left" width="8%">
                                                To
                                            </th>
                                            <th align="center" width="8%">
                                                Order No.
                                            </th>
                                            <th align="center" width="8%">
                                                Order Date
                                            </th>
                                            <th align="right" width="5%">
                                               Total Items
                                            </th>
                                             <th align="right" width="5%">
                                              Total Qty.
                                            </th>
                                           
                                            <th align="center" width="5%">
                                                Status
                                            </th>
                                             <th align="right" width="8%">
                                              Details
                                            </th>
                                        </tr>
                                    </thead>
                            </HeaderTemplate>
                            <ItemTemplate>
                                <tr class="repOdd">
                                    <td width="3%">
                                        <%# Container.ItemIndex+1 %>
                                    </td>
                                    
                                    <td align="left" width="10%">
                                        <asp:Label ID="lblToname" runat="server" Text='<%#Eval("BranchName")%>'></asp:Label>
                                    </td>
                                    <td align="left" width="8%">
                                         <asp:Label ID="lblFromName" runat="server" Text='<%#Eval("warehousename")%>'></asp:Label>
                                    </td>
                                    <td align="center" width="8%">
                                        
                                        <asp:Label ID="lblreOrderno" runat="server" Text='<%#Eval("PONumber")%>'></asp:Label>
                                         
                                    </td>
                                    <td align="center" width="8%">
                                        <asp:Label ID="Label5" runat="server" Text='<%#Eval("poGeneratedDate","{0:dd/MM/yyyy}")%>'></asp:Label>
                                    </td>                                   
                                    <td align="right" width="5%">
                                        <asp:Label ID="lbltotalTEWP" runat="server" Text='<%#Eval("ItemQty","{0:0}")%>'></asp:Label>
                                    </td>
                                     <td align="right" width="5%">
                                        <asp:Label ID="lblTaxAMount" runat="server" Text='<%#Eval("Qty","{0:0}")%>'></asp:Label>
                                    </td>
                                  
                                    <td align="center" width="5%">
                                        <asp:Label ID="lblStatus" runat="server" Text='<%#Eval("Status")%>'></asp:Label>
                                    </td>
                                      <td align="right" width="8%">
                                       <asp:HyperLink ID="hyp" runat="server" NavigateUrl='<%# Eval("poid","ReceivedRDetails.aspx?id={0}") %>' Text="Details"></asp:HyperLink>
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
            <table border="0" id="tableforCreate" runat="server" visible="false" cellpadding="0" cellspacing="0" width="100%" style="font-size: 11px;">
                <tr>
                    <td align="center" style="height: 25px;">
                      
                    <table width="100%">
                        <tr>
                            <td>
                                <table width="98%">
                                    <tr>
                                        <td align="center" style="width:50%;">
                                            <table width="100%">
                                                <tr>
                                                    <td align="center" colspan="3" class="style2">
                                                        <span style="color: Red;">*</span>Consignor Details
                                                    </td>
                                                </tr>
                                                <tr>
                                                    <td align="right" class="style2">
                                                        DSP<span class="style1">*</span>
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
                                                    <td align="center" colspan="3" class="style2">
                                                        <span style="color: Red;">*</span>Consignee Details<asp:Label ID="lblstatetsnmessage"
                                                            ForeColor="Red" runat="server"></asp:Label>
                                                    </td>
                                                </tr>
                                                <tr>
                                                    <td style="width: 30%" align="right">
                                                       <asp:Label id="lblParenttype" runat="server"></asp:Label> <span class="style1">*</span>
                                                    </td>
                                                    <td align="right" style="width: 2%">
                                                        :
                                                    </td>
                                                    <td style="width: 70%" align="left">
                                                        <asp:DropDownList ID="ddlMSP" runat="server" AutoPostBack="true" Font-Size="10px"
                                                            Width="200px" OnSelectedIndexChanged="ddlMSP_SelectedIndexChanged">
                                                        </asp:DropDownList>
                                                        <asp:CheckBox ID="cform" runat="server" Text="C-Form" />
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
                                                    </td>
                                                    <td align="right" style="width: 2%">
                                                        &nbsp;
                                                    </td>
                                                    <td style="width: 70%" align="left">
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
                                                <asp:Label ID="Label1" runat="server" font-bold="true" ForeColor="#C00000" EnableViewState="false"></asp:Label>
                                            </td>
                                        </tr>
                                        <tr>
                                            <td colspan="4">
                                                <table width="100%">
                                                    <tr>
                                                        <td align="right" style="padding-right: 5px; width: 10%;">
                                                            BARCODE :
                                                        </td>
                                                        <td align="left" colspan="3" style="width: 20%;">
                                                            <asp:TextBox ID="txtbarcode" runat="server" Font-Size="11px" AutoPostBack="true" placeholder="Scan BARCODE"
                                                                Width="150px" Style="text-transform: capitalize;" onkeyup="SetContextKey2()"
                                                                OnTextChanged="txtbarcode_TextChanged1"></asp:TextBox>
                                                         
                                                            <cc1:AutoCompleteExtender ServiceMethod="GetBARCODEList" MinimumPrefixLength="2"
                                                                CompletionInterval="100" EnableCaching="false" CompletionSetCount="10" TargetControlID="txtbarcode"
                                                                UseContextKey="true" ID="AutoCompleteExtender4" runat="server" FirstRowSelected="false"
                                                                CompletionListCssClass="completionList" CompletionListHighlightedItemCssClass="itemHighlighted"
                                                                CompletionListItemCssClass="listItem">
                                                            </cc1:AutoCompleteExtender>
                                                        </td>
                                                        <td align="right" colspan="1" style="padding-right: 5px; width: 11%;">
                                                            SKU No.:
                                                        </td>
                                                        <td align="left" colspan="1" style="padding-right: 5px; width: 10%;">
                                                            <asp:TextBox ID="txtskuno" runat="server" AutoPostBack="true" Font-Size="10px" TabIndex="1"
                                                                Width="150px" Style="text-transform: capitalize;" onkeyup="SetContextKey()" placeholder="Type SKU No."
                                                                OnTextChanged="txtskuno_TextChanged"></asp:TextBox>
 
                                                            <cc1:AutoCompleteExtender ServiceMethod="GetSKUNOList" MinimumPrefixLength="2" CompletionInterval="100"
                                                                EnableCaching="false" CompletionSetCount="10" TargetControlID="txtskuno" UseContextKey="true"
                                                                ID="AutoCompleteExtender1" runat="server" FirstRowSelected="false" CompletionListCssClass="completionList"
                                                                CompletionListHighlightedItemCssClass="itemHighlighted" CompletionListItemCssClass="listItem">
                                                            </cc1:AutoCompleteExtender>
                                                        </td>
                                                        <td align="right" colspan="1" style="padding-right: 5px; width: 10%;">
                                                            Product Name :
                                                        </td>
                                                        <td colspan="2" align="left" style="width: 40%">
                                                            <asp:TextBox ID="txtprodname" runat="server" AutoPostBack="true" Font-Size="11px"
                                                                onkeyup="SetContextKey3()" placeholder="Type Product Name" Width="300px" OnTextChanged="txtprodname_TextChanged1"></asp:TextBox>
                                                         
                                                            <cc1:AutoCompleteExtender ServiceMethod="getproductList" MinimumPrefixLength="2"
                                                                CompletionInterval="100" EnableCaching="false" CompletionSetCount="10" TargetControlID="txtprodname"
                                                                UseContextKey="true" ID="AutoCompleteExtender3" runat="server" FirstRowSelected="false"
                                                                CompletionListCssClass="completionList" CompletionListHighlightedItemCssClass="itemHighlighted"
                                                                CompletionListItemCssClass="listItem">
                                                            </cc1:AutoCompleteExtender>
                                                        </td>
                                                    </tr>
                                                </table>
                                            </td>
                                        </tr>
                                        <tr>
                                            <td align="center" style="width: 20%;">
                                                <table width="100%">
                                                    <tr>
                                                        <td align="right" width="30%">
                                                            Margin
                                                        </td>
                                                        <td width="2%">
                                                            :
                                                        </td>
                                                        <td align="left" width="20%">
                                                            <asp:Label ID="txtmargin" runat="server"></asp:Label>
                                                        </td>
                                                        <td align="right" width="10%">
                                                            MRP
                                                        </td>
                                                        <td width="2%">
                                                            :
                                                        </td>
                                                        <td align="left" width="10%">
                                                            <asp:Label ID="txtmrpshow" runat="server"></asp:Label>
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
                                                            <asp:TextBox ID="txtavqty" onpaste="return false" ReadOnly="true" Font-Size="11px"
                                                                runat="server" Width="70px"></asp:TextBox>
                                                        </td>
                                                    </tr>
                                                </table>
                                            </td>
                                            <td align="left" style="width: 20%;">
                                                <table width="100%">
                                                    <tr>
                                                        <td width="10%" align="right">
                                                            Quantity
                                                        </td>
                                                        <td width="1%">
                                                            :
                                                        </td>
                                                        <td width="10%" align="center">
                                                            <asp:TextBox ID="txtquantity" onpaste="return false" runat="server" onfocus="javascript:this.value='';"
                                                                Font-Size="10px" Width="78px"></asp:TextBox>
                                                            <cc1:FilteredTextBoxExtender ID="FilteredTextBoxExtender4" runat="server" TargetControlID="txtquantity"
                                                                ValidChars="0123456789">
                                                            </cc1:FilteredTextBoxExtender>
                                                        </td>
                                                
                                                    </tr>
                                                </table>
                                            </td>
                                            <td align="left" style="width: 10%;">
                                                <table width="100%">
                                                    <tr>
                                                        <td align="center">
                                                            <asp:ImageButton ID="Button1" runat="server" ImageURL="~/images/but_add.gif"   OnClick="Button1_Click"></asp:ImageButton>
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
                                <asp:UpdateProgress ID="UpdateProgress1" runat="server" AssociatedUpdatePanelID="UpdatePanel1">
                                    <ProgressTemplate>
                                    <img src="../image/progress new.gif" />
                                    </ProgressTemplate>
                                </asp:UpdateProgress>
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
                                                    <table id="tblDataTables" cellpadding="0" cellspacing="0" class="display format"
                                                        style="width: 100%;">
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
                                                    <tr>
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
                                                            <asp:Label ID="lblPrice" runat="server" Text='<%# Eval("FP","{0:f}") %>'></asp:Label>
                                                            <asp:Label ID="lblptcid" runat="server" Text='<%# Eval("ptcid") %>' Visible="false"></asp:Label>
                                                            <asp:Label ID="lblcomoid" runat="server" Text='<%# Eval("COMOID") %>' Visible="false"></asp:Label>

                                                        </td>
                                                        <td align="right" style="width: 100px">
                                                            <asp:Label ID="showTaxType" runat="server" Text='<%# Eval("ShowTax","{0:f}") %>'>N/A</asp:Label>
                                                            <asp:Label ID="lbltaxrate" runat="server" Text='<%# Eval("TaxRate","{0:f}") %>' Visible="false">0</asp:Label>
                                                            <asp:Label ID="lbltaxhead" runat="server" Text='<%# Eval("TaxHead","{0:f}") %>' Visible="false">VAT</asp:Label>
                                                        </td>
                                                        <td align="right" style="width: 100px">
                                                            <asp:Label ID="lbltaxAmount" runat="server" Text='<%# Eval("taxAmount","{0:f}") %>' Visible="true">0</asp:Label>
                                                        </td>
                                                        <td align="right" style="width: 50px">
                                                            <asp:TextBox ID="txtquantityGRID" runat="server" Width="50px" Text='<%# Eval("requestQTY") %>'></asp:TextBox>
                                                            <cc1:FilteredTextBoxExtender ID="FilteredTextBoxExtender2" TargetControlID="txtquantityGRID"
                                                                FilterType="Numbers" runat="server">
                                                            </cc1:FilteredTextBoxExtender>
                                                        </td>
                                                        <td align="right" style="width: 100px">
                                                            <asp:Label ID="lbltotalAmount" runat="server" Text='<%# Eval("NetAmount","{0:f}") %>' Visible="true">0</asp:Label>
                                                        </td>
                                                        <td align="center" style="width: 50px">
                                                            <asp:Button ID="DE1" runat="server" CommandArgument='<%# DataBinder.Eval(Container,"ItemIndex")%>'
                                                                CommandName="Delete" Text="Remove" />
                                                        </td>
                                                    </tr>
                                                    <tr id="trcombo" runat="server">
                                                                    <td colspan="11" style="font-size:10px;">
                                                                        <asp:GridView ID="GridView1" runat="server" AutoGenerateColumns="false" ForeColor="#3366CC" OnRowDataBound="GridView1_RowDataBound" ShowFooter="false" ShowHeader="false" Width="100%">
                                                                            <Columns>
                                                                                <asp:TemplateField HeaderText="S.No" HeaderStyle-HorizontalAlign="Center">
                                                                                    <HeaderStyle />
                                                                                    <ItemStyle HorizontalAlign="Left" Width="4%" />
                                                                                    <ItemTemplate>
                                                                                        <asp:Label ID="Label4" runat="server" Text="<%#Container.DataItemIndex+1 %>"></asp:Label>
                                                                                    </ItemTemplate>
                                                                                </asp:TemplateField>

                                                                                 <asp:TemplateField HeaderText="Product Name" HeaderStyle-HorizontalAlign="Left">
                                                                                    <ItemStyle HorizontalAlign="Left" Width="18%" />
                                                                                    <ItemTemplate>
                                                                                        <asp:Label ID="Label2" runat="server" Text='<%# Eval("Pname")%>'></asp:Label>
                                                                                        (<asp:Label ID="Label6" runat="server" Text='<%# Eval("Pcode")%>'></asp:Label>)
                                                                                        
                                                                                    </ItemTemplate>
                                                                                </asp:TemplateField>
                                                                                <asp:TemplateField HeaderText="MRP" HeaderStyle-HorizontalAlign="Left">
                                                                                    <ItemStyle HorizontalAlign="Left" Width="7%" />
                                                                                    <ItemTemplate>
                                                                                        <asp:Label ID="Label7" runat="server" Text='<%# Eval("CMRP","{0:f}") %>'></asp:Label>
                                                                                    </ItemTemplate>
                                                                                </asp:TemplateField>
                                                                                  <asp:TemplateField HeaderText="DP" HeaderStyle-HorizontalAlign="Left">
                                                                                    <ItemStyle HorizontalAlign="Left" Width="6%" />
                                                                                    <ItemTemplate>
                                                                                         <asp:Label ID="Label3" runat="server" Text='<%# Eval("DP","{0:f}") %>'></asp:Label>
                                                                                    </ItemTemplate>
                                                                                </asp:TemplateField>
                                                                                 
                                                                                 
                                                                                 <asp:TemplateField HeaderText="TEWP" HeaderStyle-HorizontalAlign="Left">
                                                                                    <ItemStyle HorizontalAlign="Left" Width="50px" />
                                                                                    <ItemTemplate>
                                                                                          <asp:Label ID="lblTEWP" runat="server" Text='<%#Eval("TEWPSP","{0:f}") %>' >0.00</asp:Label>
                                                                                    </ItemTemplate>
                                                                                </asp:TemplateField>

                                                                                <asp:TemplateField HeaderText="Tax(%)" HeaderStyle-HorizontalAlign="Left">
                                                                                    <ItemStyle HorizontalAlign="Left" Width="14%" />
                                                                                    <ItemTemplate>
                                                                                          <asp:Label ID="lbltaxheadG" runat="server" Text='<%#Eval("TaxHead")%>' Visible="true"></asp:Label>
                                                                                          <asp:Label ID="lbltaxrateG" runat="server" Text='<%#Eval("TaxRate","{0:f}") %>' Visible="true"></asp:Label>
                                                                                          
                                                                                        <%--<asp:Label ID="showTaxType" runat="server" Text='<%#Eval("Showtax") %>'></asp:Label>--%>
                                                                                    </ItemTemplate>
                                                                                </asp:TemplateField>
                                                                                <asp:TemplateField HeaderText="Tax Amount" HeaderStyle-HorizontalAlign="Left">
                                                                                    <ItemStyle HorizontalAlign="Left" Width="14%" />
                                                                                    <ItemTemplate>
                                                                                          <asp:Label ID="lblGtaxAmount" runat="server" Text='<%#Eval("TaxAmount","{0:f}") %>' Visible="true"></asp:Label>
                                                                                    </ItemTemplate>
                                                                                </asp:TemplateField>
                                                                                <asp:TemplateField HeaderText="Qty" HeaderStyle-HorizontalAlign="Left">
                                                                                    <ItemStyle HorizontalAlign="Left" Width="50px" />
                                                                                    <ItemTemplate>
                                                                                          <asp:Label ID="lblquantityG" runat="server" Text='<%# Eval("quantity")%>'></asp:Label>                                                                                    
                                                                                    </ItemTemplate>
                                                                                </asp:TemplateField>
                                                                                 <asp:TemplateField HeaderText="Net Amount" HeaderStyle-HorizontalAlign="Left">
                                                                                    <ItemStyle HorizontalAlign="Left" Width="50px" />
                                                                                    <ItemTemplate>                                                                                         
                                                                                        <asp:Label ID="Netamount" runat="server">0.00</asp:Label>
                                                                                    </ItemTemplate>
                                                                                </asp:TemplateField>
                                                                                 <asp:TemplateField HeaderText="Net Amount" HeaderStyle-HorizontalAlign="Left">
                                                                                    <ItemStyle HorizontalAlign="Left" Width="50px" />
                                                                                    <ItemTemplate>                                                                                         
                                                                                        <asp:Label ID="Label8" runat="server"></asp:Label>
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
                                <table id="FIELDSET1" visible="false" runat="server" style="width: 100%;">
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
                                                <tr style="display:none;">
                                                    <td align="right" style="width: 80%; height: 25px;">
                                                        <strong>(-) Paid Tax Amount (Rs.)</strong>
                                                    </td>
                                                    <td align="left" axis="left" style="width: 2%;">
                                                        :
                                                    </td>
                                                    <td align="left">
                                                        <asp:TextBox runat="server" ID="txtPaidTax" Width="60px" AutoPostBack="true"  >00</asp:TextBox>
                                                        <cc1:FilteredTextBoxExtender ID="FilteredTextBoxExtender1" runat="server" TargetControlID="txtPaidTax"
                                                            ValidChars="01.23456789">
                                                        </cc1:FilteredTextBoxExtender>
                                                    </td>
                                                    <td align="right">
                                                        <asp:Label ID="lbltaxPaid" runat="server" Text="0.00"></asp:Label>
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
                                            <asp:ImageButton ID="btnsubmit" runat="server" ImageURL="~/images/but_submit.gif"  
                                                                    OnClick="btnsubmit_Click" TabIndex="10"   ></asp:ImageButton>
                                                                &nbsp;<asp:ImageButton ID="btncancel1" runat="server" ImageURL="~/images/but_cancel.gif" 
                                                                    OnClick="btncancel1_Click" TabIndex="18"></asp:ImageButton>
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
        </div>
    </div>
</asp:Content>

