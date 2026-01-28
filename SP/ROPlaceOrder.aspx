<%@ Page Title="" Language="C#" MasterPageFile="~/SP/dynamicBF.master" AutoEventWireup="true" CodeFile="ROPlaceOrder.aspx.cs" Inherits="SP_ROPlaceOrder" %>

<%@ Register Assembly="AjaxControlToolkit" Namespace="AjaxControlToolkit" TagPrefix="cc1" %>
<asp:Content ID="Content1" ContentPlaceHolderID="ContentPlaceHolder1" runat="Server">
    <script type="text/javascript" src="http://ajax.googleapis.com/ajax/libs/jqueryui/1.8.1/jquery-ui.min.js"></script>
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
    </style>
    <script>

        function getdetailsP() {

            var BRID = '0';
            var BRID = '';
            BRID = $get("<%=Hf_Sessionval.ClientID %>").value;
            var SubRATE = '';
            var BRIDSTATEID = '';
            var ComsubId = '';
            var BARCODE = '';

            var SKUNO = '';

            var PNAME = document.getElementById('<%= txtproductname.ClientID%>').value;
            PNAME = PNAME.replace("'", "@");
            getPendingdispatch(BRID, BARCODE, SKUNO, PNAME, SubRATE, BRIDSTATEID, ComsubId);

        }
        function getdetailsB() {

            var BRID = '0';
            var BRID = '';
            BRID = $get("<%=Hf_Sessionval.ClientID %>").value;
            var SubRATE = '';
            var BRIDSTATEID = '';
            var ComsubId = '';
            var BARCODE = document.getElementById('<%= txtbarcode.ClientID%>').value;

            var SKUNO = '';

            var PNAME = '';

            getPendingdispatch(BRID, BARCODE, SKUNO, PNAME, SubRATE, BRIDSTATEID, ComsubId);

        }
        function getdetailsSKU() {

            var BRID = '0';
            var BRID = '';
            BRID = $get("<%=Hf_Sessionval.ClientID %>").value;
            var SubRATE = '';
            var BRIDSTATEID = '';
            var ComsubId = '';
            var BARCODE = '';

            var SKUNO = $('#ctl00_ContentPlaceHolder1_txtskuno').val();// document.getElementById('<%= txtskuno.ClientID%>').value;

            var PNAME = '';

            getPendingdispatch(BRID, BARCODE, SKUNO, PNAME, SubRATE, BRIDSTATEID, ComsubId);

        }
        function getPendingdispatch(BRID1, BARCODE1, SKUNO1, PNAME1, SubRATE1, BRIDSTATEID1, ComsubId1) {

            jQuery.ajax({
                type: "POST",
                url: "getSellerData.asmx/GetPDetailsReqOrder",

                data: "{brID:'" + BRID1 + "', pName:'" + PNAME1 + "', brcoDE:'" + BARCODE1 + "', SKUno:'" + SKUNO1 + "', MSUBRATE:'" + SubRATE1 + "', brIDStateID:'" + BRIDSTATEID1 + "', ComSUBID:'" + ComsubId1 + "'}",

                contentType: "application/json; charset=utf-8",
                dataType: "json",
                success: Pdetails1,
                error: function (xhr, status, error) {

                }
            });
        }
        function Pdetails1(msg) {

            var jsonData = msg.d;

            jQuery("#<%=txtbarcode.ClientID%>").val(jsonData[0].pBarcode);
            jQuery("#<%=txtskuno.ClientID%>").val(jsonData[0].Pcode);
            jQuery("#<%=txtproductname.ClientID%>").val(jsonData[0].pName);


        }


    </script>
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
    <div class="content_pane_cont" id="contentPane">
        <div align="center" style="width: 100%">
            <table border="0" cellpadding="0" cellspacing="0" width="100%" style="font-size: 11px;">
                <tr>
                    <td align="center" style="height: 25px;">
                        <asp:UpdateProgress ID="UpdateProgress1" runat="server" AssociatedUpdatePanelID="d">
                            <ProgressTemplate>
                                <img src="../image/progress new.gif" />
                            </ProgressTemplate>
                        </asp:UpdateProgress>
                    </td>
                </tr>
                <tr>
                    <td align="center">
                        <asp:UpdatePanel ID="d" runat="server">
                            <ContentTemplate>
                                <table border="0" cellpadding="0" cellspacing="0" width="100%" style="text-align: center;">
                                    <tr>
                                        <td align="left" style="padding-left: 25px; height: 35px;">
                                             <asp:HiddenField ID="Hf_Sessionval" runat="server" />
                                        </td>
                                    </tr>
                                    <tr>
                                        <td align="center">
                                            <table id="Table1" runat="server" class="infoTable" visible="false" style="width: 100%;
                                                box-shadow: inset 0px 0px 8px #90B6D8; border-radius: 10px;">
                                                
                                                <tr>
                                                    <td align="center" colspan="3">
                                                        <table id="tbladd" runat="server" width="100%">
                                                          
                                                            <tbody>
                                                                <tr>
                                                                    <td colspan="4" align="center">
                                                                        <table width="100%">
                                                                            <thead>
                                                                            </thead>
                                                                            <tbody>
                                                                                <tr>
                                                                                    <td colspan="4">
                                                                                        <table width="100%">
                                                                                            <tr>
                                                                                                <td align="right" style="padding-right: 5px; width: 10%;">
                                                                                                    BARCODE :
                                                                                                </td>
                                                                                                <td align="left" colspan="3" style="width: 20%;">
                                                                                                    <asp:TextBox ID="txtbarcode" runat="server" Font-Size="12px" placeholder="Scan BARCODE"
                                                                                                        Width="150px" onchange="getdetailsB()" Style="text-transform: capitalize;" onkeyup="SetContextKey2()"></asp:TextBox>
                                                                                                    <cc1:AutoCompleteExtender ServiceMethod="GetBARCODEList" MinimumPrefixLength="2"
                                                                                                        CompletionInterval="100" EnableCaching="false" CompletionSetCount="10" TargetControlID="txtbarcode"
                                                                                                        UseContextKey="true" ID="AutoCompleteExtender4" runat="server" FirstRowSelected="false"
                                                                                                        CompletionListCssClass="completionList" CompletionListHighlightedItemCssClass="itemHighlighted"
                                                                                                        CompletionListItemCssClass="listItem">
                                                                                                    </cc1:AutoCompleteExtender>
                                                                                                </td>
                                                                                                <td align="right" colspan="1" style="padding-right: 5px; width: 10%;">
                                                                                                    SKU No.:
                                                                                                </td>
                                                                                                <td align="left" colspan="1" style="padding-right: 5px; width: 10%;">
                                                                                                    <asp:TextBox ID="txtskuno" runat="server" Font-Size="12px" TabIndex="1" Width="150px"
                                                                                                        onchange="getdetailsSKU()" Style="text-transform: capitalize;" onkeyup="SetContextKey()"
                                                                                                        placeholder="Type SKU No."></asp:TextBox>
                                                                                                    <cc1:AutoCompleteExtender ServiceMethod="GetSKUNOList" MinimumPrefixLength="2" CompletionInterval="100"
                                                                                                        EnableCaching="false" CompletionSetCount="10" TargetControlID="txtskuno" UseContextKey="true"
                                                                                                        ID="AutoCompleteExtender1" runat="server" FirstRowSelected="false" CompletionListCssClass="completionList"
                                                                                                        CompletionListHighlightedItemCssClass="itemHighlighted" CompletionListItemCssClass="listItem">
                                                                                                    </cc1:AutoCompleteExtender>
                                                                                                </td>
                                                                                                <td align="right" colspan="1" style="padding-right: 5px; width: 10%;">
                                                                                                    Product Name :
                                                                                                </td>
                                                                                                <td colspan="1" align="left" style="width: 30%">
                                                                                                    <asp:TextBox ID="txtproductname" runat="server" Font-Size="12px" onkeyup="SetContextKey1()"
                                                                                                        placeholder="Type Product Name" Width="300px" onchange="getdetailsP()"></asp:TextBox>
                                                                                                    <cc1:AutoCompleteExtender ServiceMethod="getproductList" MinimumPrefixLength="2"
                                                                                                        CompletionInterval="100" EnableCaching="false" CompletionSetCount="10" TargetControlID="txtproductname"
                                                                                                        UseContextKey="true" ID="AutoCompleteExtender3" runat="server" FirstRowSelected="false"
                                                                                                        CompletionListCssClass="completionList" CompletionListHighlightedItemCssClass="itemHighlighted"
                                                                                                        CompletionListItemCssClass="listItem">
                                                                                                    </cc1:AutoCompleteExtender>
                                                                                                </td>
                                                                                                <td align="right" colspan="1" style="padding-right: 5px; width: 10%;">
                                                                                                    Quantity :
                                                                                                </td>
                                                                                                <td align="right" colspan="1" style="padding-right: 5px; width: 10%;">
                                                                                                    <asp:TextBox ID="txtquantity" onpaste="return false" runat="server" onfocus="javascript:this.value='';"
                                                                                                        Font-Size="12px" Width="78px"></asp:TextBox>
                                                                                                    <cc1:FilteredTextBoxExtender ID="FilteredTextBoxExtender4" runat="server" TargetControlID="txtquantity"
                                                                                                        ValidChars="0123456789">
                                                                                                    </cc1:FilteredTextBoxExtender>
                                                                                                </td>
                                                                                                <td colspan="1" align="left" style="width: 40%">
                                                                                                    <asp:ImageButton ID="ImageButton3" runat="server" CssClass="button" ImageUrl="~/images/but_add.gif"
                                                                                                        OnClick="ImageButton3_Click" />
                                                                                                </td>
                                                                                            </tr>
                                                                                        </table>
                                                                                    </td>
                                                                                </tr>
                                                                            </tbody>
                                                                        </table>
                                                                        <asp:Label ID="Label1" runat="server" ForeColor="#C00000" EnableViewState="false"></asp:Label>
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
                                                        <asp:Repeater ID="StateGrid" runat="server" OnItemCommand="StateGrid_ItemCommand" OnItemDataBound="StateGrid_ItemDataBound1">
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
                                                                          
                                                                            <th style="width: 100px">
                                                                                BV
                                                                            </th>
                                                                          <%--  <th style="width: 100px">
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
                                                                            </th>--%>
                                                                            <th style="width: 100px">
                                                                                Quantity In Stock
                                                                            </th>
                                                                            <th style="width: 100px">
                                                                                Require Qty.
                                                                            </th>
                                                                             <th align="center" style="width: 50px">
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
                                                                   <%-- <td align="right" style="width: 50px">
                                                                        <asp:Label ID="lbloffer" runat="server" Text='<%# Eval("OfferPrice","{0:f}") %>'></asp:Label>
                                                                    </td>--%>
                                                                    <td align="right" style="width: 50px">
                                                                        <asp:Label ID="lbldp" runat="server" Text='<%# Eval("DP","{0:f}") %>'></asp:Label>
                                                                    </td>
                                                                   
                                                                    <td align="right" style="width: 50px">
                                                                        <asp:Label ID="lblfp" runat="server" Text='<%# Eval("BV","{0:f}") %>'></asp:Label>
                                                                    </td>
                                                                   <%-- <td align="right" style="width: 50px">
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
                                                                    </td>--%>
                                                                    <td align="right" style="width: 50px">
                                                                        <asp:Label ID="lblQS" runat="server" Text='<%# Eval("QuantityInStock") %>'></asp:Label>
                                                                    </td>
                                                            <td align="right" style="width: 50px">
                                                                        <asp:TextBox ID="TextBox1" runat="server" Width="50px" AutoPostBack="true" Text='<%# Eval("requestQTY") %>' OnTextChanged="txtquantity_TextChanged"></asp:TextBox>
                                                                        <cc1:FilteredTextBoxExtender ID="FilteredTextBoxExtender2" TargetControlID="TextBox1"
                                                                            FilterType="Numbers" runat="server">
                                                                        </cc1:FilteredTextBoxExtender>
                                                                    </td> 
                                                                    <td align="right" style="width: 50px">
                                                                        <asp:Label ID="lbltotalfranchissAmount" runat="server"  >0</asp:Label>
                                                                    </td>
                                                                    <td align="center" style="width: 50px">
                                                                        <asp:Button ID="DE1" runat="server" Text="Remove" CommandArgument='<%# DataBinder.Eval(Container,"ItemIndex")%>'
                                                                            CommandName="Delete" />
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
                                                                <td colspan="8">
                                                                </td>
                                                                 
                                                            </tr>
                                                        </table>
                                                    </td>
                                                </tr>
                                                <tr>
                                                    <td style="height: 30px;">
                                                        <table id="FIELDSET1" runat="server" style="width: 100%;">
                                                            <tr>
                                                                <td align="center" colspan="6">
                                                                    &nbsp;<asp:Label ID="lblMsg" Font-Size="12px" runat="server" ForeColor="#C00000"
                                                                        EnableViewState="false"></asp:Label>
                                                                </td>
                                                            </tr>
                                                            <tr>
                                                                <td colspan="6" align="right" style="padding-right: 100px; ">
                                                                    Total MRP&nbsp;:&nbsp;<asp:Label ID="lbltotalMRP" Font-Size="12px" runat="server"
                                                                        Style="font-weight: 700">0.0</asp:Label>
                                                                </td>
                                                            </tr>
                                                            <tr>
                                                                <td colspan="6" align="right" style="padding-right: 100px; ">
                                                                    Total DP&nbsp;:&nbsp;<asp:Label ID="lbltotalmargin" Font-Size="12px" runat="server"
                                                                        Style="font-weight: 700">0.0</asp:Label>
                                                                </td>
                                                            </tr>
                                                              <tr>
                                                                <td colspan="6" align="center">
                                                                  <table id="tabdetails" runat="server" visible="false" width="100%">
                                          
                                                                     <tr>
                                                    <td align="left" colspan="6"  >
                                                        <hr>
                                                        Payment Details :
                                                        <hr />
                                                    </td>
                                                </tr>
                                                <tr id="Tr1" runat="server" visible="true">
                                                    <td align="right" style="width: 18%; ">
                                                        Amount<span class="style1">*</span>
                                                    </td>
                                                    <td align="center" style="width: 2%;">
                                                        :
                                                    </td>
                                                    <td align="left" style="width: 30%;">
                                                        <asp:TextBox ID="txtamount" runat="server"  Width="163px"></asp:TextBox>
                                                        <cc1:FilteredTextBoxExtender ID="FilteredTextBoxExtender1" runat="server" TargetControlID="txtamount"
                                                            ValidChars="0.123456789">
                                                        </cc1:FilteredTextBoxExtender>
                                                    </td>
                                                    <td align="right" style="width: 18%; ">
                                                        Mode of Payment<span class="style1">*</span>
                                                    </td>
                                                    <td align="center" style="width: 2%; height: 27px; font-weight: 100;">
                                                        :
                                                    </td>
                                                    <td align="left" style="width: 30%;">
                                                        <asp:DropDownList ID="ddlmodeofpayment" runat="server" AutoPostBack="true" Style="width: 165px;
                                                          " OnSelectedIndexChanged="ddlmodeofpayment_SelectedIndexChanged">
                                                            <asp:ListItem Value="0">-- Mode --</asp:ListItem>
                                                            <asp:ListItem Value="BankDeposit">Bank Deposit</asp:ListItem>
                                                            <asp:ListItem Value="Transfer">Bank Transfer</asp:ListItem>
                                                             <asp:ListItem Value="Geteway">Payment Gateway</asp:ListItem>
                                                            <asp:ListItem Value="Cash">Cash</asp:ListItem>
                                                            <asp:ListItem Value="Cheque">Cheque</asp:ListItem>
                                                            <asp:ListItem Value="Draft">Demand Draft</asp:ListItem>
                                                        </asp:DropDownList>
                                                    </td>
                                                </tr>
                                                <tr id="trbank" runat="server" visible="false">
                                                    <td align="right" style="width: 18%; ">
                                                        Bank Name<span class="style1">*</span>
                                                    </td>
                                                    <td align="center" style="width: 2%;">
                                                        :
                                                    </td>
                                                    <td align="left" style="width: 30%;">
                                                        <asp:TextBox ID="txtbankname" runat="server"   Width="163px"></asp:TextBox>
                                                    </td>
                                                    <td align="right" style="width: 18%;  ">
                                                        Reference No.<span class="style1">*</span>
                                                    </td>
                                                    <td align="center" style="width: 2%; height: 27px; font-weight: 100;">
                                                        :
                                                    </td>
                                                    <td align="left" style="width: 30%;">
                                                        <asp:TextBox ID="txtreferno" runat="server"  Width="163px"></asp:TextBox>
                                                    </td>
                                                </tr>
                                                <tr id="Tr4" runat="server" visible="true">
                                                    <td align="right" style="width: 18%; ">
                                                        Payment Date<span class="style1">*</span>
                                                    </td>
                                                    <td align="center" style="width: 2%;">
                                                        :
                                                    </td>
                                                    <td align="left" style="width: 30%;">
                                                        <asp:TextBox ID="txtdate" runat="server" Width="100px"></asp:TextBox>
                                                        <asp:ImageButton ID="ImageButton2" runat="server" ImageUrl="~/images/Calendar.gif"
                                                            OnClientClick="return false" return="false"   ></asp:ImageButton>
                                                        <cc1:CalendarExtender ID="CalendarExtender1" runat="server" Format="dd/MM/yyyy" PopupButtonID="ImageButton2"
                                                            TargetControlID="txtdate">
                                                        </cc1:CalendarExtender>
                                                    </td>
                                                    <td align="right" style="width: 18%; ">
                                                        Transfer By<span class="style1">*</span>
                                                    </td>
                                                    <td align="center" style="width: 2%; height: 27px; font-weight: 100; ">
                                                        :
                                                    </td>
                                                    <td align="left" style="width: 30%;">
                                                        <asp:TextBox ID="txttransferby" runat="server"  Width="163px"></asp:TextBox>
                                                    </td>
                                                </tr>
                                                <tr id="Tr2" runat="server" visible="true">
                                                    <td align="right" style="width: 18%; ">
                                                        Transaction Status<span class="style1">*</span>
                                                    </td>
                                                    <td align="center" style="width: 2%;">
                                                        :
                                                    </td>
                                                    <td align="left" style="width: 30%;">
                                                        <asp:RadioButtonList ID="radioTRstatus" runat="server"   Enabled="false" RepeatDirection="Horizontal">
                                                            <asp:ListItem Value="Confirmed">Confirm</asp:ListItem>
                                                            <asp:ListItem Value="Pending" Selected="True">Pending</asp:ListItem>
                                                            <asp:ListItem Value="Reject">Reject</asp:ListItem>
                                                        </asp:RadioButtonList>
                                                    </td>
                                                    <td align="right" style="width: 18%;  ">
                                                        Desc.<span class="style1">*</span>
                                                    </td>
                                                    <td align="center" style="width: 2%; height: 27px; font-weight: 100; ">
                                                        :
                                                    </td>
                                                    <td align="left" style="width: 30%;">
                                                        <asp:TextBox ID="txtdesc" runat="server"   TextMode="MultiLine" Height="35px"
                                                            Width="163px"></asp:TextBox>
                                                    </td>
                                                </tr>
                                                                      <tr>
                                                                          <td align="center" colspan="6">
                                                                              <asp:ImageButton ID="PaymentButton" runat="server" ImageUrl="~/images/but_submit.gif" OnClick="PaymentButton_Click"
                                      />
                                &nbsp; &nbsp;
                                <asp:ImageButton ID="CancelPayment" runat="server" ImageUrl="~/images/but_reset.gif"
                                     />

                                                                          </td>

                                                                      </tr>
                                                                  </table>
                                                                </td>
                                                            </tr>
                                                            <tr>
                                                                <td align="center" colspan="6">
                                                                    <asp:ValidationSummary ID="ValidationSummary1" runat="server" ShowMessageBox="True"
                                                                        ShowSummary="False" ValidationGroup="g1" />
                                                                </td>
                                                            </tr>
                                                            <tr id="trsumitRO" runat="server">
                                                                <td colspan="6" align="center" style="height: 25px;">
                                                                    <asp:HiddenField ID="HiddenField1" runat="server" />
                                                                    <asp:ImageButton ID="btnsubmit" runat="server" ImageUrl="~/sp/images/but_place_order.jpg"
                                                                        OnClick="btnsubmit_Click2" />
                                                                    &nbsp; &nbsp;
                                                                    <asp:ImageButton ID="btncancel1" runat="server" ImageUrl="~/images/but_cancel.gif"
                                                                        OnClick="btncancel1_Click" />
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

