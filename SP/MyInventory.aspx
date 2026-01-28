<%@ Page Title="" Language="C#" MasterPageFile="~/SP/dynamicBF.master" AutoEventWireup="true"
    CodeFile="MyInventory.aspx.cs" Inherits="HO_BranchInventry" EnableEventValidation="false" %>

<%@ Register Assembly="AjaxControlToolkit" Namespace="AjaxControlToolkit" TagPrefix="cc1" %>
<asp:Content ID="Content1" ContentPlaceHolderID="ContentPlaceHolder1" runat="Server">
    <script type="text/javascript" src="http://ajax.googleapis.com/ajax/libs/jqueryui/1.8.1/jquery-ui.min.js"></script>
    <script src="js/table2excel.js"></script>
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
            z-index: 1050;
        }
        
        .listItem
        {
            color: #191919;
        }
        
        .itemHighlighted
        {
            background-color: #ADD6FF;
        }
        .ajax__calendar .ajax__calendar_container
        {
            z-index: 1100;
        }
    </style>
    <script type="text/javascript">
        function SetContextKeymul() {
            $find('<%=AutoCompleteExtender1.ClientID%>').set_contextKey($get("<%=ddlcategory1.ClientID %>").value);
        }
        
    </script>
    <script type="text/javascript">
        function isNumberKey(evt) {
            var charCode = (evt.which) ? evt.which : event.keyCode
            if (charCode > 31 && (charCode < 48 || charCode > 57)) {
                alert("Please Enter Only Numeric Value:");
                return false;
            }

            return true;

        }
        function Exportexcel() {
            var temtablem = $('#tblDataTables').clone();
            $(temtablem).find('tr').each(function (i) {
                $(this).find('th:eq(8)').remove();
                $(this).find('td:eq(8)').remove();
                return;
            });
            $(temtablem).table2excel({
                filename: "MyInventoryReport.xls"
            });
        }
    </script>
    <script type="text/javascript">

        function getdetailsP() {

            var BRID = '0';
            var BRID = '';
            BRID = $get("<%=Hf_Sessionval.ClientID %>").value;
            var SubRATE = '';
            var BRIDSTATEID = '';
            var ComsubId = '';
            var BARCODE = '';

            var SKUNO = '';

            var PNAME = document.getElementById('<%= txtproductname1.ClientID%>').value;

            getPendingdispatch(BRID, BARCODE, SKUNO, PNAME, SubRATE, BRIDSTATEID, ComsubId);

        }
        function getdetailsB() {

            var BRID = '0';
            var BRID = '';
            BRID = $get("<%=Hf_Sessionval.ClientID %>").value;
            var SubRATE = '';
            var BRIDSTATEID = '';
            var ComsubId = '';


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

            var PNAME = '';

            getPendingdispatch(BRID, BARCODE, SKUNO, PNAME, SubRATE, BRIDSTATEID, ComsubId);

        }
        function getPendingdispatch(BRID1, BARCODE1, SKUNO1, PNAME1, SubRATE1, BRIDSTATEID1, ComsubId1) {

            jQuery.ajax({
                type: "POST",
                url: "getdataBO.asmx/GetPDetailsReqOrder",

                data: "{brID:'" + BRID1 + "', pName:'" + PNAME1 + "', brcoDE:'" + BARCODE1 + "', SKUno:'" + SKUNO1 + "', MSUBRATE:'" + SubRATE1 + "', brIDStateID:'" + BRIDSTATEID1 + "', ComSUBID:'" + ComsubId1 + "'}",

                contentType: "application/json; charset=utf-8",
                dataType: "json",
                success: Pdetails,
                error: function (xhr, status, error) {

                }
            });
        }
        function Pdetails(msg) {

            var jsonData = msg.d;


            jQuery("#<%=txtproductname1.ClientID%>").val(jsonData[0].PrName);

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
						{ "sType": 'string-case', "aTargets": [6] }
					],
                "aoColumns": [

                                { "bSortable": false },
                                { "bSortable": false },
                                 { "bSortable": false },
                                 { "bSortable": false },
                                { "bSortable": false },
                                 { "bSortable": false },
                                { "bSortable": false },
                //                                 { "bSortable": false },
                //                            { "bSortable": false },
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
                    My Inventory</div>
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
                                <img src="images/progress new.gif" />
                            </ProgressTemplate>
                        </asp:UpdateProgress>
                        <table border="0" cellpadding="0" cellspacing="0" width="100%" style="text-align: center;">
                            <tr>
                                <td align="right" style="padding-right: 30px;">
                                    <br />
                                </td>
                            </tr>
                            <tr>
                                <td align="center">
                                    <asp:UpdatePanel ID="UpdatePanel1" runat="server">
                                        <ContentTemplate>
                                            <table id="FIELDSET1" runat="server" class="infoTable" style="width: 70%; box-shadow: inset 0px 0px 8px #90B6D8;
                                                border-radius: 10px;">
                                                <tr>
                                                    <td colspan="1" style="border-bottom: #389Bc5 1px solid; width: 1000px;" class="tableHeading">
                                                        &nbsp; &nbsp; Filter Criteria :
                                                    </td>
                                                </tr>
                                                <tr>
                                                    <td>
                                                        <table width="100%">
                                                            <tr>
                                                                <td align="right" width="20%">
                                                                    Inventory :
                                                                </td>
                                                                <td align="left" width="30%">
                                                                    <asp:RadioButtonList ID="RadioButtonList1" runat="server" RepeatDirection="Horizontal"
                                                                        OnSelectedIndexChanged="RadioButtonList1_SelectedIndexChanged" AutoPostBack="true">
                                                                        <asp:ListItem Value="1" Selected="True"> Current Status</asp:ListItem>
                                                                        <asp:ListItem Value="2">Statement</asp:ListItem>
                                                                    </asp:RadioButtonList>
                                                                </td>
                                                                <td align="left" width="10%">
                                                                    &nbsp;
                                                                </td>
                                                                <td align="left" width="40%">
                                                                    <asp:DropDownList ID="ddqty" runat="server" Width="158px" AutoPostBack="true">
                                                                        <asp:ListItem Selected="True">-- Inventory Level --</asp:ListItem>
                                                                        <asp:ListItem Value="Reorder">Reorder</asp:ListItem>
                                                                        <asp:ListItem Value="Min">Min. Qty</asp:ListItem>
                                                                        <asp:ListItem Value="Max">Max. Qty</asp:ListItem>
                                                                    </asp:DropDownList>
                                                                </td>
                                                            </tr>
                                                            <tr id="trdate" runat="server">
                                                                <td align="right">
                                                                    Date : From <span style="color: #FF3300">*</span>:
                                                                </td>
                                                                <td align="left">
                                                                    <asp:TextBox ID="txtfromdate" runat="server" Width="150px"></asp:TextBox>&nbsp;<asp:ImageButton
                                                                        ID="ImageButton3" runat="server" ImageUrl="~/SP/images/Calendar.gif" OnClientClick="return false"
                                                                        return="false" />
                                                                    <cc1:CalendarExtender ID="tctfromextender" TargetControlID="txtfromdate" Format="dd/MM/yyyy"
                                                                        runat="server" PopupButtonID="ImageButton3" PopupPosition="BottomLeft">
                                                                    </cc1:CalendarExtender>
                                                                </td>
                                                                <td align="right">
                                                                    To <span style="color: #FF3300">*</span>:
                                                                </td>
                                                                <td align="left">
                                                                    <asp:TextBox ID="txttodate" runat="server" Width="150px"></asp:TextBox>
                                                                    <asp:ImageButton ID="imagebutton7" runat="server" ImageUrl="~/SP/images/Calendar.gif"
                                                                        OnClientClick="return false" return="false" />
                                                                    <cc1:CalendarExtender ID="txttoextender" runat="server" Format="dd/MM/yyyy" TargetControlID="txttodate"
                                                                        PopupButtonID="imagebutton7">
                                                                    </cc1:CalendarExtender>
                                                                </td>
                                                            </tr>
                                                            <tr style="display: none;">
                                                                <td align="right">
                                                                    Branch :<span style="color: #FF3300"></span>
                                                                </td>
                                                                <td align="left">
                                                                    <asp:DropDownList ID="ddlbranch" runat="server" Enabled="true" Width="158px">
                                                                    </asp:DropDownList>
                                                                </td>
                                                                <td align="right">
                                                                    <span id="spanstaratcategory" runat="server" visible="false" style="color: #FF3300">
                                                                    </span>
                                                                </td>
                                                                <td align="left">
                                                                    <asp:DropDownList ID="ddlcategory1" runat="server" Width="158px">
                                                                    </asp:DropDownList>
                                                                </td>
                                                            </tr>
                                                            <tr>
                                                                <td align="right">
                                                                 Product <span style="color: #FF3300"></span>:
                                                                </td>
                                                                <td align="left">
                                                                    <asp:TextBox ID="txtproductname1" runat="server" Font-Size="10px" Width="210px" onchange="SetContextKey()"
                                                                        onkeyup="SetContextKeymul()" Style="text-transform: uppercase;" placeholder="Type Product Name"></asp:TextBox>
                                                                    <cc1:AutoCompleteExtender ID="AutoCompleteExtender1" runat="server" TargetControlID="txtproductname1"
                                                                        MinimumPrefixLength="1" EnableCaching="true" CompletionSetCount="10" CompletionInterval="1000"
                                                                        UseContextKey="true" ServiceMethod="getproductList" CompletionListCssClass="completionList"
                                                                        CompletionListHighlightedItemCssClass="itemHighlighted" CompletionListItemCssClass="listItem">
                                                                    </cc1:AutoCompleteExtender>
                                                                </td>
                                                                <td align="left">
                                                                    <asp:HiddenField ID="Hf_Sessionval" runat="server" />
                                                                </td>
                                                                <td align="right">
                                                                </td>
                                                                <td align="left">
                                                                </td>
                                                            </tr>
                                                        </table>
                                                    </td>
                                                </tr>
                                                <tr>
                                                    <td align="center" style="height: 10px">
                                                        <asp:ImageButton ID="btnSearch" runat="server" CssClass="button" ImageUrl="~/SP/images/but_submit.gif"
                                                            OnClick="btnSearch_Click" OnClientClick="javascript:return validateForm();" Text="Search"
                                                            ValidationGroup="g1" Style="height: 17px" />
                                                        &nbsp; &nbsp;&nbsp; &nbsp;
                                                        <asp:ImageButton ID="Button1" runat="server" Visible="false" CssClass="button" ImageUrl="~/SP/images/buts_reset.gif"
                                                            OnClick="Button1_onclick" />
                                                    </td>
                                                </tr>
                                                <tr>
                                                    <td align="center" colspan="1">
                                                        &nbsp;<asp:Label ID="lblMsg" runat="server" ForeColor="#C00000" EnableViewState="false"></asp:Label>
                                                    </td>
                                                </tr>
                                            </table>
                                            <table style="height: 20px">
                                            </table>
                                        </ContentTemplate>
                                        <Triggers>
                                            <asp:PostBackTrigger ControlID="btnSearch" />
                                            <asp:PostBackTrigger ControlID="Button1" />
                                        </Triggers>
                                    </asp:UpdatePanel>
                                    <%-- <table id="tblStateGrid" runat="server" width="100%">--%>
                                    <table id="tblStateGrid" runat="server" width="100%">
                                        <tr>
                                            <td align="right" style="padding-right: 30px;">
                                               <button id="imageexcel" runat="server" type="button" value="Create" class="btn btn-sm btn-danger" onclick="Exportexcel();" style="padding: 2px 2px!important;width: 93px;font-size: 11px;color: #fff;background: #009504;"><i class="fa fa-file-excel" aria-hidden="true"></i>Export to Excel</button>
                                            </td>
                                        </tr>
                                        <tr>
                                            <td align="center" style="padding-right: 20px;">
                                                <table width="100%" cellpadding="0" cellspacing="0">
                                                    <tr>
                                                        <td align="left" style="width: 100%;">
                                                            <table width="100%">
                                                                <tr>
                                                                    <td style="width: 15%;" align="right">
                                                                        Store Name&nbsp;:&nbsp;
                                                                    </td>
                                                                    <td style="width: 30%;" align="left">
                                                                        <asp:Label ID="lblStoreName" runat="server"></asp:Label>,&nbsp; (<asp:Label ID="lblfromdate"
                                                                            runat="server"></asp:Label>&nbsp;To&nbsp;<asp:Label ID="lbltodate" runat="server">TOdate</asp:Label>)
                                                                    </td>
                                                                </tr>
                                                            </table>
                                                        </td>
                                                    </tr>
                                                </table>
                                            </td>
                                        </tr>
                                        <tr>
                                            <td align="center">
                                                <%--<asp:GridView ID="GridView2" Width="95%" runat="server" AutoGenerateColumns="false"
                                                    ShowFooter="true" AllowPaging="True" OnPageIndexChanged="GridView2_PageIndexChanged"
                                                    OnPageIndexChanging="GridView2_PageIndexChanging">
                                                    <Columns>
                                                        <asp:TemplateField HeaderText="Sl.No.">
                                                            <ItemTemplate>
                                                                <%# Getno() %>
                                                            </ItemTemplate>
                                                            <ItemStyle CssClass="aline11" />
                                                        </asp:TemplateField>
                                                        <asp:TemplateField HeaderText="SKU No.">
                                                            <ItemTemplate>
                                                                <%#Eval("Pcode") %>
                                                            </ItemTemplate>
                                                            <ItemStyle CssClass="aline1" />
                                                            <FooterStyle CssClass="aline1" HorizontalAlign="Right" />
                                                        </asp:TemplateField>
                                                        <asp:TemplateField HeaderText="Product Name">
                                                            <ItemTemplate>
                                                                <%#Eval("pname") %>
                                                            </ItemTemplate>
                                                            <ItemStyle CssClass="aline1" />
                                                            <FooterStyle CssClass="aline1" HorizontalAlign="Right" />
                                                        </asp:TemplateField>
                                                        <asp:TemplateField HeaderText="Openning Qty.">
                                                            <ItemTemplate>
                                                                <asp:Label ID="lblOpeningQuantity" runat="server" Text='<%# Eval("Open","{0:0}")%>'></asp:Label>
                                                            </ItemTemplate>
                                                            <ItemStyle CssClass="aline1" HorizontalAlign="Right" />
                                                            <FooterStyle CssClass="aline1" HorizontalAlign="Right" />
                                                        </asp:TemplateField>
                                                        <asp:TemplateField HeaderText="In Qty.">
                                                            <ItemTemplate>
                                                                <asp:Label ID="lblInQuantity" runat="server" Text='<%# Eval("In","{0:0}")%>'></asp:Label>
                                                            </ItemTemplate>
                                                            <ItemStyle CssClass="aline1" HorizontalAlign="Right" />
                                                            <FooterStyle CssClass="aline1" HorizontalAlign="Right" />
                                                        </asp:TemplateField>
                                                        <asp:TemplateField HeaderText="Sold Qty.">
                                                            <ItemTemplate>
                                                                <asp:Label ID="lblSoldQuantity" runat="server" Text='<%# Eval("OUT","{0:0}")%>'></asp:Label>
                                                            </ItemTemplate>
                                                            <ItemStyle CssClass="aline1" HorizontalAlign="Right" />
                                                            <FooterStyle CssClass="aline1" HorizontalAlign="Right" />
                                                        </asp:TemplateField>
                                                        <asp:TemplateField HeaderText="Closing Qty.">
                                                            <ItemTemplate>
                                                                <asp:Label ID="lblClosingQuantity" runat="server" Text='<%# Eval("Stock","{0:0}")%>'></asp:Label>
                                                            </ItemTemplate>
                                                            <ItemStyle CssClass="aline1" HorizontalAlign="Right" />
                                                            <FooterStyle CssClass="aline1" HorizontalAlign="Right" />
                                                        </asp:TemplateField>
                                                    </Columns>
                                                    <RowStyle CssClass="repOdd" />
                                                    <SelectedRowStyle Font-Bold="True" />
                                                    <PagerStyle CssClass="repPage" ForeColor="DarkViolet" HorizontalAlign="Center" />
                                                    <HeaderStyle CssClass="repHeader" />
                                                    <AlternatingRowStyle CssClass="repEven" />
                                                </asp:GridView>--%>
                                                <asp:Repeater ID="StateGrid" runat="server">
                                                    <HeaderTemplate>
                                                        <table id="tblDataTables" cellpadding="0" cellspacing="0" class="display format"
                                                            style="width: 100%;">
                                                            <thead>
                                                                <tr class="repHeader">
                                                                    <th width="3%">
                                                                        S. No.
                                                                    </th>
                                                                    <th align="left" width="8%">
                                                                        SKU No.
                                                                    </th>
                                                                    <th align="left" width="20%">
                                                                        Product Name
                                                                    </th>
                                                                    <th align="left" width="5%">
                                                                        Openning Qty.
                                                                    </th>
                                                                    <th align="left" width="5%">
                                                                        in Qty.
                                                                    </th>
                                                                    <th align="left" width="5%">
                                                                        Sold Qty.
                                                                    </th>
                                                                    <th align="left" width="5%">
                                                                        Closing Qty.
                                                                    </th>
                                                                </tr>
                                                            </thead>
                                                    </HeaderTemplate>
                                                    <ItemTemplate>
                                                        <tr class="repOdd">
                                                            <td width="3%">
                                                                <%# Container.ItemIndex+1 %>
                                                            </td>
                                                            <td align="left" width="8%">
                                                                
                                                                <%# Eval("pcode")%>
                                                            </td>
                                                            <td align="left" width="15%">
                                                                <%# Eval("pname")%>
                                                            </td>
                                                            <td align="left" width="5%">
                                                                <%# Eval("Open","{0:0}")%>
                                                            </td>
                                                            <td align="left" width="5%">
                                                                <%# Eval("In","{0:0}")%>
                                                            </td>
                                                            <td align="left" width="5%">
                                                                <%# Eval("OUT","{0:0}")%>
                                                            </td>
                                                            <td align="left" width="5%">
                                                                <%# Eval("Stock","{0:0}")%>
                                                            </td>
                                                        </tr>
                                                    </ItemTemplate>
                                                    <FooterTemplate>
                                                        </tbody> </table>
                                                    </FooterTemplate>
                                                </asp:Repeater>
                                            </td>
                                        </tr>
                                        <%--  </table>--%>
                                        <%-- <div >--%>
                                        <tr>
                                            <td id="tdexcelhead" runat="server" visible="false">
                                                <asp:GridView ID="gridview" runat="server" AutoGenerateColumns="false" Width="100%"
                                                    ShowFooter="true" ShowHeader="true" GridLines="Both" OnRowDataBound="gridview_RowDataBound"
                                                    OnSelectedIndexChanged="gridview_SelectedIndexChanged">
                                                    <Columns>
                                                        <asp:TemplateField>
                                                            <HeaderTemplate>
                                                                <table width="100%" cellpadding="0" cellspacing="0" style="font-family: Calibri;
                                                                    font-size: 12px; border-bottom: 1px solid black;">
                                                                    <tr>
                                                                        <td style="width: 1%; text-align: center;">
                                                                        </td>
                                                                        <td style="width: 10%; text-align: left;">
                                                                            Store Name&nbsp;:&nbsp;
                                                                        </td>
                                                                        <td style="width: 10%; text-align: left;">
                                                                            <asp:Label ID="lblStoreNameG" runat="server"></asp:Label>,&nbsp;
                                                                        </td>
                                                                        <br />
                                                                        <td style="width: 10%; text-align: left;">
                                                                            (Fromdate
                                                                            <asp:Label ID="lblfromdateG" runat="server"></asp:Label>&nbsp;To&nbsp;
                                                                        </td>
                                                                        <td style="width: 10%; text-align: left;">
                                                                            <asp:Label ID="lbltodateG" runat="server">TOdate</asp:Label>)
                                                                        </td>
                                                                    </tr>
                                                                </table>
                                                                <table cellpadding="0" cellspacing="0" width="100%" style="font-family: Calibri;
                                                                    font-size: 12px; border-bottom: 1px solid black;">
                                                                    <tr>
                                                                        <td style="width: 2%; text-align: center;">
                                                                            S.No.
                                                                        </td>
                                                                        <td style="width: 10%; text-align: left;">
                                                                            SKU No.
                                                                        </td>
                                                                        <td style="width: 10%; text-align: left;">
                                                                            Product Name
                                                                        </td>
                                                                        <td style="width: 10%; text-align: left;">
                                                                            Opening Qty
                                                                        </td>
                                                                        <td style="width: 9%; text-align: center;">
                                                                            In Qty
                                                                        </td>
                                                                        <td style="width: 9%; text-align: center;">
                                                                            Sold Qty
                                                                        </td>
                                                                        <td style="width: 20%; text-align: left;">
                                                                            Closing Qty
                                                                        </td>
                                                                    </tr>
                                                                </table>
                                                            </HeaderTemplate>
                                                            <ItemTemplate>
                                                                <table cellpadding="0" cellspacing="0" width="100%" style="font-family: Calibri;
                                                                    font-size: 12px;">
                                                                    <tr>
                                                                        <td style="width: 30px">
                                                                            <%# Container.DataItemIndex+1 %>
                                                                        </td>
                                                                        <td align="left" style="width: 100px">
                                                                            <asp:Label ID="Label3" runat="server" Text='<%# Eval("Pcode")%>'></asp:Label>
                                                                        </td>
                                                                        <td align="left" style="width: 100px">
                                                                            <asp:Label ID="Lbladdress" runat="server" Text='<%# Eval("Pname")%>'></asp:Label>
                                                                            <asp:Label ID="lblpid" runat="server" Visible="false" Text='<%# Eval("pid")%>'></asp:Label>
                                                                        </td>
                                                                        <td align="center" style="width: 100px">
                                                                            <asp:Label ID="lblVCost" runat="server" Text='<%# Eval("Open") %>'></asp:Label>
                                                                        </td>
                                                                        <td align="center" style="width: 100px">
                                                                            <asp:Label ID="Label1" runat="server" Text='<%# Eval("IN") %>'></asp:Label>
                                                                        </td>
                                                                        <td align="center" style="width: 100px">
                                                                            <asp:Label ID="Label2" runat="server" Text='<%# Eval("Out") %>'></asp:Label>
                                                                        </td>
                                                                        <td align="center" style="width: 100px">
                                                                            <asp:Label ID="Label4" runat="server" Text='<%# Eval("Stock") %>'></asp:Label>
                                                                        </td>
                                                                    </tr>
                                                                </table>
                                                            </ItemTemplate>
                                                        </asp:TemplateField>
                                                    </Columns>
                                                </asp:GridView>
                                            </td>
                                        </tr>
                                    </table>
                                    <br />
                                    <br />
                                    <br />
                                </td>
                            </tr>
                        </table>
        </div>
    </div>
</asp:Content>
