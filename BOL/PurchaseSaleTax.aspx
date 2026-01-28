<%@ Page Title="" Language="C#" MasterPageFile="~/dynamic.master" AutoEventWireup="true"
    CodeFile="PurchaseSaleTax.aspx.cs" Inherits="Purc_de_TaxReport" %>

<%@ Register Assembly="AjaxControlToolkit" Namespace="AjaxControlToolkit" TagPrefix="cc1" %>
<asp:Content ID="Content1" ContentPlaceHolderID="ContentPlaceHolder1" runat="Server">
    <style type="text/css">
        a[bubbletooltip]:link, a[bubbletooltip]:visited
        {
            text-decoration: none;
            position: relative;
            color: red;
        }
        
        a[bubbletooltip]:before
        {
        }
        
        a[bubbletooltip]:after
        {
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
        
        a[bubbletooltip]:hover:before, a[bubbletooltip]:hover:after
        {
            visibility: visible;
            -moz-transition: visibility 0s linear .3s;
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
                null,
                               
                                 null,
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
    <script language="javascript" type="text/javascript">
        function valid() {

            if (document.getElementById('<%=DDwarehouse.ClientID%>').selectedIndex == 0) {
                alert("Select Warehouse !!");
                document.getElementById('<%=DDwarehouse.ClientID%>').focus();
                return false;
            }






            return true;
        }

        function IsNumeric(sText) {
            var ValidChars = "0123456789.";
            var IsNumber = true;
            var Char;
            for (i = 0; i < sText.length && IsNumber == true; i++) {
                Char = sText.charAt(i);
                if (ValidChars.indexOf(Char) == -1) {
                    IsNumber = false;
                }
            }
            return IsNumber;
        }
    </script>
    <style>
        .tableHeading_pdp
        {
            background-image: url("../../images/bullet.gif");
            background-repeat: no-repeat;
            background-position: left;
            font-family: Verdana;
            font-size: small;
            text-align: left;
            padding-left: 30px;
            height: 20px;
            border-bottom: 1px solid #0099CC;
            vertical-align: middle;
            color: Black;
            word-spacing: 2px;
        }
        .table_pdp
        {
            box-shadow: inset 0px 0px 8px #90B6D8;
            border: 1px solid #0099CC;
            font-family: Verdana;
            font-size: 10px;
            color: Black;
        }
    </style>
    <div class="content_pane_cont" id="contentPane">
        <div class="content_pane_mid">
            <div class="content_pane_top_head">
            </div>
            <div class="content_pane_top_status">
                Purchase Tax Details
            </div>
            <div class="content_pane_top_sep">
            </div>
        </div>
        <div align="center" style="width: 100%; font-size: 11px;">
            <table border="0" cellpadding="0" cellspacing="0" width="100%">
                <tr>
                    <td align="center">
                        <table border="0" cellpadding="0" cellspacing="0" width="100%" style="text-align: center;">
                            <tr>
                                <td align="center">
                                <asp:Label ID="lblmessage" runat="server" ForeColor="Red" EnableViewState="false"></asp:Label>
                                    <table id="tblStateGrid" runat="server" width="100%">
                                        <tr>
                                            <td align="center" style="height: 90px;">
                                                <table width="95%" class="table_pdp">
                                                    <tr>
                                                        <td height="30px" align="left" style="padding-left: 15px; width: 20%;">
                                                        <span style="color: Red;">* </span>
                                                            <asp:DropDownList ID="DDyear" runat="server" Width="152px" Font-Size="11px" AutoPostBack="True"
                                                                OnSelectedIndexChanged="DDyear_SelectedIndexChanged">
                                                            </asp:DropDownList>
                                                        </td>
                                                        <td height="30px" align="left" style="padding-left: 15px; width: 20%;">
                                                            <span style="color: Red;">* </span>
                                                            <asp:DropDownList ID="DDwarehouse" runat="server" Font-Size="11px" Width="152px">
                                                            </asp:DropDownList>
                                                        </td>
                                                        <td height="30px" align="left" style="padding-left: 15px; width: 20%;">
                                                        
                                                            <asp:DropDownList ID="DDmonth" runat="server" Font-Size="11px" Width="152px">
                                                            </asp:DropDownList>
                                                        </td>
                                                        <td height="30px" align="left" style="padding-left: 15px; width: 20%;">
                                                         
                                                            <asp:DropDownList ID="DDtaxhead" runat="server" Font-Size="11px" Width="152px">
                                                            </asp:DropDownList>
                                                        </td>
                                                        <td align="center" style="width: 20%;">
                                                            <asp:ImageButton ID="ImageButton1" runat="server" ImageUrl="~/images/but_submit.gif"
                                                                OnClick="ImageButton1_Click" />&nbsp;
                                                            <asp:ImageButton ID="ImageButton2" runat="server" ImageUrl="~/images/but_reset.gif"
                                                                OnClick="ImageButton2_Click" />
                                                        </td>
                                                        <td>
                                                            <asp:ImageButton ID="imageexcel" Style="margin-left: 50px;" runat="server" ImageUrl="~/images/Excel-32-d.gif"
                                                                ToolTip="Export To Excel" OnClick="imageexcel_Click" />
                                                        </td>
                                                    </tr>
                                                </table>
                                            </td>
                                        </tr>
                                        <tr id="tttble" runat="server">
                                            <td align="center">
                                                <table border="0" cellpadding="0" cellspacing="0" width="96%" style="text-align: center;">
                                                    <tr>
                                                        <td align="left" style="width: 40%; padding-left: 10px;">
                                                            <table cellpadding="0" cellspacing="0" width="100%" style="font-size: 8pt; font-family: Verdana;">
                                                                <tr>
                                                                    <td align="left">
                                                                        &nbsp;
                                                                    </td>
                                                                </tr>
                                                                <tr>
                                                                    <td align="left">
                                                                        <asp:Label ID="lblcompany" runat="server">Retails Details</asp:Label>
                                                                    </td>
                                                                </tr>
                                                                <tr>
                                                                    <td align="left">
                                                                        C/o:
                                                                        <asp:Label ID="lblPDPName" runat="server">PDP Name</asp:Label>
                                                                    </td>
                                                                </tr>
                                                                <tr>
                                                                    <td align="left">
                                                                        <asp:Label ID="lblPDPAddress1" runat="server">PDP Adress1</asp:Label>
                                                                    </td>
                                                                </tr>
                                                                <tr>
                                                                    <td align="left">
                                                                        <asp:Label ID="lblPDPAddress2" runat="server">PDP Adress2</asp:Label>
                                                                    </td>
                                                                </tr>
                                                            </table>
                                                        </td>
                                                        <td style="width: 20%;">
                                                            &nbsp;
                                                        </td>
                                                        <td align="right" style="width: 40%;">
                                                            <table width="100%" style="font-size: 8pt; font-family: Verdana;">
                                                                <tr>
                                                                    <td align="right" style="width: 48%;">
                                                                        &nbsp;
                                                                    </td>
                                                                    <td align="center" style="width: 2%;">
                                                                        &nbsp;
                                                                    </td>
                                                                    <td align="left" style="width: 60%;">
                                                                        &nbsp;
                                                                    </td>
                                                                </tr>
                                                                <tr>
                                                                    <td align="right" style="width: 48%;">
                                                                        Date
                                                                    </td>
                                                                    <td align="center" style="width: 2%;">
                                                                        :
                                                                    </td>
                                                                    <td align="left" style="width: 60%;">
                                                                        <asp:Label ID="lbldate" runat="server">Date</asp:Label>
                                                                    </td>
                                                                </tr>
                                                                <tr>
                                                                    <td align="right" style="width: 48%;">
                                                                        Month
                                                                    </td>
                                                                    <td align="center" style="width: 2%;">
                                                                        :
                                                                    </td>
                                                                    <td align="left" style="width: 60%;">
                                                                        <asp:Label ID="lblmonth" runat="server">Month</asp:Label>
                                                                    </td>
                                                                </tr>
                                                                <tr>
                                                                    <td align="right" style="width: 48%;">
                                                                        Year
                                                                    </td>
                                                                    <td align="center" style="width: 2%;">
                                                                        :
                                                                    </td>
                                                                    <td align="left" style="width: 60%;">
                                                                        <asp:Label ID="lblyear" runat="server"> Year</asp:Label>
                                                                    </td>
                                                                </tr>
                                                                <tr>
                                                                    <td align="right" style="width: 48%;">
                                                                    </td>
                                                                    <td align="center" style="width: 2%;">
                                                                    </td>
                                                                    <td align="left" style="width: 60%;">
                                                                    </td>
                                                                </tr>
                                                                <tr>
                                                                    <td align="right" style="width: 48%;">
                                                                    </td>
                                                                    <td align="center" style="width: 2%;">
                                                                    </td>
                                                                    <td align="left" style="width: 60%;">
                                                                    </td>
                                                                </tr>
                                                            </table>
                                                        </td>
                                                    </tr>
                                                    <tr>
                                                        <td colspan="3">
                                                        </td>
                                                    </tr>
                                                </table>
                                            </td>
                                        </tr>
                                        <tr>
                                            <td>
                                                <asp:Repeater ID="Repeater1" runat="server" >
                                                    <HeaderTemplate>
                                                        <table id="tblDataTables" cellpadding="0" cellspacing="0" class="display format"
                                                            style="width: 100%;">
                                                            <thead>
                                                                <tr>
                                                                    <th>
                                                                        Sl.No.
                                                                    </th>
                                                                    <th>
                                                                        Receive Note
                                                                    </th>
                                                                   <%-- <th>
                                                                        Comment
                                                                    </th>--%>
                                                                    <th>
                                                                        Vendor TIN/GRN
                                                                    </th>
                                                                    <th>
                                                                        Vendor Name
                                                                    </th>
                                                                    <th>
                                                                        Invoice No
                                                                    </th>
                                                                    <th>
                                                                        Invoice Date
                                                                    </th>
                                                                    <th>
                                                                        Commodity
                                                                    </th>
                                                                    <th>
                                                                        Tax Head
                                                                    </th>
                                                                    <th>
                                                                        Excluding
                                                                    </th>
                                                                    <th>
                                                                        Rate %
                                                                    </th>
                                                                    <th>
                                                                        Rate Paid
                                                                    </th>
                                                                </tr>
                                                            </thead>
                                                    </HeaderTemplate>
                                                    <ItemTemplate>
                                                        <tr>
                                                            <td>
                                                                <%# Container.ItemIndex + 1 %>
                                                            </td>
                                                            <td>
                                                                <%# Eval("vendorInvoiceno")%>
                                                            </td>
                                                           <%-- <td>
                                                                <%# Eval("comment")%>
                                                            </td>--%>
                                                            <td>
                                                                <%# Eval("vTIN")%>
                                                            </td>
                                                            <td>
                                                                <%# Eval("vname")%>
                                                            </td>
                                                            <td>
                                                                <%# Eval("notecode") %>
                                                            </td>
                                                            <td>
                                                                <%# Eval("recievedON", "{0:dd/MM/yyyy}")%>
                                                            </td>
                                                            <td>
                                                                <%# Eval("commodityname")%>
                                                            </td>
                                                            <td>
                                                                <%# Eval("class") %>
                                                            </td>
                                                            <td>
                                                                <%# Eval("taxAmountEx", "{0:f}")%>
                                                            </td>
                                                            <td>
                                                              <%# Eval("taxrate","{0:f}")%>
                                                            </td>
                                                            <td>
                                                                <%# Eval("taxPaid", "{0:f}")%>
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
                                            <td id="tdexcelhead" runat="server" visible="false">
                                                <asp:GridView ID="gridview12" runat="server" AutoGenerateColumns="false" Width="100%"
                                                    ShowFooter="true" ShowHeader="true" GridLines="Both" OnRowDataBound="gridview12_RowDataBound">
                                                    <Columns>
                                                        <asp:TemplateField>
                                                            <HeaderTemplate>
                                                                <table width="100%" cellpadding="0" cellspacing="0" style="font-family: Calibri;
                                                                    font-size: 12px; border-bottom: 1px solid black;">
                                                                    <tr>
                                                                        <%--<td style="width: 1%; text-align: center;">
                                                                        </td>--%>
                                                                         <td style="width: 30%; text-align: left;">
                                                                            <span>TIN/GRN :</span>
                                                                           <asp:Label ID="lbltin" runat="server"></asp:Label>,&nbsp;
                                                                        </td>
                                                                    
                                                                      <%--  <td style="width: 30%; text-align: left;">
                                                                            <span>Store :</span>
                                                                            <asp:Label ID="lblStoreNameG" runat="server"></asp:Label>,&nbsp;
                                                                        </td>--%>
                                                                        <td style="width: 10%; text-align: left;">
                                                                            <span>Year :</span>
                                                                            <asp:Label ID="lblyearr" runat="server"></asp:Label>;
                                                                        </td>
                                                                        <td style="width: 10%; text-align: left;">
                                                                            <span>Month :</span>
                                                                            <asp:Label ID="lblfromdateG" runat="server"></asp:Label>;
                                                                        </td>
                                                                        <td style="width: 10%; text-align: left;">
                                                                            <span>Date :</span>
                                                                            <asp:Label ID="lbldatee" runat="server"></asp:Label>
                                                                        </td>
                                                                    </tr>
                                                                </table>
                                                                <table cellpadding="0" cellspacing="0" width="100%" style="font-family: Calibri;
                                                                    font-size: 12px; border-bottom: 1px solid black;">
                                                                    <tr>
                                                                        <td style="width: 2%; text-align: center;">
                                                                            SL.No.
                                                                        </td>
                                                                        <td style="width: 10%; text-align: left;">
                                                                           Seller's TIN
                                                                        </td>
                                                                        <td style="width: 10%; text-align: left;">
                                                                            Name Of The Seller
                                                                        </td>
                                                                        <td style="width: 10%; text-align: left;">
                                                                           Invoice No
                                                                        </td>
                                                                        <td style="width: 10%; text-align: left;">
                                                                           Invoice Date
                                                                        </td>
                                                                        <%-- <td style="width: 10%; text-align: center;">
                                                                            SKU No.
                                                                        </td>--%>
                                                                        <td style="width: 10%; text-align: center;">
                                                                           Name Of The Commodity
                                                                        </td>
                                                                        <td style="width: 9%; text-align: center;">
                                                                            Value Excluding Vat In Rupee
                                                                        </td>
                                                                        <td style="width: 9%; text-align: center;">
                                                                          Rat Of Tax %
                                                                        </td>
                                                                       
                                                                        <td style="width: 20%; text-align: left;">
                                                                            Vate Paid In Rupee 
                                                                        </td>
                                                                    </tr>
                                                                </table>
                                                            </HeaderTemplate>
                                                            <ItemTemplate>
                                                                <table cellpadding="0" cellspacing="0" width="100%" style="font-family: Calibri;
                                                                    font-size: 12px;">
                                                                    <tr>
                                                                        <td style="width: 1%; text-align: center;">
                                                                            <asp:Label ID="lblsno" runat="server" Text="<%# Container.DataItemIndex+1 %>"></asp:Label>
                                                                        </td>
                                                                     <%--   <td style="width: 10%; text-align: left;">
                                                                            <asp:Label ID="lblbranch" runat="server" Text='<%# Eval("NoteCode") %>'></asp:Label>
                                                                        </td>--%>
                                                                        <td style="width: 10%; text-align: left;">
                                                                            <asp:Label ID="Label2" runat="server" Text='<%# Eval("vTIN") %>'></asp:Label>
                                                                        </td>
                                                                        <td style="width: 10%; text-align: left;">
                                                                            <asp:Label ID="Lblstorename" runat="server" Text='<%# Eval("Vname")%>'></asp:Label>
                                                                        </td>
                                                                        <td style="width: 10%; text-align: left;">
                                                                            <asp:Label ID="Lblcntctprson" runat="server" Text='<%# Eval("notecode")%>'></asp:Label>
                                                                        </td>
                                                                       
                                                                        <td style="width: 10%; text-align: center;">
                                                                            <asp:Label ID="Lbladdress" runat="server" Text='<%# Eval("recievedON", "{0:dd/MM/yyyy}")%>'></asp:Label>
                                                                        </td>
                                                                        <td style="width: 9%; text-align: center;">
                                                                            <asp:Label ID="lblVCost" runat="server" Text='<%# Eval("commodityname") %>'></asp:Label>
                                                                        </td>
                                                                        <%--<td style="width: 10%; text-align: center;">
                                                                            <asp:Label ID="f" runat="server" Text='<%# Eval("class") %>'></asp:Label>
                                                                        </td>--%>
                                                                        <td style="width: 10%; text-align: center;">
                                                                            <asp:Label ID="Label1" runat="server" Text='<%# Eval("TaxAmountEx")%>'></asp:Label>
                                                                        </td>
                                                                        <td style="width: 9%; text-align: center;">
                                                                            <asp:Label ID="Label3" runat="server" Text='<%# Eval("taxrate") %>'></asp:Label>
                                                                        </td>
                                                                        <td style="width: 10%; text-align: center;">
                                                                            <asp:Label ID="Label4" runat="server" Text='<%# Eval("taxpaid") %>'></asp:Label>
                                                                        </td>
                                                                        <%-- <td style="width: 20%; text-align: left;">
                                                                            <asp:Label ID="lblRemark" runat="server" Text='<%# Eval("transRemarks") %>'></asp:Label>
                                                                        </td>--%>
                                                                    </tr>
                                                                </table>
                                                            </ItemTemplate>
                                                            <FooterTemplate>
                                                                <table width="100%" cellpadding="0" cellspacing="0" style="font-family: Calibri;
                                                                    font-size: 12px; text-align: right;">
                                                                    <tr>
                                                                        <%-- <td style="width: 1%; text-align: center;">
                                                                        </td>
                                                                        <td style="width: 10%; text-align: left;">
                                                                        </td>
                                                                        <td style="width: 10%; text-align: left;">
                                                                        </td>
                                                                        <td style="width: 10%; text-align: left;">
                                                                        </td>
                                                                        <td style="width: 10%; text-align: left;">
                                                                        </td>
                                                                        <td style="width: 10%; text-align: center;">
                                                                        </td>
                                                                        <td style="width: 10%; text-align: center;">
                                                                            Total&nbsp;:&nbsp;
                                                                        </td>
                                                                        <td style="width: 9%; text-align: center;">
                                                                            IN&nbsp;=&nbsp;
                                                                            <asp:Label ID="footertotalcreditPlushQHG" runat="server">0</asp:Label>,
                                                                        </td>
                                                                        <td style="width: 10%; text-align: center;">
                                                                            &nbsp; OUT&nbsp;=&nbsp;<asp:Label ID="footertotaldebitplushoutG" runat="server">0</asp:Label>,
                                                                        </td>
                                                                        <td style="width: 20%; text-align: center;">
                                                                            &nbsp; Bal.&nbsp;=&nbsp;
                                                                            <asp:Label ID="lblbalanceINminudOUTG" runat="server">0</asp:Label>
                                                                        </td>--%>
                                                                    </tr>
                                                                </table>
                                                            </FooterTemplate>
                                                        </asp:TemplateField>
                                                    </Columns>
                                                </asp:GridView>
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
