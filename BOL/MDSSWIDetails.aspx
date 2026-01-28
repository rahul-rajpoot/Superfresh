<%@ Page Title="" Language="C#" MasterPageFile="~/BOL/Locmaster.master" AutoEventWireup="true"
    CodeFile="MDSSWIDetails.aspx.cs" Inherits="LOC_MDSSWIDetails" %>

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
    <style type="text/css">
        .completionList
        {
            border: solid 1px Gray;
            margin: 0px;
            padding: 3px; /*height: 120px;*/
            overflow: auto;
            font-size: 12px;
            background-color: #FFFFFF;
            font-family: Verdana;
        }
        
        .listItem
        {
            color: #191919;
        }
        
        .itemHighlighted
        {
            background-color: #ADD6FF;
        }
        .btn-success
        {
            background: #87bb33;
        }
        .mail-btn .btn-group > .btn + .btn
        {
            margin-left: 0;
        }
        .ajax__calendar_container
        {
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
                    C & F List
                </div>
                <div class="content_pane_top_sep">
                </div>
            </div>
        </div>
    </div>
    <div class="content_pane_cont" id="contentPane">
        <div class="div_form" style="max-height: 600px;">
            <!-- BEGIN PAGE HEADER-->
          
           
                                      <style type="text/css">
                                    .tableHeading
                                    {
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
                                    .table
                                    {
                                        box-shadow: inset 0px 0px 8px #90B6D8;
                                        border: 0px solid #0099CC;
                                        font-family: Verdana;
                                        font-size: 10px;
                                        color: Black;
                                    }
                                    .button
                                    {
                                        background-image: url('../Images/but_add.gif');
                                        cursor: pointer;
                                    }
                                    .buttoncancel
                                    {
                                        background-image: url('../Images/but_cancel.gif');
                                        cursor: pointer;
                                    }
                                    .buttonsale
                                    {
                                        background-image: url('../Images/but_submit1.gif');
                                        cursor: pointer;
                                    }
                                    .buttonprint
                                    {
                                        background-image: url('../Images/buts_print.gif');
                                        cursor: pointer;
                                    }
                                    .tbody
                                    {
                                        border-color: White;
                                    }
                                </style>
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
                                    }
                                    
                                    .listItem
                                    {
                                        color: #191919;
                                    }
                                    
                                    .itemHighlighted
                                    {
                                        background-color: #ADD6FF;
                                    }
                                    .style1
                                    {
                                        color: red;
                                    }
                                    
                                    
                                    label
                                    {
                                        display: inline-block;
                                        margin-bottom: 5px;
                                        padding: 0 10px 10px 10px;
                                    }
                                    .style2
                                    {
                                        width: 30%;
                                    }
                                </style>
                                <asp:UpdatePanel ID="UpdatePanel1" runat="server">
                                    <ContentTemplate>
                                        <table width="100%">
                                             <tr>
                                                    <td align="center" colspan="2">
                                                          <asp:Label ID="Label2" runat="server" ForeColor="red" EnableViewState="false"></asp:Label>
                                                     </td>
                                                  </tr>
                                            <tr>
                                                    <td align="center" colspan="2">
                                            <table width="99%" style="border: 0px solid #389Bc5; height: 25px;" cellspacing="0"
                                                cellpadding="0">
                                                <tr>
                                                    <td align="center" width="40%" style="height: 40px">
                                                        <asp:HiddenField ID="HFlastStatus" runat="server" />
                                                    </td>
                                                    <td>
                                                    </td>
                                                    <td rowspan="2">
                                                    </td>
                                                    <td rowspan="2">
                                                    </td>
                                                 
                                                </tr>
                                            </table>

                                            <table width="99%" style="border: 0px solid #389Bc5; height: 25px;" cellspacing="0"
                                                cellpadding="0">
                                                <tr>
                                                    <td style="border-top: 1px solid #389Bc5; border-right: 1px solid #389Bc5; border-bottom: 1px solid #389Bc5;
                                                        border-left: 1px solid #389Bc5; text-align: center">
                                                        <strong>Status : </strong>
                                                    </td>
                                                    <td style="border-top: 1px solid #389Bc5; border-right: 1px solid #389Bc5; border-bottom: 1px solid #389Bc5;
                                                        text-align: center">
                                                        <a id="angrApprove" runat="server" href="#">
                                                            <asp:Label ID="lblApprove" runat="server" ForeColor="Gray" Font-Bold="true" Enabled="false"
                                                                Text="Approved"></asp:Label></a>
                                                    </td>
                                                    <td style="border-top: 1px solid #389Bc5; border-right: 1px solid #389Bc5; border-bottom: 1px solid #389Bc5;
                                                        text-align: center">
                                                        <a id="angerSend" runat="server" href="#">
                                                            <asp:Label ID="HyperLink1" runat="server" Text="Dispatch Note" Font-Bold="true" Enabled="false"
                                                                ForeColor="Gray"></asp:Label></a>
                                                    </td>
                                                    <td style="border-top: 1px solid #389Bc5; border-right: 1px solid #389Bc5; border-bottom: 1px solid #389Bc5;
                                                        text-align: center">
                                                        <a id="angerShip" runat="server" href="#">
                                                            <asp:Label ID="HyperLink2" runat="server" Text="Shipped" Font-Bold="true" Enabled="false"
                                                                ForeColor="Gray"></asp:Label></a>
                                                    </td>
                                                    <td style="border-top: 1px solid #389Bc5; border-right: 1px solid #389Bc5; border-bottom: 1px solid #389Bc5;
                                                        text-align: center">
                                                        <a id="angerrecved" runat="server" href="#">
                                                            <asp:Label ID="HyperLink3" runat="server" Text="Received" Font-Bold="true" Enabled="false"
                                                                ForeColor="Gray"></asp:Label></a>
                                                    </td>
                                                         <td style="border-top: 1px solid #389Bc5; border-right: 1px solid #389Bc5; border-bottom: 1px solid #389Bc5;
                                                        text-align: center">
                                                        <asp:LinkButton ID="HyperLink6" runat="server" Font-Bold="true" Enabled="false" ForeColor="Gray"
                                                            Text="Return Items"></asp:LinkButton>
                                                    </td>
                                                </tr>
                                            </table>
                                                         </td>
                                                  </tr>
                                             <caption>
                                                 <br />
                                                 <tr>
                                                     <td>
                                                         <table width="98%">
                                                             <tr>
                                                                 <td align="center">
                                                                     <table width="100%">
                                                                         <tr>
                                                                             <td align="center" class="style2" colspan="3"><span style="color: Red;">*</span>Consignor Details </td>
                                                                         </tr>
                                                                         <tr>
                                                                             <td align="right" class="style2">Warehouse<span class="style1">*</span> </td>
                                                                             <td align="right" style="width: 2%">: </td>
                                                                             <td align="left" style="width: 70%">
                                                                                 <asp:DropDownList ID="ddTware" runat="server" AutoPostBack="true" Font-Size="10px" OnSelectedIndexChanged="ddTware_SelectedIndexChanged" Width="200px">
                                                                                 </asp:DropDownList>
                                                                             </td>
                                                                         </tr>
                                                                         <tr>
                                                                             <td align="right" class="style2">Contact Person </td>
                                                                             <td align="right" style="width: 2%">: </td>
                                                                             <td align="left" style="width: 70%">
                                                                                 <asp:Label ID="lblcontactFP" runat="server">CP</asp:Label>
                                                                             </td>
                                                                         </tr>
                                                                         <tr>
                                                                             <td align="right" class="style2">Mobile No. </td>
                                                                             <td align="right" style="width: 2%">: </td>
                                                                             <td align="left" style="width: 70%">
                                                                                 <asp:Label ID="lblmobileF" runat="server">Mobile</asp:Label>
                                                                             </td>
                                                                         </tr>
                                                                         <tr>
                                                                             <td align="right" class="style2">Address </td>
                                                                             <td align="right" style="width: 2%">: </td>
                                                                             <td align="left" style="width: 70%">
                                                                                 <asp:Label ID="lblFAddress" runat="server">CP</asp:Label>
                                                                             </td>
                                                                         </tr>
                                                                         <tr>
                                                                             <td align="right" class="style2"></td>
                                                                             <td align="right" style="width: 2%">&nbsp; </td>
                                                                             <td align="left" style="width: 70%"></td>
                                                                         </tr>
                                                                     </table>
                                                                 </td>
                                                                 <td align="center" style="height: 30px; padding-right: 10px;">
                                                                     <table width="100%">
                                                                         <tr>
                                                                             <td align="center" class="style2" colspan="3"><span style="color: Red;">*</span>Consignee Details<asp:Label ID="lblstatetsnmessage" runat="server" ForeColor="Red"></asp:Label>
                                                                             </td>
                                                                         </tr>
                                                                         <tr>
                                                                             <td align="right" style="width: 30%">C & F<span class="style1">*</span> </td>
                                                                             <td align="right" style="width: 2%">: </td>
                                                                             <td align="left" style="width: 70%">
                                                                                 <asp:DropDownList ID="ddlMSP" runat="server" AutoPostBack="true" Font-Size="10px" OnSelectedIndexChanged="ddlMSP_SelectedIndexChanged" Width="200px">
                                                                                 </asp:DropDownList>
                                                                               
                                                                             </td>
                                                                         </tr>
                                                                         <tr>
                                                                             <td align="right" style="width: 30%">Contact Person </td>
                                                                             <td align="right" style="width: 2%">: </td>
                                                                             <td align="left" style="width: 70%">
                                                                                 <asp:Label ID="lblcontactCP" runat="server">CP</asp:Label>
                                                                             </td>
                                                                         </tr>
                                                                         <tr>
                                                                             <td align="right" style="width: 30%">Mobile No. </td>
                                                                             <td align="right" style="width: 2%">: </td>
                                                                             <td align="left" style="width: 70%">
                                                                                 <asp:Label ID="lblmobileT" runat="server">Mobile</asp:Label>
                                                                             </td>
                                                                         </tr>
                                                                         <tr>
                                                                             <td align="right" style="width: 30%">Address </td>
                                                                             <td align="right" style="width: 2%">: </td>
                                                                             <td align="left" style="width: 70%">
                                                                                 <asp:Label ID="lblCAddress" runat="server">CP</asp:Label>
                                                                             </td>
                                                                         </tr>
                                                                         <tr>
                                                                             <td align="right" style="width: 30%">Form</td>
                                                                             <td align="right" style="width: 2%">: </td>
                                                                             <td align="left" style="width: 70%">  <asp:CheckBox ID="cform" runat="server" Text="C Form" /> <asp:CheckBox ID="FForm" runat="server" Text="F Form" /></td>
                                                                         </tr>
                                                                     </table>
                                                                 </td>
                                                             </tr>
                                                         </table>
                                                     </td>
                                                 </tr>
                                                 <tr style="display: none;">
                                                     <td align="center" colspan="3">
                                                         <table style="display:none;" width="100%">
                                                             <thead>
                                                                 <tr style="background: #DDDDD7; border: 1px solid #DDDDD7; height: 25px; font-weight: bold;">
                                                                     <td align="left" colspan="4" style="width: 20%;">Select Product </td>
                                                                 </tr>
                                                             </thead>
                                                             <tbody>
                                                                 <tr>
                                                                     <td align="center" colspan="4">
                                                                         <asp:HiddenField ID="hffrom" runat="server" Value="90" />
                                                                         <asp:HiddenField ID="Hf_Sessionval" runat="server" />
                                                                         <asp:Label ID="Label1" runat="server" EnableViewState="false" ForeColor="#C00000"></asp:Label>
                                                                     </td>
                                                                 </tr>
                                                                 <tr>
                                                                     <td colspan="4">
                                                                         <table width="100%">
                                                                             <tr>
                                                                                 <td align="right" style="padding-right: 5px; width: 10%;">BARCODE : </td>
                                                                                 <td align="left" style="width: 20%;">
                                                                                     <asp:TextBox ID="txtbarcode" runat="server" AutoPostBack="true" Font-Size="9px" onkeyup="SetContextKey2()" OnTextChanged="txtbarcode_TextChanged1" placeholder="Scan BARCODE" Style="text-transform: capitalize;" Width="150px"></asp:TextBox>
                                                                                     <%--  <asp:TextBox ID="txtbarcode" runat="server" Font-Size="9px" placeholder="Scan BARCODE"
                                                                                        Width="150px" onchange="getdetailsB()" Style="text-transform: capitalize;" 
                                                                                        onkeyup="SetContextKey2()" ontextchanged="txtbarcode_TextChanged1"></asp:TextBox>--%>
                                                                                     <cc1:AutoCompleteExtender ID="AutoCompleteExtender4" runat="server" CompletionInterval="100" CompletionListCssClass="completionList" CompletionListHighlightedItemCssClass="itemHighlighted" CompletionListItemCssClass="listItem" CompletionSetCount="10" EnableCaching="false" FirstRowSelected="false" MinimumPrefixLength="2" ServiceMethod="GetBARCODEList" TargetControlID="txtbarcode" UseContextKey="true">
                                                                                     </cc1:AutoCompleteExtender>
                                                                                 </td>
                                                                                 <td align="right" colspan="1" style="padding-right: 5px; width: 10%;">SKU No.: </td>
                                                                                 <td align="left" colspan="1" style="padding-right: 5px; width: 10%;">
                                                                                     <asp:TextBox ID="txtskuno" runat="server" AutoPostBack="true" Font-Size="10px" onkeyup="SetContextKey()" OnTextChanged="txtskuno_TextChanged" placeholder="Type SKU No." Style="text-transform: capitalize;" TabIndex="1" Width="150px"></asp:TextBox>
                                                                                     <%--   <asp:TextBox ID="txtskuno" runat="server" Font-Size="10px" TabIndex="1" Width="150px"
                                                                                        onchange="getdetailsSKU()" Style="text-transform: capitalize;" onkeyup="SetContextKey()"
                                                                                        placeholder="Type SKU No." ontextchanged="txtskuno_TextChanged"></asp:TextBox>--%>
                                                                                     <cc1:AutoCompleteExtender ID="AutoCompleteExtender1" runat="server" CompletionInterval="100" CompletionListCssClass="completionList" CompletionListHighlightedItemCssClass="itemHighlighted" CompletionListItemCssClass="listItem" CompletionSetCount="10" EnableCaching="false" FirstRowSelected="false" MinimumPrefixLength="2" ServiceMethod="GetSKUNOList" TargetControlID="txtskuno" UseContextKey="true">
                                                                                     </cc1:AutoCompleteExtender>
                                                                                 </td>
                                                                                 <td align="right" colspan="1" style="padding-right: 5px; width: 10%;">Product Name : </td>
                                                                                 <td align="left" style="width: 40%">
                                                                                     <asp:TextBox ID="txtprodname" runat="server" AutoPostBack="true" Font-Size="9px" onkeyup="SetContextKey3()" OnTextChanged="txtprodname_TextChanged1" placeholder="Type Product Name" Width="300px"></asp:TextBox>
                                                                                     <%-- <asp:TextBox ID="txtprodname" runat="server" Font-Size="9px" onkeyup="SetContextKey1()"
                                                                                        placeholder="Type Product Name" Width="300px" onchange="getdetailsP()" 
                                                                                        ontextchanged="txtprodname_TextChanged1"></asp:TextBox>--%>
                                                                                     <cc1:AutoCompleteExtender ID="AutoCompleteExtender3" runat="server" CompletionInterval="100" CompletionListCssClass="completionList" CompletionListHighlightedItemCssClass="itemHighlighted" CompletionListItemCssClass="listItem" CompletionSetCount="10" EnableCaching="false" FirstRowSelected="false" MinimumPrefixLength="2" ServiceMethod="getproductList" TargetControlID="txtprodname" UseContextKey="true">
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
                                                                                 <td align="right" width="30%">Margin </td>
                                                                                 <td width="2%">: </td>
                                                                                 <td align="left" width="20%">
                                                                                     <asp:Label ID="txtmargin" runat="server"></asp:Label>
                                                                                 </td>
                                                                                 <td align="right" width="10%">MRP </td>
                                                                                 <td width="2%">: </td>
                                                                                 <td align="left" width="10%">
                                                                                     <asp:Label ID="txtmrpshow" runat="server"></asp:Label>
                                                                                 </td>
                                                                             </tr>
                                                                         </table>
                                                                     </td>
                                                                     <td align="center" style="width: 20%;">
                                                                         <table width="100%">
                                                                             <tr>
                                                                                 <td align="right" width=" 52%">Available Quantity </td>
                                                                                 <td width="4%">: </td>
                                                                                 <td align="left" width="51%">
                                                                                     <asp:TextBox ID="txtavqty" runat="server" Font-Size="10px" onpaste="return false" ReadOnly="true" Width="70px"></asp:TextBox>
                                                                                 </td>
                                                                             </tr>
                                                                         </table>
                                                                     </td>
                                                                     <td align="left" style="width: 20%;">
                                                                         <table width="100%">
                                                                             <tr>
                                                                                 <td align="right" width="10%">Quantity </td>
                                                                                 <td width="1%">: </td>
                                                                                 <td align="center" width="10%">
                                                                                     <asp:TextBox ID="txtquantity" runat="server" Font-Size="10px" onfocus="javascript:this.value='';" onpaste="return false" Width="78px"></asp:TextBox>
                                                                                     <cc1:FilteredTextBoxExtender ID="FilteredTextBoxExtender4" runat="server" TargetControlID="txtquantity" ValidChars="0123456789">
                                                                                     </cc1:FilteredTextBoxExtender>
                                                                                 </td>
                                                                                 <%-- <td width="40%" align="right">
                                                                                Unit Type
                                                                            </td>
                                                                            <td width="4%">
                                                                                :
                                                                            </td>
                                                                            <td width="52%" align="left">
                                                                                <asp:DropDownList ID="ddlunittype" runat="server" Width="100px" Font-Size="10px"
                                                                                    AutoPostBack="true">
                                                                                </asp:DropDownList>
                                                                            </td>--%>
                                                                             </tr>
                                                                         </table>
                                                                     </td>
                                                                     <td align="left" style="width: 10%;">
                                                                         <table width="100%">
                                                                             <tr>
                                                                                 <td align="center">
                                                                                     <asp:Button ID="Button1" runat="server" CssClass="btn btn-success" OnClick="Button1_Click" Text="Add" />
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
                                                         <asp:Label ID="lblerror" runat="server" EnableViewState="false" ForeColor="Red"></asp:Label>
                                                     </td>
                                                 </tr>
                                                 <tr>
                                                     <td align="center">
                                                         <table id="tblStateGrid" runat="server" width="100%">
                                                             <tr>
                                                                 <td>
                                                                     <asp:Repeater ID="StateGrid" runat="server" OnItemCommand="StateGrid_ItemCommand">
                                                                         <HeaderTemplate>
                                                                             <table id="tblDataTables" cellpadding="0" cellspacing="0" class="display format" style="width: 100%;">
                                                                                 <thead>
                                                                                     <tr>
                                                                                         <th style="width: 30px">S.No. </th>
                                                                                         <th style="width: 200px">Product Name (SKU NO.) </th>
                                                                                         <th style="width: 50px">MRP </th>
                                                                                         <th style="width: 50px">DP </th>
                                                                                         <%-- <th style="width: 50px">
                                                                                        BV
                                                                                    </th>--%>
                                                                                         <th>TEWP </th>
                                                                                         <th style="width: 100px">Tax (%) </th>
                                                                                         <th style="width: 100px">Tax Amount </th>
                                                                                         <th style="width: 100px">Require Qty. </th>
                                                                                         <th style="width: 100px">Amount </th>
                                                                                         <%--<th align="center" style="width: 50px">
                                                                                        ###
                                                                                    </th>--%>
                                                                                     </tr>
                                                                                 </thead>
                                                                            
                                                                         </HeaderTemplate>
                                                                         <ItemTemplate>
                                                                             <tr>
                                                                                 <td style="width: 30px"><%# Container.ItemIndex + 1%></td>
                                                                                 <td align="left" style="width: 100px">
                                                                                     <asp:Label ID="lblproductname" runat="server" Text='<%# Eval("Pname")%>'></asp:Label>
                                                                                     (<asp:Label ID="lblsKuno" runat="server" Text='<%# Eval("Pcode")%>'></asp:Label>
                                                                                     )
                                                                                     <asp:Label ID="lblpid" runat="server" Text='<%# Eval("PID")%>' Visible="false"></asp:Label>
                                                                                 </td>
                                                                                 <td align="right" style="width: 50px">
                                                                                     <asp:Label ID="lblMRP" runat="server" Text='<%# Eval("MRP","{0:f}") %>'></asp:Label>
                                                                                 </td>
                                                                                 <td align="right" style="width: 50px">
                                                                                     <asp:Label ID="lbldp" runat="server" Text='<%# Eval("DP","{0:f}") %>'></asp:Label>
                                                                                 </td>
                                                                                 <%-- <td align="right" style="width: 50px">
                                                                                <asp:Label ID="lblbv" runat="server" Text='<%# Eval("BV","{0:f}") %>'></asp:Label>
                                                                                <asp:Label ID="lblptcid" runat="server" Text='<%# Eval("ptcid") %>' Visible="false"></asp:Label>
                                                                                
                                                                            </td>--%>
                                                                                 <td align="right" style="width: 50px">
                                                                                     <asp:Label ID="lblPrice" runat="server" Text='<%# Eval("FP","{0:f}") %>'></asp:Label>
                                                                                 </td>
                                                                                 <td align="right" style="width: 100px">
                                                                                     <asp:Label ID="showTaxType" runat="server" Text='<%# Eval("TaxrateShow") %>'></asp:Label>
                                                                                     <asp:Label ID="lbltaxrate" runat="server" Text='<%# Eval("TaxRate") %>' Visible="false"></asp:Label>
                                                                                     <asp:Label ID="lbltaxhead" runat="server" Text='<%# Eval("TaxHead") %>' Visible="false"></asp:Label>
                                                                                 </td>
                                                                                 <td align="right" style="width: 100px">
                                                                                     <asp:Label ID="lbltaxAmount" runat="server" Text='<%# Eval("TaxAmount","{0:f}") %>' Visible="true"></asp:Label>
                                                                                 </td>
                                                                                 <td align="right" style="width: 50px">
                                                                                     <asp:TextBox ID="txtquantity" runat="server" AutoPostback="true" OnTextChanged="txtquantity_TextChanged" Text='<%# Eval("QTy") %>' Width="50px"></asp:TextBox>
                                                                                     <cc1:FilteredTextBoxExtender ID="FilteredTextBoxExtender2" runat="server" FilterType="Numbers" TargetControlID="txtquantity">
                                                                                     </cc1:FilteredTextBoxExtender>
                                                                                 </td>
                                                                                 <td align="right" style="width: 100px">
                                                                                     <asp:Label ID="lbltotalAmount" runat="server" Text='<%# Eval("totalmrp","{0:f}") %>' Visible="true"></asp:Label>
                                                                                 </td>
                                                                             </tr>
                                                                         </ItemTemplate>
                                                                         <FooterTemplate>
                                                                             </tbody>
                                                                             </table>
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
                                                                 <td style="border-bottom: #389Bc5 1px solid; width: 1000px;">&nbsp; &nbsp; </td>
                                                             </tr>
                                                             <tr>
                                                                 <td align="right" style="width: 100%;">
                                                                     <table id="TB1" runat="server" cellpadding="0" cellspacing="0" style="width: 100%;
                                                                    font-family: Verdana; font-size: x-small; border-bottom: 1px solid">
                                                                         <tr>
                                                                             <td align="right" style="width: 80%; border-top: 1px solid #4DA7C4; height: 25px"><strong>Total TEWP (Rs.)</strong> </td>
                                                                             <td align="left" axis="left" style="width: 2%; border-top: 1px solid #4DA7C4;">: </td>
                                                                             <td align="right" colspan="2" style="width: 18%; border-top: 1px solid #4DA7C4;">
                                                                                 <asp:Label ID="lblSubT" runat="server" Text="0.00"></asp:Label>
                                                                             </td>
                                                                         </tr>
                                                                         <tr>
                                                                             <td align="right" style="width: 80%; height: 25px;"><strong>(+) Tax Amount (Rs.)</strong> </td>
                                                                             <td align="left" axis="left" style="width: 2%;">: </td>
                                                                             <td align="left"></td>
                                                                             <td align="right">
                                                                                 <asp:Label ID="lblTax" runat="server" Text="0.00"></asp:Label>
                                                                             </td>
                                                                         </tr>
                                                                         <tr style="display:none;">
                                                                             <td align="right" style="width: 80%; height: 25px;"><strong>(-) Paid Tax Amount (Rs.)</strong> </td>
                                                                             <td align="left" axis="left" style="width: 2%;">: </td>
                                                                             <td align="left">
                                                                                 <asp:TextBox ID="txtPaidTax" runat="server" AutoPostBack="true" OnTextChanged="txtPaidTax_TextChanged" Width="60px">00</asp:TextBox>
                                                                                 <cc1:FilteredTextBoxExtender ID="FilteredTextBoxExtender1" runat="server" TargetControlID="txtPaidTax" ValidChars="01.23456789">
                                                                                 </cc1:FilteredTextBoxExtender>
                                                                             </td>
                                                                             <td align="right">
                                                                                 <asp:Label ID="lbltaxPaid" runat="server" Text="0.00"></asp:Label>
                                                                             </td>
                                                                         </tr>
                                                                         <tr>
                                                                             <td align="right" style="width: 80%; height: 25px"><strong style="color: Blue;">Total Net (Rs.)&nbsp; </strong></td>
                                                                             <td align="left" axis="left" style="width: 2%;">: </td>
                                                                             <td align="right" colspan="2" style="width: 18%;">
                                                                                 <asp:Label ID="lbltotalnet" runat="server" Width="71px">0.00</asp:Label>
                                                                             </td>
                                                                         </tr>
                                                                         <tr>
                                                                             <td align="right" style="width: 80%; height: 25px"><strong>Shipping/Handling Charge (Rs.)&nbsp; </strong></td>
                                                                             <td align="left" axis="left" style="width: 2%;">: </td>
                                                                             <td align="left">
                                                                                 <asp:TextBox ID="txthandling" runat="server" AutoPostBack="true" OnTextChanged="txthandling_TextChanged" Width="70px">0</asp:TextBox>
                                                                                 <cc1:FilteredTextBoxExtender ID="FilteredTextBoxExtender2" runat="server" TargetControlID="txthandling" ValidChars="01.23456789">
                                                                                 </cc1:FilteredTextBoxExtender>
                                                                             </td>
                                                                             <td align="right">
                                                                                 <asp:Label ID="lblhandling" runat="server" Text="0.00"></asp:Label>
                                                                             </td>
                                                                         </tr>
                                                                         <tr>
                                                                             <td align="right" style="width: 80%; height: 25px"><strong>Grand Total (Rs.)</strong> </td>
                                                                             <td align="left" axis="left" style="width: 2%;">: </td>
                                                                             <td align="right" colspan="2" style="width: 18%; color: Black">
                                                                                 <asp:Label ID="lblGT" runat="server" Width="71px">0.00</asp:Label>
                                                                             </td>
                                                                         </tr>
                                                                     </table>
                                                                 </td>
                                                             </tr>
                                                             <tr style="background: #DDDDD7; border: 1px solid #DDDDD7; height: 25px; font-weight: bold;">
                                                                 <td></td>
                                                             </tr>
                                                             <tr>
                                                                 <td align="center">
                                                                     <table width="100%">
                                                                         <tr>
                                                                             <td align="right" colspan="6" style="height: 5px">&nbsp; </td>
                                                                         </tr>
                                                                         <tr>
                                                                             <td align="right" style="width: 100px; height: 32px"><span style="color: Red;">*</span>Remark </td>
                                                                             <td style="width: 3px; height: 32px">: </td>
                                                                             <td align="left" style="width: 100px; height: 32px">
                                                                                 <asp:TextBox ID="txtremark" runat="server" Height="80px" TabIndex="15" TextMode="MultiLine" Width="200px"></asp:TextBox>
                                                                             </td>
                                                                             <td align="right" style="width: 150px; height: 32px"><span style="color: Red;">*</span>Term &amp; Condition </td>
                                                                             <td style="width: 3px; height: 32px">: </td>
                                                                             <td align="left" style="width: 100px; height: 32px">
                                                                                 <asp:TextBox ID="txtTerms" runat="server" Height="80px" TabIndex="16" TextMode="MultiLine" Width="200px"></asp:TextBox>
                                                                             </td>
                                                                         </tr>
                                                                         <tr>
                                                                             <td align="right" style="width: 100px; height: 32px"><span style="color: Red;">*</span>Order Status </td>
                                                                             <td style="width: 3px; height: 32px">: </td>
                                                                             <td align="left" style="width: 100px; height: 32px">
                                                                                 <asp:DropDownList ID="ddlOrderStatus" runat="server">
                                                                                 </asp:DropDownList>
                                                                             </td>
                                                                             <td align="right" style="width: 150px; height: 32px"></td>
                                                                             <td style="width: 3px; height: 32px"></td>
                                                                             <td align="left" style="width: 100px; height: 32px"></td>
                                                                         </tr>
                                                                     </table>
                                                                 </td>
                                                             </tr>
                                                             <tr>
                                                                 <td align="center">&nbsp;<asp:Label ID="lblMsg" runat="server" EnableViewState="false" ForeColor="#C00000"></asp:Label>
                                                                 </td>
                                                             </tr>
                                                             <tr>
                                                                 <td align="center">
                                                                     <table cellpadding="0" cellspacing="0" class="infoTable" style="width: 100%; box-shadow: inset 0px 0px 8px #90B6D8;
                                                                    border-radius: 10px;">
                                                                         <tr>
                                                                             <td align="left" style="padding: 20px;">
                                                                                 <table width="100%">
                                                                                     <thead>
                                                                                         <tr>
                                                                                             <td align="center"><b>Related Documents</b>
                                                                                                 <hr />
                                                                                             </td>
                                                                                         </tr>
                                                                                     </thead>
                                                                                     <thead>
                                                                                         <tr style="background: #DDDDD7; border: 1px solid #DDDDD7; height: 25px; font-weight: bold;">
                                                                                             <td align="center">
                                                                                                 <div id="divfordispatch" runat="server" style="color: Red; text-align: left;" visible="false">
                                                                                                     <asp:HyperLink ID="HpDispatch" runat="server" Text="Create Disdpatch Note" Visible="false"></asp:HyperLink>
                                                                                                 </div>
                                                                                             </td>
                                                                                         </tr>
                                                                                     </thead>
                                                                                     <tbody>
                                                                                         <tr>
                                                                                             <td align="left" style="width: 100%;">
                                                                                                 <asp:GridView ID="GridView1" runat="server" AllowPaging="true" AutoGenerateColumns="false" EmptyDataText="Pending Dispatch !!" GridLines="Both" HeaderStyle-CssClass="header" HorizontalAlign="Left" OnRowDataBound="GridView1_RowDataBound" PagerStyle-CssClass="repEven" PagerStyle-HorizontalAlign="Center" PageSize="10" Width="50%">
                                                                                                     <Columns>
                                                                                                         <asp:TemplateField HeaderText="Sl.No.">
                                                                                                             <ItemTemplate>
                                                                                                                 <%# Container.DataItemIndex+1 %>
                                                                                                             </ItemTemplate>
                                                                                                         </asp:TemplateField>
                                                                                                         <asp:TemplateField HeaderText="D.No.">
                                                                                                             <ItemTemplate>
                                                                                                                 <a id="angrHyperdispatch" runat="server"><%# Eval("NoteCode")%>
                                                                                                                 <asp:Label ID="lblredeid" runat="server" Text='<%# Eval("RE_DE_ID")%>' Visible="false"></asp:Label>
                                                                                                                 <asp:Label ID="lblNoteCode" runat="server" Text='<%# Eval("NoteCode")%>' Visible="false"></asp:Label>
                                                                                                                 </a>
                                                                                                             </ItemTemplate>
                                                                                                         </asp:TemplateField>
                                                                                                         <asp:TemplateField HeaderText="Shipped">
                                                                                                             <ItemTemplate>
                                                                                                                 <a id="angrHypership" runat="server">
                                                                                                                 <asp:Label ID="lblship" runat="server" Target="_blank" Text="Generate"></asp:Label>
                                                                                                                 </a>
                                                                                                             </ItemTemplate>
                                                                                                             <ItemStyle HorizontalAlign="Center" />
                                                                                                         </asp:TemplateField>
                                                                                                         <asp:TemplateField HeaderText="Invoice">
                                                                                                             <ItemTemplate>
                                                                                                                 <a id="grdAnchorInvoice" runat="server" rel="gb_page_center[1000,800]">
                                                                                                                 <asp:Label ID="lblinvoice" runat="server"></asp:Label>
                                                                                                                 </a>
                                                                                                             </ItemTemplate>
                                                                                                             <ItemStyle HorizontalAlign="Center" />
                                                                                                         </asp:TemplateField>
                                                                                                         <asp:TemplateField HeaderText="Receiving Note">
                                                                                                             <ItemTemplate>
                                                                                                                 <a id="angrHyperrev" runat="server" target="_blank">
                                                                                                                 <asp:Label ID="HpyLinkofReceiving" runat="server" Text="Generate"></asp:Label>
                                                                                                                 </a>
                                                                                                             </ItemTemplate>
                                                                                                             <ItemStyle HorizontalAlign="Center" />
                                                                                                         </asp:TemplateField>
                                                                                                         <asp:TemplateField HeaderText="Status">
                                                                                                             <ItemTemplate>
                                                                                                                 <asp:Label ID="lblstatus" runat="server" Text='<%# Eval("Status") %>'></asp:Label>
                                                                                                             </ItemTemplate>
                                                                                                             <ItemStyle HorizontalAlign="Center" />
                                                                                                         </asp:TemplateField>
                                                                                                     </Columns>
                                                                                                     <FooterStyle CssClass="repEven" />
                                                                                                     <HeaderStyle CssClass="repHeader" Wrap="False" />
                                                                                                     <RowStyle CssClass="repOdd" />
                                                                                                     <AlternatingRowStyle CssClass="repEven" />
                                                                                                 </asp:GridView>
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
                                                                 <td align="center">
                                                                     <asp:Literal ID="Literal1" runat="server" Visible="false"></asp:Literal>
                                                                     <asp:Label ID="Toltips" runat="server" Visible="false"></asp:Label>
                                                                 </td>
                                                             </tr>
                                                             <tr>
                                                                 <td align="center" style="height: 25px;">
                                                                     <asp:HiddenField ID="HiddenField1" runat="server" />
                                                                        <asp:ImageButton ID="btnsubmit" runat="server" ImageURL="images/but_submit.GIF"  
                                                                    OnClick="btnsubmit_Click" TabIndex="10"   ></asp:ImageButton>
                                                                &nbsp;<asp:ImageButton ID="btncancel1" runat="server" ImageURL="images/but_cancel.GIF" 
                                                                    OnClick="btncancel1_Click" TabIndex="18"></asp:ImageButton>
                                                                 </td>
                                                             </tr>
                                                         </table>
                                                     </td>
                                                 </tr>
                                             </caption>
                                        </table>
                                    </ContentTemplate>
                                </asp:UpdatePanel>
                            </div>
                       
    </div>
</asp:Content>
