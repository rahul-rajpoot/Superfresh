<%@ Page Title="" Language="C#" MasterPageFile="~/WH/WHdynamic.master" AutoEventWireup="true"
    CodeFile="ReceivedNoteDetailsB.aspx.cs" Inherits="HO_ReceivedNoteDetailsB" %>

<asp:Content ID="Content1" ContentPlaceHolderID="ContentPlaceHolder1" runat="Server">
    <script language="javascript" type="text/javascript">
        function isNumberKey(evt) {
            var charCode = (evt.which) ? evt.which : event.keyCode
            if (charCode > 31 && (charCode < 48 || charCode > 57)) {
                alert("Please Enter Only Numeric Value:");
                return false;
            }
            return true;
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
						{ "sType": 'string-case', "aTargets": [7] }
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

                                ]
            });
        });

    </script>
    <script language="javascript" type="text/javascript">
        function callPrint() {
            w = window.open("../Common/HOReceivingNoteDetails.html", "", "location=0,status=1,scrollbars=1,width=1000,height=1100");
            w.moveTo(0, 0);

        }
        function p_onclick() {

        }

        function p_onclick() {

        }

    </script>
    <div class="content_pane_top">
        <div class="content_pane_top_right">
            <div class="content_pane_mid">
                <div class="content_pane_top_head">
                </div>
                <div class="content_pane_top_status">
                    Receiving Note Details</div>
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
                                        <td align="center">
                                            <table id="printT" class="infoTable" style="width: 100%; box-shadow: inset 0px 0px 8px #90B6D8;
                                                border-radius: 10px;">
                                                <tr>
                                                    <td align="center" style="width: 20%;">
                                                        <table width="100%">
                                                            <tr>
                                                                <td align="left" style="padding-left: 15px;">
                                                                    <asp:Image ID="conpanylogo" runat="server" Width="100px" Height="100px" />
                                                                </td>
                                                            </tr>
                                                        </table>
                                                    </td>
                                                    <td align="left" style="width: 50%;">
                                                        <table width="100%">
                                                            <tr>
                                                                <td align="left" rowspan="4">
                                                                    &nbsp;
                                                                </td>
                                                            </tr>
                                                        </table>
                                                    </td>
                                                    <td align="left" style="width: 30%;">
                                                        <table width="100%" style="height: 70px;">
                                                            <tr>
                                                                <td align="left" style="width: 30%">
                                                                    TO Number
                                                                </td>
                                                                <td align="center" style="width: 5%">
                                                                    :
                                                                </td>
                                                                <td align="left" style="width: 65%">
                                                                    <asp:Label ID="lblponumber" runat="server">N/A</asp:Label>
                                                                </td>
                                                            </tr>
                                                            <tr>
                                                                <td align="left" style="width: 30%">
                                                                    TO Date
                                                                </td>
                                                                <td align="center" style="width: 5%">
                                                                    :
                                                                </td>
                                                                <td align="left" style="width: 65%">
                                                                    <asp:Label ID="lblpodate" runat="server">N/A</asp:Label>
                                                                </td>
                                                            </tr>
                                                            <tr>
                                                                <td align="left" style="width: 30%">
                                                                    Invoice No.
                                                                </td>
                                                                <td align="center" style="width: 5%">
                                                                    :
                                                                </td>
                                                                <td align="left" style="width: 65%">
                                                                    <asp:Label ID="lblinvoiceno" runat="server">N/A</asp:Label>
                                                                </td>
                                                            </tr>
                                                            <tr>
                                                                <td align="left" style="width: 30%">
                                                                    Date
                                                                </td>
                                                                <td align="center" style="width: 5%">
                                                                    :
                                                                </td>
                                                                <td align="left" style="width: 65%">
                                                                    <asp:Label ID="lblcurrentdate" runat="server">N/A</asp:Label>
                                                                </td>
                                                            </tr>
                                                            <tr>
                                                                <td align="left" style="width: 30%">
                                                                </td>
                                                                <td align="center" style="width: 5%">
                                                                </td>
                                                                <td align="left" style="width: 65%">
                                                                </td>
                                                            </tr>
                                                        </table>
                                                    </td>
                                                </tr>
                                                <tr>
                                                    <td colspan="3" align="center">
                                                        <table width="100%">
                                                            <thead>
                                                                <tr style="background: #DDDDD7; border: 1px solid #000000; height: 25px; font-weight: bold;">
                                                                    <td align="left" style="border: 1px solid #000000;">
                                                                        Consignee
                                                                    </td>
                                                                    <td align="left" style="border: 1px solid #000000;">
                                                                        Receiving Note
                                                                    </td>
                                                                </tr>
                                                            </thead>
                                                            <tbody>
                                                                <tr>
                                                                    <td align="center" style="width: 30%;">
                                                                        <table width="100%" style="height: 70px;">
                                                                            <tr>
                                                                                <td align="left" style="width: 30%">
                                                                                    Address
                                                                                </td>
                                                                                <td align="center" style="width: 5%">
                                                                                    :
                                                                                </td>
                                                                                <td align="left" style="width: 65%">
                                                                                    <table width="100%">
                                                                                        <tr>
                                                                                            <td align="left" style="width: 60%">
                                                                                                <asp:Label ID="lblcaddress" runat="server" Width="200px">N/A</asp:Label>
                                                                                            </td>
                                                                                            <td align="center" style="width: 50%">
                                                                                                <%--  <asp:CheckBox ID="cform" runat="server" Text="C Form" />--%>
                                                                                            </td>
                                                                                        </tr>
                                                                                    </table>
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
                                                                                    <asp:Label ID="lblCmobile" runat="server">N/A</asp:Label>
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
                                                                                    <asp:Label ID="lblcemail" runat="server">N/A</asp:Label>
                                                                                </td>
                                                                            </tr>
                                                                            <tr>
                                                                                <td align="left" style="width: 30%">
                                                                                    GSTIN
                                                                                </td>
                                                                                <td align="center" style="width: 5%">
                                                                                    :
                                                                                </td>
                                                                                <td align="left" style="width: 65%">
                                                                                    <asp:Label ID="lblcfax" runat="server">N/A</asp:Label>
                                                                                </td>
                                                                            </tr>
                                                                            <tr>
                                                                                <td align="left" style="width: 30%">
                                                                                    Website
                                                                                </td>
                                                                                <td align="center" style="width: 5%">
                                                                                    :
                                                                                </td>
                                                                                <td align="left" style="width: 65%">
                                                                                    <asp:Label ID="lblcwebsite" runat="server">N/A</asp:Label>
                                                                                </td>
                                                                            </tr>
                                                                        </table>
                                                                    </td>
                                                                    <td align="left" style="width: 30%;">
                                                                        <table width="100%">
                                                                            <tr>
                                                                                <td>
                                                                                    Receiving Note
                                                                                </td>
                                                                                <td>
                                                                                    :
                                                                                </td>
                                                                                <td>
                                                                                    <asp:Label ID="lblRecNote" runat="server"></asp:Label>
                                                                                </td>
                                                                            </tr>
                                                                            <tr>
                                                                                <td>
                                                                                    Receiving Note date
                                                                                </td>
                                                                                <td>
                                                                                    :
                                                                                </td>
                                                                                <td>
                                                                                    <asp:Label ID="lblRecNoteDate" runat="server"></asp:Label>
                                                                                </td>
                                                                            </tr>
                                                                            <tr>
                                                                                <td>
                                                                                    Generated By
                                                                                </td>
                                                                                <td>
                                                                                    :
                                                                                </td>
                                                                                <td>
                                                                                    <asp:Label ID="lblGeneratedBy" runat="server"></asp:Label>
                                                                                </td>
                                                                            </tr>
                                                                            <tr>
                                                                                <td>
                                                                                 Remark
                                                                                </td>
                                                                                <td>
                                                                                    :
                                                                                </td>
                                                                                <td>
                                                                                    <asp:Label ID="lblRemark" runat="server"></asp:Label>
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
                                                    <td colspan="3" align="center">
                                                        <table width="100%">
                                                            <thead>
                                                                <tr style="background: #DDDDD7; border: 1px solid #000000; height: 25px; font-weight: bold;">
                                                                    <td align="left" style="border: 1px solid #000000;">
                                                                        Consignor Details
                                                                    </td>
                                                                    <td align="left" style="border: 1px solid #000000;">
                                                                        Shipping Address
                                                                    </td>
                                                                </tr>
                                                            </thead>
                                                            <tbody>
                                                                <tr>
                                                                    <td align="center" style="width: 30%;">
                                                                        <table width="100%" style="height: 70px;">
                                                                            <tr>
                                                                                <td align="left" style="width: 30%;">
                                                                                    Name
                                                                                </td>
                                                                                <td align="center" style="width: 5%">
                                                                                    :
                                                                                </td>
                                                                                <td align="left" style="width: 65%;">
                                                                                    <table width="100%">
                                                                                        <tr>
                                                                                            <td align="left" style="width: 60%">
                                                                                                <asp:Label ID="lblwarehousename" runat="server" Width="200px" Height="20px">N/A</asp:Label>
                                                                                            </td>
                                                                                            <td align="center" style="width: 50%">
                                                                                            </td>
                                                                                        </tr>
                                                                                    </table>
                                                                                </td>
                                                                            </tr>
                                                                            <tr>
                                                                                <td align="left" style="width: 30%;">
                                                                                    Address
                                                                                </td>
                                                                                <td align="center" style="width: 5%">
                                                                                    :
                                                                                </td>
                                                                                <td align="left" style="width: 65%;">
                                                                                    <asp:Label ID="Lblwaddress" runat="server">N/A</asp:Label>
                                                                                </td>
                                                                            </tr>
                                                                            <tr>
                                                                                <td align="left" style="width: 30%;">
                                                                                    Contact No.
                                                                                </td>
                                                                                <td align="center" style="width: 5%">
                                                                                    :
                                                                                </td>
                                                                                <td align="left" style="width: 65%;">
                                                                                    <asp:Label ID="Lblwcontactno" runat="server">N/A</asp:Label>
                                                                                </td>
                                                                            </tr>
                                                                            <tr>
                                                                                <td align="left" style="width: 30%;">
                                                                                    GSTIN
                                                                                </td>
                                                                                <td align="center" style="width: 5%">
                                                                                    :
                                                                                </td>
                                                                                <td align="left" style="width: 65%;">
                                                                                    <asp:Label ID="Lblwfax" runat="server">N/A</asp:Label>
                                                                                </td>
                                                                            </tr>
                                                                            <tr>
                                                                                <td align="left" style="width: 30%;">
                                                                                    Email
                                                                                </td>
                                                                                <td align="center" style="width: 5%">
                                                                                    :
                                                                                </td>
                                                                                <td align="left" style="width: 65%;">
                                                                                    <asp:Label ID="Lblweamil" runat="server">N/A</asp:Label>
                                                                                </td>
                                                                            </tr>
                                                                        </table>
                                                                    </td>
                                                                    <td align="left" style="width: 30%;">
                                                                        <table width="100%" style="height: 70px;">
                                                                            <tr>
                                                                                <td align="left" style="width: 30%;">
                                                                                    Name
                                                                                </td>
                                                                                <td align="center" style="width: 5%">
                                                                                    :
                                                                                </td>
                                                                                <td align="left" style="width: 65%;">
                                                                                    <asp:Label ID="Lblsname" runat="server">N/A</asp:Label>
                                                                                </td>
                                                                            </tr>
                                                                            <tr>
                                                                                <td align="left" style="width: 30%;">
                                                                                    Address
                                                                                </td>
                                                                                <td align="center" style="width: 5%">
                                                                                    :
                                                                                </td>
                                                                                <td align="left" style="width: 65%;">
                                                                                    <asp:Label ID="Lblsaddress" runat="server">N/A</asp:Label>
                                                                                </td>
                                                                            </tr>
                                                                            <tr>
                                                                                <td align="left" style="width: 30%;">
                                                                                    Contact No.
                                                                                </td>
                                                                                <td align="center" style="width: 5%">
                                                                                    :
                                                                                </td>
                                                                                <td align="left" style="width: 65%;">
                                                                                    <asp:Label ID="Lblscontactno" runat="server">N/A</asp:Label>
                                                                                </td>
                                                                            </tr>
                                                                            <tr>
                                                                                <td align="left" style="width: 30%;">
                                                                                    Email
                                                                                </td>
                                                                                <td align="center" style="width: 5%">
                                                                                    :
                                                                                </td>
                                                                                <td align="left" style="width: 65%;">
                                                                                    <asp:Label ID="Lblemail" runat="server">N/A</asp:Label>
                                                                                </td>
                                                                            </tr>
                                                                            <tr>
                                                                                <td align="left" style="width: 30%">
                                                                                    GSTIN
                                                                                </td>
                                                                                <td align="center" style="width: 5%">
                                                                                    :
                                                                                </td>
                                                                                <td align="left" style="width: 65%">
                                                                                    <asp:Label ID="lblGST" runat="server">N/A</asp:Label>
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
                                                    <td colspan="3" align="center">
                                                        <table width="100%">
                                                            <thead>
                                                                <tr style="background: #DDDDD7; border: 1px solid #000000; height: 25px; font-weight: bold;">
                                                                    <td align="left" style="border: 1px solid #000000;">
                                                                        Dispatch Details
                                                                    </td>
                                                                    <td align="left" style="border: 1px solid #000000;">
                                                                        Shipping Details
                                                                    </td>
                                                                </tr>
                                                            </thead>
                                                            <tbody>
                                                                <tr>
                                                                    <td align="center" style="width: 30%;">
                                                                          <table width="100%" style="height: 70px;">
                                                                            <tr>
                                                                                <td align="left" style="width: 30%;">
                                                                                    Delivery Challan No.
                                                                                </td>
                                                                                <td align="center" style="width: 5%">
                                                                                    :
                                                                                </td>
                                                                                <td align="left" style="width: 65%;">
                                                                                    <asp:Label ID="lblchallanno" runat="server" Width="200px" Height="20px">N/A</asp:Label>
                                                                                </td>
                                                                            </tr>
                                                                            <tr>
                                                                                <td align="left" style="width: 30%;">
                                                                                    No. Of Packet/Box(es)
                                                                                </td>
                                                                                <td align="center" style="width: 5%">
                                                                                    :
                                                                                </td>
                                                                                <td align="left" style="width: 65%;">
                                                                                    <asp:Label ID="lblnoofbox" runat="server">N/A</asp:Label>
                                                                                </td>
                                                                            </tr>
                                                                            <tr>
                                                                                <td align="left" style="width: 30%;">
                                                                                   
                                                                                </td>
                                                                                <td align="center" style="width: 5%">
                                                                                   
                                                                                </td>
                                                                                <td align="left" style="width: 65%;">
                                                                                   
                                                                                </td>
                                                                            </tr>
                                                                             <tr>
                                                                                <td align="left" style="width: 30%;">
                                                                                   
                                                                                </td>
                                                                                <td align="center" style="width: 5%">
                                                                                   
                                                                                </td>
                                                                                <td align="left" style="width: 65%;">
                                                                                   
                                                                                </td>
                                                                            </tr>
                                                                           
                                                                        </table>
                                                                    </td>
                                                                    <td align="left" style="width: 30%;">
                                                                            <table width="100%" style="height: 70px;">
                                                                            <tr>
                                                                                <td align="left" style="width: 30%;">
                                                                                    Shipping Mode
                                                                                </td>
                                                                                <td align="center" style="width: 5%">
                                                                                    :
                                                                                </td>
                                                                                <td align="left" style="width: 65%;">
                                                                                    <asp:Label ID="lblshippingmode" runat="server" Width="200px" Height="20px">N/A</asp:Label>
                                                                                </td>
                                                                            </tr>
                                                                            <tr>
                                                                                <td align="left" style="width: 30%;">
                                                                                    Courier Name
                                                                                </td>
                                                                                <td align="center" style="width: 5%">
                                                                                    :
                                                                                </td>
                                                                                <td align="left" style="width: 65%;">
                                                                                    <asp:Label ID="lblcouriername" runat="server">N/A</asp:Label>
                                                                                </td>
                                                                            </tr>
                                                                            <tr>
                                                                                <td align="left" style="width: 30%;">
                                                                                   Tracking No.
                                                                                </td>
                                                                                <td align="center" style="width: 5%">
                                                                                    :
                                                                                </td>
                                                                                <td align="left" style="width: 65%;">
                                                                                    <asp:Label ID="lbltrackingno" runat="server">N/A</asp:Label>
                                                                                </td>
                                                                            </tr>
                                                                             <tr>
                                                                                <td align="left" style="width: 30%;">
                                                                                    Shipping Date
                                                                                </td>
                                                                                <td align="center" style="width: 5%">
                                                                                    :
                                                                                </td>
                                                                                <td align="left" style="width: 65%;">
                                                                                    <asp:Label ID="lblshippingdate" runat="server">N/A</asp:Label>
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
                                                        <br />
                                                        <table id="tblStateGrid" runat="server" width="100%">
                                                            <tr>
                                                                <td>
                                                                    <asp:GridView ID="GridView1" runat="server" AutoGenerateColumns="False" ForeColor="#333333"
                                                                        HorizontalAlign="Center" Width="100%" PagerStyle-HorizontalAlign="Center" PagerStyle-CssClass="repEven"
                                                                        AllowPaging="true" PageSize="500">
                                                                        <RowStyle CssClass="griditem" />
                                                                        <Columns>
                                                                            <asp:TemplateField HeaderText="S.No.">
                                                                                <ItemTemplate>
                                                                                    <%# Container.DataItemIndex+1 %>
                                                                                </ItemTemplate>
                                                                            </asp:TemplateField>
                                                                            <asp:TemplateField HeaderText="SKU No.">
                                                                                <ItemTemplate>
                                                                                    <%# Eval("pcode")%>
                                                                                </ItemTemplate>
                                                                                <ItemStyle HorizontalAlign="Left" />
                                                                            </asp:TemplateField>
                                                                            <asp:TemplateField HeaderText=" Product Name">
                                                                                <ItemTemplate>
                                                                                    <%# Eval("productname")%>
                                                                                </ItemTemplate>
                                                                                <ItemStyle HorizontalAlign="Left" />
                                                                            </asp:TemplateField>
                                                                           
                                                                            <asp:TemplateField HeaderText=" Unit Type">
                                                                                <ItemTemplate>
                                                                                    <%# Eval("u_code")%>
                                                                                </ItemTemplate>
                                                                                <ItemStyle HorizontalAlign="Center" />
                                                                            </asp:TemplateField>
                                                                             <asp:TemplateField HeaderText="TEWP">
                                                                                <ItemTemplate>
                                                                                    <%# Eval("VendorCost", "{0:f}")%>
                                                                                </ItemTemplate>
                                                                                <ItemStyle HorizontalAlign="Right" />
                                                                            </asp:TemplateField>

                                                                             <asp:TemplateField HeaderText="Tax">
                                                                                <ItemTemplate>
                                                                                    <%# Eval("Taxrate", "{0:f}")%>
                                                                                </ItemTemplate>
                                                                                <ItemStyle HorizontalAlign="Right" />
                                                                            </asp:TemplateField>
                                                                             <asp:TemplateField HeaderText="Tax Amount">
                                                                                <ItemTemplate>
                                                                                    <%# Eval("taxAmount", "{0:f}")%>
                                                                                </ItemTemplate>
                                                                                <ItemStyle HorizontalAlign="Right" />
                                                                            </asp:TemplateField>


                                                                            <asp:TemplateField HeaderText="Total Qty.">
                                                                                <ItemTemplate>
                                                                                    <%# Eval("reqquantity")%>
                                                                                </ItemTemplate>
                                                                                <ItemStyle HorizontalAlign="Center" />
                                                                            </asp:TemplateField>
                                                                            <asp:TemplateField HeaderText="Rec.Qty.">
                                                                                <ItemTemplate>
                                                                                    <%# Eval("dispatch_quantity")%>
                                                                                </ItemTemplate>
                                                                                <ItemStyle HorizontalAlign="Center" />
                                                                            </asp:TemplateField>
                                                                            <asp:TemplateField HeaderText=" Amount">
                                                                                <ItemTemplate>
                                                                                    <%# Eval("totalamount","{0:f}")%>
                                                                                </ItemTemplate>
                                                                                <ItemStyle HorizontalAlign="Right" />
                                                                            </asp:TemplateField>
                                                                        </Columns>
                                                                        <FooterStyle CssClass="repEven" />
                                                                        <HeaderStyle CssClass="repHeader" Wrap="False" />
                                                                        <RowStyle CssClass="repOdd" />
                                                                        <AlternatingRowStyle CssClass="repEven" />
                                                                    </asp:GridView>
                                                                </td>
                                                            </tr>
                                                            <tr>
                                                                <td style="height: 30px;">
                                                                    <table id="FIELDSET1" runat="server" style="width: 100%;">
                                                                        <tr>
                                                                            <td align="center" colspan="6">
                                                                                &nbsp;<asp:Label ID="lblMsg" runat="server" ForeColor="#C00000" EnableViewState="false"></asp:Label>
                                                                            </td>
                                                                        </tr>
                                                                        <tr>
                                                                            <td align="center" colspan="6">
                                                                                <asp:ValidationSummary ID="ValidationSummary1" runat="server" ShowMessageBox="True"
                                                                                    ShowSummary="False" ValidationGroup="g1" />
                                                                            </td>
                                                                        </tr>
                                                                        <tr>
                                                                            <td id="tdButton" colspan="6" align="center" style="height: 25px;">
                                                                                <asp:HiddenField ID="HiddenField1" runat="server" />
                                                                                <asp:HyperLink ID="pintLink" runat="server" ImageUrl="~/images/but_print.gif" Target="_blank"></asp:HyperLink>
                                                                            </td>
                                                                        </tr>
                                                                    </table>
                                                                </td>
                                                            </tr>
                                                        </table>
                                                        <br />
                                                        <br />
                                                    </td>
                                                </tr>
                                            </table>
                                        </td>
                                    </tr>
                                </table>
                            </ContentTemplate>
                        </asp:UpdatePanel>
                    </td>
                    <td>
                        &nbsp;
                    </td>
                </tr>
            </table>
        </div>
    </div>
</asp:Content>
