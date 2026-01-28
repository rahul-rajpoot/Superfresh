<%@ Page Title="" Language="C#" MasterPageFile="~/CNF/CNFdynamic.master" AutoEventWireup="true" CodeFile="GeneratetotoFranch.aspx.cs" Inherits="CNF_GeneratetotoFranch" %>

<%@ Register Assembly="AjaxControlToolkit" Namespace="AjaxControlToolkit" TagPrefix="cc1" %>
<asp:Content ID="Content1" ContentPlaceHolderID="ContentPlaceHolder1" runat="Server">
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
    <script src="js/table2excel.js"></script>
    <script>

        function Exportexcel() {
            var temtablem = $('#tblDataTables').clone();
            $(temtablem).find('tr').each(function (i) {
                $(this).find('th:eq(8)').remove();
                $(this).find('td:eq(8)').remove();
                return;
            });
            $(temtablem).table2excel({
                filename: "DatewisesellReportCNF.xls"
            });
        }

    </script>
    <script>


        
        function getdetailsP() {
            if ($("#<%=ddlFromID.ClientID %>").val() == "5") {
                alert("Please select consignor from !");
                $("#<%=ddlFromID.ClientID %>").focus();
                    return false;
                    var BRID = '0';
                    var BRID = '';
                    BRID = $get("<%=Hf_Sessionval.ClientID %>").value;
                var SubRATE = '';
                var BRIDSTATEID = '';
                var ComsubId = '';
                var BARCODE = '';

                var SKUNO = '';

                var PNAME = document.getElementById('<%= txtprodname.ClientID%>').value;

                getPendingdispatch(BRID, BARCODE, SKUNO, PNAME, SubRATE, BRIDSTATEID, ComsubId);

            }
            function getdetailsB() {
                if ($("#<%=ddlFromID.ClientID %>").val() == "5") {
                    alert("Please select consignor from !");
                    $("#<%=ddlFromID.ClientID %>").focus();
                    return false;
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
                if ($("#<%=ddlFromID.ClientID %>").val() == "5") {
                    alert("Please select consignor from !");
                    $("#<%=ddlFromID.ClientID %>").focus();
                    return false;
                    var BRID = '0';
                    var BRID = '';
                    BRID = $get("<%=Hf_Sessionval.ClientID %>").value;
                var SubRATE = '';
                var BRIDSTATEID = '';
                var ComsubId = '';
                var BARCODE = '';

                var SKUNO = document.getElementById('<%= txtskuno.ClientID%>').value;

                var PNAME = '';

                getPendingdispatch(BRID, BARCODE, SKUNO, PNAME, SubRATE, BRIDSTATEID, ComsubId);

            }
            function getPendingdispatch(BRID1, BARCODE1, SKUNO1, PNAME1, SubRATE1, BRIDSTATEID1, ComsubId1) {

                jQuery.ajax({
                    type: "POST",
                    url: "BO/getdataBO.asmx/GetPDetailsReqOrder",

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

                jQuery("#<%=txtbarcode.ClientID%>").val(jsonData[0].Prbarcode);
                jQuery("#<%=txtskuno.ClientID%>").val(jsonData[0].Prskuno);
                jQuery("#<%=txtprodname.ClientID%>").val(jsonData[0].PrName);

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
						{ "sType": 'string-case', "aTargets": [10] }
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
                                { "bSortable": false }
                ]
            });
        });
             
    </script>
    <style type="text/css">
        .completionList {
            border: solid 1px Gray;
            margin: 0px;
            padding: 3px;
            height: 120px;
            overflow: auto;
            font-size: 12px;
            background-color: #FFFFFF;
            font-family: Calibri;
        }

        .listItem {
            color: #191919;
        }

        .itemHighlighted {
            background-color: #ADD6FF;
        }

        .ajax__calendar_container {
            z-index: 1000;
        }

        .auto-style1 {
            width: 25%;
        }

        .auto-style2 {
            height: 25px;
            width: 74%;
        }

        .auto-style3 {
            width: 44%;
        }

        .auto-style4 {
            height: 19px;
        }

        .auto-style5 {
            width: 1%;
        }
    </style>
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
                                        <td align="center">
                                            <asp:Label ID="lblmsg1" runat="server" ForeColor="red" EnableViewState="false"></asp:Label>
                                        </td>
                                    </tr>
                                    <tr>
                                        <td align="center">
                                            <table id="printT" runat="server" align="center" bgcolor="white" class="" cellpadding="0" cellspacing="0" style="width: 100%; padding-top: 10px">
                                                <tr>
                                                    <td align="center" style="width: 100%; height: 55px;" valign="top" colspan="3">
                                                        <table width="95%" class="table_pdp" style="padding-bottom: 2px; padding-top: 2px">
                                                            <tr>
                                                                <td height="30px" align="center" style="width: 10%; box-shadow: inset 0px 0px 8px #90B6D8; border: 1px solid #0099CC;">
                                                                    <asp:ImageButton ID="tbcreate" runat="server" CssClass="button" ImageUrl="~/images/create.gif" OnClick="tbcreate_Click" /><br />
                                                                </td>

                                                                <td height="16px" valign="middle" align="right" style="padding-left: 15px; padding-top: 5px; width: 14%;">
                                                                    <asp:DropDownList ID="ddlbranch" runat="server" Width="130px">
                                                                    </asp:DropDownList>
                                                                </td>
                                                                <td style="width: 14%;" align="right">
                                                                    <asp:TextBox ID="txtfromdate" runat="server" Font-Size="10px" Width="115px"></asp:TextBox>
                                                                    <asp:ImageButton ID="ImageButton1" runat="server" ImageUrl="~/images/Calendar.gif" OnClientClick="return false" return="false" />
                                                                    <cc1:CalendarExtender ID="CalendarExtender21" runat="server" Format="dd/MM/yyyy" PopupButtonID="ImageButton1" PopupPosition="BottomLeft" TargetControlID="txtfromdate">
                                                                    </cc1:CalendarExtender>
                                                                </td>
                                                                <td style="width: 14%;" align="center">
                                                                    <asp:TextBox ID="txttodate" runat="server" Font-Size="10px" Width="115px"></asp:TextBox>
                                                                    <asp:ImageButton ID="ImageButton4" runat="server" ImageUrl="~/images/Calendar.gif" OnClientClick="return false" return="false" />
                                                                    <cc1:CalendarExtender ID="CalendarExtender22" runat="server" Format="dd/MM/yyyy" PopupButtonID="ImageButton4" TargetControlID="txttodate" PopupPosition="BottomLeft">
                                                                    </cc1:CalendarExtender>
                                                                </td>
                                                                <td align="left" style="width: 20%; padding-right: 20px; padding-top: 4px;" valign="middle">
                                                                    <asp:ImageButton ID="btnSearch" ValidationGroup="g1" runat="server" ImageUrl="~/images/but_search.gif" Text="Search" OnClick="btnSearch_Click1" Style="height: 17px" />&nbsp;&nbsp&nbsp;&nbsp
                                                                    <asp:ImageButton ID="btnReset" runat="server" ImageUrl="~/images/but_reset.gif" Text="Reset" OnClick="btnReset_Click" Style="height: 17px" />
                                                                </td>
                                                                <td align="left" style="width: 10%; padding-right: 20px; padding-top: 4px;" valign="middle">
                                                                    <button id="imageexcel" runat="server" type="button" value="Create" class="btn btn-sm btn-danger" onclick="Exportexcel();" style="padding: 2px 2px!important; width: 93px; font-size: 11px; color: #fff; background: #009504;"><i class="fa fa-file-excel" aria-hidden="true"></i>Export to Excel</button>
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
                                            <table id="Table1" runat="server" class="infoTable" visible="false" style="width: 100%; box-shadow: inset 0px 0px 8px #90B6D8; border-radius: 10px;">
                                                <tr>
                                                    <td align="center" style="width: 20%;">
                                                        <table width="100%">
                                                            <tr>
                                                                <td align="left" style="padding-left: 15px;">
                                                                    <asp:Image ID="conpanylogo" runat="server" Width="100px" Height="100px" />
                                                                </td>
                                                            </tr>
                                                            <tr>
                                                                <td align="left" style="padding-left: 15px;">
                                                                    <asp:Label ID="lblcompanyaddress" runat="server"></asp:Label>
                                                                </td>
                                                            </tr>
                                                        </table>
                                                    </td>
                                                    <td align="left" style="width: 50%;"></td>
                                                    <td align="left" style="width: 30%;">
                                                        <table width="100%" style="background: #FFFFCC; color: Black; font-weight: bold;">
                                                            <tr>
                                                                <td align="left" style="width: 35%;">
                                                                    <span style="color: Red;">*</span> TO No.
                                                                </td>
                                                                <td align="center" style="width: 5%;">:
                                                                </td>
                                                                <td align="left" style="width: 60%;">
                                                                    <asp:TextBox ID="txtOrderno" runat="server" Font-Size="10px" Enabled="false">N/A</asp:TextBox>
                                                                </td>
                                                            </tr>
                                                            <tr>
                                                                <td align="left" style="width: 35%;">Required By
                                                                </td>
                                                                <td align="center" style="width: 5%;">:
                                                                </td>
                                                                <td align="left" style="width: 60%;">
                                                                    <asp:TextBox ID="txtrequiredby" runat="server" Font-Size="10px" Width="100px"></asp:TextBox>
                                                                    <asp:ImageButton ID="ImageButton2" runat="server" ImageUrl="~/images/Calendar.gif" OnClientClick="return false" return="false" />
                                                                    <cc1:CalendarExtender ID="CalendarExtender1" runat="server" Format="MM/dd/yyyy" PopupButtonID="ImageButton2" TargetControlID="txtrequiredby">
                                                                    </cc1:CalendarExtender>
                                                                </td>
                                                            </tr>
                                                            <tr>
                                                                <td align="left" style="width: 35%;">
                                                                    <span style="color: Red;">*</span> TO Status
                                                                </td>
                                                                <td align="center" style="width: 5%;">:
                                                                </td>
                                                                <td align="left" style="width: 60%;">New Order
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
                                                                        <span style="color: Red;">*</span>Consignee Details
                                                                        <asp:Label ID="lblstatetsnmessage" ForeColor="Red" runat="server"></asp:Label>
                                                                    </td>
                                                                    <td align="center">
                                                                        <span style="color: Red;">*</span>Billing Address
                                                                    </td>
                                                                </tr>
                                                            </thead>
                                                            <tbody>
                                                                <tr>
                                                                    <td align="center" style="width: 30%;">
                                                                        <table width="100%" style="height: 70px;">
                                                                            <tr>
                                                                                <td align="left" style="width: 30%">
                                                                                    <asp:DropDownList ID="ddlFromID" runat="server" Width="100px" Font-Size="10px" AutoPostBack="true" OnSelectedIndexChanged="ddlFromID_SelectedIndexChanged">
                                                                                        <asp:ListItem Value="5"> -- From --</asp:ListItem>
                                                                                        <asp:ListItem Value="3">C&F</asp:ListItem>
                                                                                        <%--   <asp:ListItem Value="0">PDP</asp:ListItem>--%>
                                                                                    </asp:DropDownList>
                                                                                </td>
                                                                                <td align="center" style="width: 5%">:
                                                                                </td>
                                                                                <td align="left" style="width: 65%">
                                                                                    <asp:DropDownList ID="ddTware" runat="server" Font-Size="10px" Width="178px" AutoPostBack="true" OnSelectedIndexChanged="ddTware_SelectedIndexChanged" OnClientItemSelected="ClientItemSelectedwearid">
                                                                                    </asp:DropDownList>
                                                                                </td>
                                                                            </tr>
                                                                            <tr>
                                                                                <td align="left" style="width: 30%">Contact Person
                                                                                </td>
                                                                                <td align="center" style="width: 5%">:
                                                                                </td>
                                                                                <td align="left" style="width: 65%">
                                                                                    <asp:Label ID="lblwarenameT" runat="server">N/A</asp:Label>
                                                                                </td>
                                                                            </tr>
                                                                            <tr>
                                                                                <td align="left" style="width: 30%">Mobile
                                                                                </td>
                                                                                <td align="center" style="width: 5%">:
                                                                                </td>
                                                                                <td align="left" style="width: 65%">
                                                                                    <asp:Label ID="lblwaremobileT" runat="server">N/A</asp:Label>
                                                                                </td>
                                                                            </tr>
                                                                            <tr>
                                                                                <td align="left" style="width: 30%">Email Id
                                                                                </td>
                                                                                <td align="center" style="width: 5%">:
                                                                                </td>
                                                                                <td align="left" style="width: 65%">
                                                                                    <asp:Label ID="lblwareemailT" runat="server">N/A</asp:Label>
                                                                                </td>
                                                                            </tr>
                                                                            <tr>
                                                                                <td align="left" style="width: 30%">Address
                                                                                </td>
                                                                                <td align="center" style="width: 5%">:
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
                                                                                <td align="left" style="width: 30%">Store
                                                                                </td>
                                                                                <td align="center" style="width: 5%">:
                                                                                </td>
                                                                                <td align="left" style="width: 65%">
                                                                                    <table width="100%">
                                                                                        <tr>
                                                                                            <td align="left" style="width: 60%">
                                                                                                <asp:DropDownList ID="ddbranch" runat="server" AutoPostBack="true" Font-Size="10px" Width="180px" OnSelectedIndexChanged="ddbranch_SelectedIndexChanged">
                                                                                                </asp:DropDownList>
                                                                                            </td>

                                                                                        </tr>
                                                                                    </table>
                                                                                </td>
                                                                            </tr>
                                                                            <tr>
                                                                                <td align="left" style="width: 30%">Contact Person
                                                                                </td>
                                                                                <td align="center" style="width: 5%">:
                                                                                </td>
                                                                                <td align="left" style="width: 65%">
                                                                                    <asp:Label ID="lblbaranchc" runat="server">N/A</asp:Label>
                                                                                </td>
                                                                            </tr>
                                                                            <tr>
                                                                                <td align="left" style="width: 30%">Mobile
                                                                                </td>
                                                                                <td align="center" style="width: 5%">:
                                                                                </td>
                                                                                <td align="left" style="width: 65%">
                                                                                    <asp:Label ID="lblbranchmobile" runat="server">N/A</asp:Label>
                                                                                </td>
                                                                            </tr>
                                                                            <tr>
                                                                                <td align="left" style="width: 30%">Email Id
                                                                                </td>
                                                                                <td align="center" style="width: 5%">:
                                                                                </td>
                                                                                <td align="left" style="width: 65%">
                                                                                    <asp:Label ID="lblbranchEmail" runat="server">N/A</asp:Label>
                                                                                </td>
                                                                            </tr>
                                                                            <tr>
                                                                                <td align="left" style="width: 30%">Address
                                                                                </td>
                                                                                <td align="center" style="width: 5%">:
                                                                                </td>
                                                                                <td align="left" style="width: 65%">
                                                                                    <asp:Label ID="lblbranchAddress" runat="server">N/A</asp:Label>
                                                                                </td>
                                                                            </tr>
                                                                            <tr>
                                                                                <td align="left" style="width: 30%">Form
                                                                                </td>
                                                                                <td align="center" style="width: 5%">:
                                                                                </td>
                                                                                <td align="left" style="width: 65%">
                                                                                    <asp:CheckBox ID="cform" runat="server" Text="C Form" /><asp:CheckBox ID="FForm" runat="server"
                                                                                        AutoPostBack="true" Text="F Form" Visible="false" OnCheckedChanged="FForm_CheckedChanged" />
                                                                                </td>
                                                                            </tr>
                                                                        </table>
                                                                    </td>
                                                                    <td align="left" style="width: 30%;">
                                                                        <table width="100%" style="height: 100px;">
                                                                            <tr>
                                                                                <td align="left" style="width: 30%">Address
                                                                                </td>
                                                                                <td align="center" style="width: 5%">:
                                                                                </td>
                                                                                <td align="left" style="width: 65%">
                                                                                    <asp:Label ID="lblBCN" runat="server"></asp:Label><br /><br />
                                                                                    <asp:Label ID="txtbillingaddress" runat="server"></asp:Label>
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
                                                                    <td colspan="4" align="left" style="width: 20%;">Select Product
                                                                    </td>
                                                                </tr>
                                                            </thead>
                                                            <tbody>
                                                                <tr>
                                                                    <td colspan="4" align="center">
                                                                        <asp:HiddenField ID="hffrom" runat="server" Value="90" />
                                                                        <asp:HiddenField ID="Hf_Sessionval" runat="server" />
                                                                        <asp:Label ID="Label2" runat="server" ForeColor="#C00000" EnableViewState="false"></asp:Label>
                                                                    </td>
                                                                </tr>
                                                                <tr>
                                                                    <td>
                                                                        <table width="100%">
                                                                            <tr>
                                                                                <td align="right" style="width: 10%;">BARCODE
                                                                                </td>
                                                                                <td>:
                                                                                </td>
                                                                                <td align="left" colspan="2" style="width: 20%;">
                                                                                    <asp:TextBox ID="txtbarcode" runat="server" Font-Size="9px" AutoPostBack="true" placeholder="Scan BARCODE" Width="200px" Style="text-transform: capitalize;" onkeyup="SetContextKey2()" OnTextChanged="txtbarcode_TextChanged1"></asp:TextBox>
                                                                                    <cc1:AutoCompleteExtender ServiceMethod="GetBARCODEList" MinimumPrefixLength="2" CompletionInterval="100" EnableCaching="false" CompletionSetCount="10" TargetControlID="txtbarcode" UseContextKey="true" ID="AutoCompleteExtender4" runat="server" FirstRowSelected="false" CompletionListCssClass="completionList" CompletionListHighlightedItemCssClass="itemHighlighted" CompletionListItemCssClass="listItem">
                                                                                    </cc1:AutoCompleteExtender>
                                                                                </td>
                                                                                <td align="right" style="width: 10%;">SKU No.
                                                                                </td>
                                                                                <td align="left" style="width: 2%;">:
                                                                                </td>
                                                                                <td align="left" colspan="0" style="padding-right: 5px; width: 2%;">
                                                                                    <asp:TextBox ID="txtskuno" runat="server" AutoPostBack="true" Font-Size="10px" TabIndex="1" Width="150px" Style="text-transform: capitalize;" onkeyup="SetContextKey()" placeholder="Type SKU No." OnTextChanged="txtskuno_TextChanged"></asp:TextBox>
                                                                                    <%--   <asp:TextBox ID="txtskuno" runat="server" Font-Size="10px" TabIndex="1" Width="150px"
                                                                                        onchange="getdetailsSKU()" Style="text-transform: capitalize;" onkeyup="SetContextKey()"
                                                                                        placeholder="Type SKU No." ontextchanged="txtskuno_TextChanged"></asp:TextBox>--%>
                                                                                    <cc1:AutoCompleteExtender ServiceMethod="GetSKUNOList" MinimumPrefixLength="2" CompletionInterval="100" EnableCaching="false" CompletionSetCount="10" TargetControlID="txtskuno" UseContextKey="true" ID="AutoCompleteExtender1" runat="server" FirstRowSelected="false" CompletionListCssClass="completionList" CompletionListHighlightedItemCssClass="itemHighlighted" CompletionListItemCssClass="listItem">
                                                                                    </cc1:AutoCompleteExtender>
                                                                                </td>
                                                                                <td align="right" style="width: 40%">Product Name
                                                                                </td>
                                                                                <td align="left" style="width: 2px">:
                                                                                </td>
                                                                                <td colspan="4" align="left" style="width: 20%">
                                                                                    <asp:TextBox ID="txtprodname" runat="server" AutoPostBack="true" Font-Size="12px" onkeyup="SetContextKey3()" placeholder="Type Product Name" Width="313px" OnTextChanged="txtprodname_TextChanged1"></asp:TextBox>
                                                                                    <cc1:AutoCompleteExtender ServiceMethod="getproductList" MinimumPrefixLength="2" CompletionInterval="100" EnableCaching="false" CompletionSetCount="10" TargetControlID="txtprodname" UseContextKey="true" ID="AutoCompleteExtender3" runat="server" FirstRowSelected="false" CompletionListCssClass="completionList" CompletionListHighlightedItemCssClass="itemHighlighted" CompletionListItemCssClass="listItem">
                                                                                    </cc1:AutoCompleteExtender>
                                                                                </td>
                                                                            </tr>
                                                                            <tr>
                                                                                <td align="right" width="30%">TEWP
                                                                                    <asp:Label ID="txtmargin" Visible="false" runat="server"></asp:Label>
                                                                                </td>
                                                                                <td width="2%">:
                                                                                </td>
                                                                                <td align="left" width="10%">
                                                                                    <asp:TextBox ID="txtTEVP" runat="server" Enabled="false" Width="70px" Font-Size="10px"></asp:TextBox>
                                                                                </td>

                                                                                <td align="left" width="10%">MRP:
                                                                                    <asp:Label ID="txtmrpshow" runat="server"></asp:Label>
                                                                                </td>
                                                                                <td width="20%" align="right">Avail. Qty.
                                                                                </td>
                                                                                <td width="2%">:
                                                                                </td>
                                                                                <td width="5%" align="left">
                                                                                    <asp:TextBox ID="txtavqty" onpaste="return false" ReadOnly="true" Font-Size="10px" runat="server" Width="70px"></asp:TextBox>
                                                                                </td>
                                                                                <td width="10%" align="right">Quantity
                                                                                </td>
                                                                                <td width="1%">:
                                                                                </td>
                                                                                <td width="10%" align="center">
                                                                                    <asp:TextBox ID="txtquantity" onpaste="return false" runat="server" onfocus="javascript:this.value='';" Font-Size="10px" Width="78px"></asp:TextBox>
                                                                                    <cc1:FilteredTextBoxExtender ID="FilteredTextBoxExtender4" runat="server" TargetControlID="txtquantity" ValidChars="0123456789">
                                                                                    </cc1:FilteredTextBoxExtender>
                                                                                </td>
                                                                                <td width="40%" align="right">Unit Type
                                                                                </td>
                                                                                <td width="4%">:
                                                                                </td>
                                                                                <td width="52%" align="left">
                                                                                    <asp:DropDownList ID="ddlunittype" runat="server" Width="100px" Font-Size="10px" AutoPostBack="true">
                                                                                    </asp:DropDownList>
                                                                                </td>
                                                                                <td align="center">
                                                                                    <asp:ImageButton ID="ImageButton3" runat="server" CssClass="button" ImageUrl="~/images/but_add.gif" OnClick="ImageButton3_Click" />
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
                                                        <asp:Repeater ID="StateGrid" runat="server" OnItemCommand="StateGrid_ItemCommand" OnItemDataBound="StateGrid_ItemDataBound">
                                                            <HeaderTemplate>
                                                                <table id="tblDataTables" cellpadding="0" cellspacing="0" class="display format" style="width: 100%;">
                                                                    <thead>
                                                                        <tr>
                                                                            <th style="width: 30px">S.No.
                                                                            </th>
                                                                            <th style="width: 200px">Product Name (SKU No.)
                                                                            </th>
                                                                            <th style="width: 50px">MRP
                                                                            </th>
                                                                            <th style="width: 50px">DP
                                                                            </th>

                                                                            <th style="width: 100px">TEWP
                                                                            </th>
                                                                            <th style="width: 100px">Tax (%)
                                                                            </th>
                                                                            <th style="width: 50">Tax Amount
                                                                            </th>
                                                                            <th style="width: 50px">Qty.
                                                                            </th>
                                                                            <th>Amount
                                                                            </th>
                                                                            <th align="center" style="width: 50px">###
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
                                                                        <asp:Label ID="lbldp" runat="server" Text='<%# Eval("DP","{0:f}") %>' Visible="false"></asp:Label>
                                                                        <asp:Label ID="lblmargin" runat="server" Text='<%# Eval("DMARGIN","{0:f}") %>' Visible="false"></asp:Label>
                                                                        <asp:Label ID="lblptcid" runat="server" Text='<%# Eval("ptcid") %>' Visible="false"></asp:Label>
                                                                        <asp:Label ID="lblcomoid" runat="server" Text='<%# Eval("COMOID") %>' Visible="false"></asp:Label>
                                                                        <asp:Label ID="lblfp" runat="server" Text='<%# Eval("FP","{0:f}") %>'></asp:Label>
                                                                        <asp:Label ID="lblIGST" runat="server" Text='<%#Eval("IGST","{0:f}") %>' Visible="false"></asp:Label>
                                                                        <asp:Label ID="lblCGST" runat="server" Text='<%#Eval("CGST","{0:f}") %>' Visible="false"></asp:Label>
                                                                        <asp:Label ID="lblSGST" runat="server" Text='<%#Eval("SGST","{0:f}") %>' Visible="false"></asp:Label>
                                                                    </td>
                                                                    <td align="right" style="width: 100px">
                                                                        <asp:Label ID="showTaxType" runat="server" Text='<%#Eval("ShowTax")%>'>N/A</asp:Label>
                                                                        <asp:Label ID="lbltaxhead" runat="server" Text='<%#Eval("TaxHead")%>' Visible="false"></asp:Label>
                                                                        <asp:Label ID="lbltaxrate" runat="server" Text='<%#Eval("TaxRate","{0:f}")%>' Visible="false"></asp:Label>
                                                                    </td>
                                                                    <td align="right" style="width: 50px">
                                                                        <asp:Label ID="lbltaxAmount" runat="server" Text='<%#Eval("taxAmount","{0:f}")%>'></asp:Label>
                                                                    </td>
                                                                    <td align="right" style="width: 50px">
                                                                        <asp:TextBox ID="txtquantity" runat="server" Width="50px" Text='<%# Eval("requestQTY") %>'></asp:TextBox>
                                                                        <cc1:FilteredTextBoxExtender ID="FilteredTextBoxExtender2" TargetControlID="txtquantity" FilterType="Numbers" runat="server">
                                                                        </cc1:FilteredTextBoxExtender>
                                                                    </td>
                                                                    <td align="right" style="width: 50px">
                                                                        <asp:Label ID="lbltotalAmount" runat="server" Text='<%#Eval("NetAmount","{0:f}")%>' Width="70px"></asp:Label>
                                                                    </td>
                                                                    <td align="center" style="width: 50px">
                                                                        <asp:ImageButton ID="DE1" runat="server" CommandArgument='<%# DataBinder.Eval(Container,"ItemIndex")%>' CommandName="Delete" ImageUrl="../Images/images.jpg" />
                                                                    </td>
                                                                </tr>
                                                                <tr id="trcombo" runat="server">
                                                                    <td colspan="9" style="font-size: 10px;">
                                                                        <asp:GridView ID="GridView1" runat="server" AutoGenerateColumns="false" ForeColor="#3366CC" OnRowDataBound="GridView1_RowDataBound" ShowFooter="false" ShowHeader="false" Width="100%">
                                                                            <Columns>
                                                                                <asp:TemplateField HeaderText="S.No" HeaderStyle-HorizontalAlign="Center">
                                                                                    <HeaderStyle />
                                                                                    <ItemStyle HorizontalAlign="Left" Width="2%" />
                                                                                    <ItemTemplate>
                                                                                        <asp:Label ID="Label5" runat="server" Text="<%#Container.DataItemIndex+1 %>"></asp:Label>
                                                                                    </ItemTemplate>
                                                                                </asp:TemplateField>

                                                                                <asp:TemplateField HeaderText="Product Name" HeaderStyle-HorizontalAlign="Left">
                                                                                    <ItemStyle HorizontalAlign="Left" Width="12%" />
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
                                                                                    <ItemStyle HorizontalAlign="Left" Width="3%" />
                                                                                    <ItemTemplate>
                                                                                        <asp:Label ID="Label9" runat="server" Text='<%# Eval("DP","{0:f}") %>'></asp:Label>
                                                                                    </ItemTemplate>
                                                                                </asp:TemplateField>
                                                                                <%--  <asp:TemplateField HeaderText="Margin" HeaderStyle-HorizontalAlign="Left">
                                                                                    <ItemStyle HorizontalAlign="Left" Width="50px" />
                                                                                    <ItemTemplate>
                                                                                          
                                                                                        <asp:Label ID="lblGmargin" runat="server" Text='<%# Eval("CMargin","{0:f}")%>'></asp:Label>
                                                                                    </ItemTemplate>
                                                                                </asp:TemplateField>--%>
                                                                                <%--  <asp:TemplateField HeaderText="CNF Margin" HeaderStyle-HorizontalAlign="Left">
                                                                                    <ItemStyle HorizontalAlign="Left" Width="10%" />
                                                                                    <ItemTemplate>
                                                                                          <asp:Label ID="lblcnfmarginG" runat="server">0.00</asp:Label>                                                                                          
                                                                                          <asp:Label ID="lblcomoid" runat="server" Text='<%# Eval("COMOID") %>' Visible="false"></asp:Label>
                                                                                    </ItemTemplate>
                                                                                </asp:TemplateField>--%>
                                                                                <asp:TemplateField HeaderText="TEWP" HeaderStyle-HorizontalAlign="Left">
                                                                                    <ItemStyle HorizontalAlign="Left" Width="5%" />
                                                                                    <ItemTemplate>
                                                                                        <asp:Label ID="lblTEWP" runat="server" Text='<%#Eval("TEWPSP","{0:f}") %>'>0.00</asp:Label>
                                                                                    </ItemTemplate>
                                                                                </asp:TemplateField>

                                                                                <asp:TemplateField HeaderText="Tax(%)" HeaderStyle-HorizontalAlign="Left">
                                                                                    <ItemStyle HorizontalAlign="Left" Width="8%" />
                                                                                    <ItemTemplate>
                                                                                        <asp:Label ID="lbltaxheadG" runat="server" Text='<%#Eval("TaxHead")%>' Visible="true"></asp:Label>
                                                                                        <asp:Label ID="lbltaxrateG" runat="server" Text='<%#Eval("TaxRate","{0:f}") %>' Visible="true"></asp:Label>
                                                                                        <asp:Label ID="lblGtaxAmount" runat="server" Text='<%#Eval("TaxAmount","{0:f}") %>' Visible="false"></asp:Label>
                                                                                        <%--<asp:Label ID="showTaxType" runat="server" Text='<%#Eval("Showtax") %>'></asp:Label>--%>
                                                                                    </ItemTemplate>
                                                                                </asp:TemplateField>
                                                                                <asp:TemplateField HeaderText="Tax Amount" HeaderStyle-HorizontalAlign="Left">
                                                                                    <ItemStyle HorizontalAlign="Left" Width="5%" />
                                                                                    <ItemTemplate>
                                                                                        <asp:Label ID="Label13" runat="server" Text='<%#Eval("TaxAmount","{0:f}") %>' Visible="true"></asp:Label>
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
                                                                                <%--<asp:TemplateField HeaderText="Net Amount" HeaderStyle-HorizontalAlign="Left">
                                                                                    <ItemStyle HorizontalAlign="Left" Width="50px" />
                                                                                    <ItemTemplate>                                                                                         
                                                                                        <asp:Label ID="Label10" runat="server"></asp:Label>
                                                                                    </ItemTemplate>
                                                                                </asp:TemplateField>--%>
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
                                                <tr>
                                                    <td>
                                                        <table cellpadding="0" cellspacing="0" id="TABFOOTER" runat="server" visible="false" width="100%">
                                                            <tr class="footer">
                                                                <td style="width: 100px"></td>
                                                                <td style="width: 100px"></td>
                                                                <td style="width: 100px"></td>
                                                                <td style="width: 100px"></td>
                                                                <td style="width: 100px"></td>
                                                            </tr>
                                                        </table>
                                                    </td>
                                                </tr>
                                                <tr>
                                                    <td style="height: 30px;">
                                                        <table id="FIELDSET1" runat="server" visible="false" style="width: 100%;">
                                                            <tr>
                                                                <td align="center" colspan="6" class="auto-style4">&nbsp;<asp:Label ID="lblMsg" Font-Size="12px" runat="server" ForeColor="#C00000" EnableViewState="false"></asp:Label>
                                                                </td>
                                                            </tr>
                                                            <tr>
                                                                <td colspan="3" style="border-bottom: 1px solid #4DA7C4;">Transfer Value Details :
                                                                </td>
                                                                <td align="right" colspan="3" style="border-bottom: 1px solid #4DA7C4;">Tax Exclusive Vendor Price(TEVP),Tax Exclusive Wholesale Price (TEWP)
                                                                </td>
                                                            </tr>
                                                            <tr>
                                                                <td colspan="6" align="right" style="width: 100%;">
                                                                    <table width="100%" style="border-bottom: 1px solid;">
                                                                        <tr>
                                                                            <td align="left" class="auto-style3">
                                                                                <table width="100%">
                                                                                    <tr>
                                                                                        <td align="right" style="width: 100px; height: 32px"></td>
                                                                                        <td style="width: 3px; height: 32px"></td>
                                                                                        <td align="left" style="width: 100px; height: 32px">&nbsp;
                                                                                        </td>
                                                                                    </tr>
                                                                                    <tr>
                                                                                        <td align="right" style="height: 5px" colspan="3">&nbsp;
                                                                                        </td>
                                                                                    </tr>
                                                                                    <tr>
                                                                                        <td align="right" style="width: 150px; height: 32px"></td>
                                                                                        <td style="width: 3px; height: 32px"></td>
                                                                                        <td align="left" style="width: 100px; height: 32px">&nbsp;
                                                                                        </td>
                                                                                    </tr>
                                                                                </table>
                                                                            </td>
                                                                            <td align="right" style="width: 65%;">
                                                                                <table id="TB1" width="50%" cellpadding="0" cellspacing="0" runat="server" style="width: 100%; font-family: Verdana; font-size: x-small;">
                                                                                    <tr>
                                                                                        <td align="right" class="auto-style2">
                                                                                            <strong>Total TEWP (Rs.)</strong>
                                                                                        </td>
                                                                                        <td align="left" axis="left" style="width: 2%;">:
                                                                                        </td>
                                                                                        <td align="right" colspan="2" style="width: 18%;">
                                                                                            <asp:Label ID="lblSubT" runat="server" Text="0.00"></asp:Label>
                                                                                        </td>
                                                                                    </tr>
                                                                                    <tr>
                                                                                        <td align="right" class="auto-style2">
                                                                                            <strong>(+) Tax Amount (Rs.)</strong>
                                                                                        </td>
                                                                                        <td align="left" axis="left" style="width: 2%;">:
                                                                                        </td>
                                                                                        <td align="left" class="auto-style1"></td>
                                                                                        <td align="right">
                                                                                            <asp:Label ID="lblTax" runat="server">0.00</asp:Label>
                                                                                        </td>
                                                                                    </tr>
                                                                                    <tr>
                                                                                        <td align="right" class="auto-style2">
                                                                                            <strong style="color: Blue;">Total Net&nbsp; </strong>
                                                                                        </td>
                                                                                        <td style="width: 2%;" axis="left" align="left">:
                                                                                        </td>
                                                                                        <td align="right" colspan="2" style="width: 18%;">
                                                                                            <asp:Label ID="lbltotalnet" runat="server" Width="71px">0.00</asp:Label>
                                                                                        </td>
                                                                                    </tr>
                                                                                    <tr>
                                                                                        <td align="right" class="auto-style2">
                                                                                            <strong>Shipping Charge&nbsp; </strong>
                                                                                        </td>
                                                                                        <td style="width: 2%;" axis="left" align="left">:
                                                                                        </td>
                                                                                        <td align="center" colspan="0" class="auto-style1">
                                                                                            <asp:TextBox ID="lblhandling" runat="server" Width="71px" Font-Size="10px" AutoPostBack="true" OnTextChanged="lblhandling_TextChanged">0.00</asp:TextBox>
                                                                                        </td>
                                                                                        <td align="right">
                                                                                            <asp:Label ID="lblshipcharge" runat="server">0.00</asp:Label>
                                                                                        </td>
                                                                                    </tr>
                                                                                    <tr>
                                                                                        <td align="right" class="auto-style2">
                                                                                            <strong>Grand Total</strong>
                                                                                        </td>
                                                                                        <td style="width: 2%;" axis="left" align="left">:
                                                                                        </td>
                                                                                        <td align="right" colspan="2" style="width: 18%; color: Black">
                                                                                            <asp:Label ID="lblGT" runat="server" Width="71px">0.00</asp:Label>
                                                                                        </td>
                                                                                    </tr>
                                                                                </table>
                                                                            </td>
                                                                        </tr>
                                                                    </table>
                                                                </td>
                                                            </tr>
                                                            <tr>
                                                                <td align="center" colspan="6">&nbsp;<asp:Label ID="Label1" Font-Size="12px" runat="server" ForeColor="#C00000" EnableViewState="false"></asp:Label>
                                                                </td>
                                                            </tr>
                                                            <tr>
                                                                <td align="center" colspan="6">
                                                                    <asp:ValidationSummary ID="ValidationSummary1" runat="server" ShowMessageBox="True" ShowSummary="False" ValidationGroup="g1" />
                                                                </td>
                                                            </tr>
                                                            <tr>
                                                                <td colspan="6" align="center" style="height: 25px;">
                                                                    <asp:HiddenField ID="HiddenField1" runat="server" />
                                                                    <asp:ImageButton ID="btnsubmit" runat="server"
                                                                        ImageUrl="~/images/but_submit.gif" OnClick="btnsubmit_Click"
                                                                        OnClientClick="return validate()" Text="Submit" Style="height: 17px" />
                                                                    &nbsp; &nbsp;
                                                                    <asp:ImageButton ID="btncancel1" runat="server" ImageUrl="~/images/but_cancel.gif" OnClick="btncancel1_Click" Text="Cancel" />
                                                                </td>
                                                            </tr>
                                                        </table>
                                                    </td>
                                                </tr>
                                            </table>
                                        </td>
                                    </tr>
                                    <tr>
                                        <td align="center" colspan="3">
                                            <table id="Table2" runat="server" width="100%">
                                                <tr>
                                                    <td>&nbsp;
                                                    </td>
                                                </tr>
                                                <tr>
                                                    <td>
                                                        <table cellpadding="0" cellspacing="0" id="Table3" runat="server" visible="false" width="100%">
                                                            <tr class="footer">
                                                                <td style="width: 100px"></td>
                                                                <td style="width: 100px"></td>
                                                                <td style="width: 100px"></td>
                                                                <td style="width: 100px"></td>
                                                                <td style="width: 100px"></td>
                                                            </tr>
                                                        </table>
                                                    </td>
                                                </tr>
                                                <tr>
                                                    <td style="height: 30px;">
                                                        <table id="Table6" runat="server" style="width: 100%;">
                                                            <tr>
                                                                <td align="center">
                                                                    <asp:Repeater ID="repeter1" runat="server" OnItemDataBound="repeter1_ItemDataBound1">
                                                                        <HeaderTemplate>
                                                                            <table id="tblDataTables" cellpadding="0" cellspacing="0" class="display format" style="width: 100%;">
                                                                                <thead>
                                                                                    <tr>
                                                                                        <th style="width: 30px">S.No.
                                                                                        </th>
                                                                                        <th style="width: 100px">TO No.
                                                                                        </th>
                                                                                        <th style="width: 100px">TO Date
                                                                                        </th>
                                                                                        <th style="width: 100px">Expected Date
                                                                                        </th>
                                                                                        <th style="width: 100px">From
                                                                                        </th>
                                                                                        <th style="width: 100px">To
                                                                                        </th>
                                                                                        <th style="width: 50px">No. of ITEM
                                                                                        </th>
                                                                                        <th style="width: 100px">No. of Quantity
                                                                                        </th>
                                                                                        <th style="width: 100px">Status
                                                                                        </th>
                                                                                        <th style="width: 100px">Invoice No.
                                                                                        </th>
                                                                                        <th align="center" style="width: 100px">Details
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
                                                                                    <asp:Label ID="Label4" runat="server" Visible="false" Text='<%#Eval("postatus") %>'></asp:Label>
                                                                                </td>
                                                                                <td align="left" style="width: 100px">
                                                                                    <asp:Label ID="lblrequistioner" runat="server" Text='<%# Eval("branchname")%>'></asp:Label>
                                                                                    <asp:Label ID="lblpoid" runat="server" Visible="false" Text='<%#Eval("poid") %>'></asp:Label>
                                                                                    <asp:Label ID="lblnote" runat="server" Visible="false"></asp:Label>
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
                                                                                <td align="right" style="width: 50px">
                                                                                    <a id="grdAnchor" runat="server" rel="gb_page_center[500,300]">
                                                                                        <asp:Label ID="lblinvoice" runat="server"></asp:Label>
                                                                                    </a>
                                                                                </td>
                                                                                <td align="center" style="width: 100px">
                                                                                    <asp:HyperLink ID="hyp" runat="server" NavigateUrl='<%# Eval("poid","GeneratetoFranchDetails.aspx?id={0}") %>' Text="Details"></asp:HyperLink>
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
                                                                            <td style="width: 100px"></td>
                                                                            <td style="width: 100px"></td>
                                                                            <td style="width: 100px"></td>
                                                                            <td style="width: 100px"></td>
                                                                            <td style="width: 100px"></td>
                                                                            <td style="width: 100px"></td>
                                                                            <td style="width: 50px"></td>
                                                                        </tr>
                                                                    </table>
                                                                </td>
                                                            </tr>
                                                        </table>
                                                        <table>
                                                            <tr>
                                                                <td>
                                                                    <div style="margin-left: 40px;">
                                                                        <asp:GridView ID="gridview" runat="server" Visible="false" AutoGenerateColumns="false">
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
                            <Triggers>
                                <asp:PostBackTrigger ControlID="btnSearch" />
                                <asp:PostBackTrigger ControlID="btnReset" />
                            </Triggers>
                        </asp:UpdatePanel>
                    </td>
                </tr>
            </table>
        </div>
    </div>
</asp:Content>
