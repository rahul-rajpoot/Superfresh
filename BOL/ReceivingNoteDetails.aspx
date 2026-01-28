<%@ Page Title="" Language="C#" MasterPageFile="~/BOL/Locmaster.master" AutoEventWireup="true"
    CodeFile="ReceivingNoteDetails.aspx.cs" Inherits="HO_PurchaseOrder" %>

<%@ Register Assembly="AjaxControlToolkit" Namespace="AjaxControlToolkit" TagPrefix="cc1" %>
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
                                                                    <asp:Image ID="conpanylogo" runat="server" Width="100px" Height="60px" />
                                                                </td>
                                                            </tr>
                                                        </table>
                                                    </td>
                                                    <td align="left" style="width: 50%;">
                                                        <table width="100%">
                                                            <tr>
                                                                <td align="left" rowspan="4">
                                                                    &nbsp;</td>
                                                            </tr>
                                                        </table>
                                                    </td>
                                                    <td align="left" style="width: 30%;">
                                                        <table width="100%" style="height: 70px;">
                                                                            <tr>
                                                                                <td align="left" style="width: 30%">
                                                                                    PO Number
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
                                                                                    PO Date</td>
                                                                                <td align="center" style="width: 5%">
                                                                                    :</td>
                                                                                <td align="left" style="width: 65%">
                                                                                    <asp:Label ID="Label1" runat="server"></asp:Label>
                                                                                </td>
                                                                            </tr>
                                                                            
                                                                            <tr>
                                                                                <td align="left" style="width: 30%">Required Date </td>
                                                                                <td align="center" style="width: 5%">: </td>
                                                                                <td align="left" style="width: 65%">
                                                                                    <asp:Label ID="lblpodate" runat="server">N/A</asp:Label>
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
                                                                                    Fax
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
                                                                        <table width="100%" style="height: 70px;">
                                                                            <tr>
                                                                                <td align="left" style="width: 30%">
                                                                                    Receive Note No.
                                                                                </td>
                                                                                <td align="center" style="width: 5%">
                                                                                    :
                                                                                </td>
                                                                                <td align="left" style="width: 65%">
                                                                                    <asp:Label ID="lblReceiveNo" runat="server">N/A</asp:Label>
                                                                                </td>
                                                                            </tr>
                                                                            <tr>
                                                                                <td align="left" style="width: 30%">
                                                                                    Receiving Date
                                                                                </td>
                                                                                <td align="center" style="width: 5%">
                                                                                    :
                                                                                </td>
                                                                                <td align="left" style="width: 65%">
                                                                                    <asp:Label ID="lblredate" runat="server">N/A</asp:Label>
                                                                                </td>
                                                                            </tr>
                                                                            <tr>
                                                                                <td align="left" style="width: 30%">
                                                                                    PO Invoice No.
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
                                                                                    Print Date
                                                                                </td>
                                                                                <td align="center" style="width: 5%">
                                                                                    :
                                                                                </td>
                                                                                <td align="left" style="width: 65%">
                                                                                    <asp:Label ID="lblcurrentdate" runat="server">N/A</asp:Label>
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
                                                                                    Fax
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
                                                                                </td>
                                                                                <td align="center" style="width: 5%">
                                                                                </td>
                                                                                <td align="left" style="width: 65%">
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
                                                                    <asp:Repeater ID="StateGrid" runat="server" OnItemCommand="StateGrid_ItemCommand"
                                                                        OnItemDataBound="StateGrid_ItemDataBound">
                                                                        <HeaderTemplate>
                                                                            <table id="tblDataTables" cellpadding="0" cellspacing="0" class="display format"
                                                                                style="width: 100%;">
                                                                                <thead>
                                                                                    <tr>
                                                                                        <th style="width: 30px">
                                                                                            S.No.
                                                                                        </th>
                                                                                       
                                                                                        <th style="width: 150px">
                                                                                            Product Name
                                                                                        </th>
                                                                                        <th style="width: 50px">
                                                                                           TEVP
                                                                                        </th>
                                                                                        <th style="width: 50px">
                                                                                           Tax (%)
                                                                                        </th>
                                                                                         <th style="width: 50px">
                                                                                           Tax Amount
                                                                                        </th>
                                                                                        <th style="width: 50px">
                                                                                            No.Of Qty.
                                                                                        </th>
                                                                                        <th style="width: 50px">
                                                                                            Unit Type
                                                                                        </th>
                                                                                          
                                                                                        <th style="width: 50px">
                                                                                            Amount
                                                                                        </th>
                                                                                     
                                                                                    </tr>
                                                                                </thead>
                                                                        </HeaderTemplate>
                                                                        <ItemTemplate>
                                                                            <tr class="<%= DataUtility.RepeaterCurrentRowCssClass %> ">
                                                                                <td style="width: 30px">
                                                                                    <%# Container.ItemIndex + 1%>                                                                         
                                                                                </td>
                                                                           
                                                                                <td align="left" style="width: 150px">
                                                                                    <asp:Label ID="lblproductname" runat="server" Text='<%# Eval("Pname")%>'></asp:Label> (<asp:Label ID="lblpcode" runat="server" Text='<%#Eval("Pcode") %>'></asp:Label>)
                                                                                </td>
                                                                                <td align="center" style="width: 50px">
                                                                                    <asp:Label ID="lblVCost" runat="server" Text='<%# Eval("VendorCost","{0:f}") %>'></asp:Label>
                                                                                </td>
                                                                              <td align="center" style="width: 50px">
                                                                               <asp:Label ID="Label2" runat="server" Text='<%# Eval("Taxhead") %>'></asp:Label>
                                                                                    <asp:Label ID="lblrate" runat="server" Text='<%# Eval("TaxRATE","{0:f}") %>'></asp:Label>
                                                                                </td>
                                                                                <td align="right" style="width: 50px">
                                                                                    <asp:Label ID="lbltaxAmountR" runat="server" Text='<%# Eval("TaxAmount","{0:f}") %>' ></asp:Label>                                                                                    
                                                                                </td>
                                                                                <td align="right" style="width: 50px">
                                                                                    <asp:Label ID="lblQTY" runat="server" Text='<%# Eval("QTY") %>' ></asp:Label>                                                                                    
                                                                                </td>
                                                                                <td align="center" style="width: 50px">
                                                                                    <asp:Label ID="lblunit" runat="server" Text='<%# Eval("u_code") %>'></asp:Label>
                                                                                </td>
                                                                                 
                                                                                <td align="right" style="width: 50px">
                                                                                    <asp:Label ID="lbltotaovencost" runat="server" Text='<%# Eval("totalVC","{0:f}") %>'></asp:Label>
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
                                                                <td style="height: 30px;">
                                                                    <table id="FIELDSET1" runat="server" style="width: 100%;">
                                                                        <tr>
                                                                            <td align="center" width="100%">
                                                                            <table width="100%">
                                                                                    <tr>
                                                                                        <td align="left" style="width: 35%;">
                                                                                            <table id="Table2" cellpadding="0" cellspacing="0" runat="server" style="width: 100%;
                                                                                                font-family: Verdana; font-size: x-small;">
                                                                                                <tr>
                                                                                                    <td align="right" style="width: 35%; height: 53px">
                                                                                                        <span style="color: Red;">*</span>Term &amp; Condition
                                                                                                    </td>
                                                                                                    <td style="width: 2%; height: 53px;" axis="left" align="left">
                                                                                                        :
                                                                                                    </td>
                                                                                                    <td align="left" style="height: 53px">
                                                                                                        <asp:Label ID="txtTerms" runat="server" TextMode="MultiLine"></asp:Label>
                                                                                                    </td>
                                                                                                </tr>
                                                                                                
                                                                                                <tr>
                                                                                                    <td align="right" style="height: 52px">
                                                                                                        <span style="color: Red;">*</span>Remark
                                                                                                    </td>
                                                                                                    <td align="left" style="height: 52px">
                                                                                                        :
                                                                                                    </td>
                                                                                                    <td align="left" style="height: 52px">
                                                                                                        <asp:Label ID="txtremark" runat="server" TextMode="MultiLine"></asp:Label>
                                                                                                    </td>
                                                                                                </tr>
                                                                                                <tr>
                                                                                                    <td align="right">
                                                                                                    </td>
                                                                                                    <td align="left">
                                                                                                    </td>
                                                                                                    <td align="left">
                                                                                                    </td>
                                                                                                </tr>
                                                                                            </table>
                                                                                        </td>
                                                                                        <td align="right" style="width: 50%;">
                                                                                            <table id="TB1" cellpadding="0" cellspacing="0" runat="server" style="width: 100%;
                                                                                                font-family: Verdana; font-size: x-small;">
                                                                                                <tr style="border-top: 1px solid #4DA7C4;">
                                                                                                    <td align="right" style="width: 70%; height: 25px">
                                                                                                        <strong>Total TEVP (Rs)</strong>
                                                                                                    </td>
                                                                                                    <td align="left" axis="left" style="width: 2%;">
                                                                                                        :
                                                                                                    </td>
                                                                                                    <td align="right" colspan="2" >
                                                                                                        <asp:Label ID="lblSubT" runat="server" Text="0.00"></asp:Label>
                                                                                                    </td>
                                                                                                </tr>
                                                                                               
                                                                                                <tr>
                                                                                                    <td align="right" style="width: 61%; height: 25px;">
                                                                                                        <strong>(+) Total Tax Amount (Rs.)</strong>
                                                                                                    </td>
                                                                                                    <td align="left" axis="left" style="width: 2%;">
                                                                                                        :
                                                                                                    </td>
                                                                                                     
                                                                                                    <td align="right">
                                                                                                        <asp:Label ID="lblTax" runat="server" Text="0.00"></asp:Label>
                                                                                                    </td>
                                                                                                </tr>
                                                                                                <tr>
                                                                                                    <td align="right" style="width: 61%; height: 25px">
                                                                                                        <strong style="color: Blue;">Total Net&nbsp;(Rs.) </strong>
                                                                                                    </td>
                                                                                                    <td style="width: 2%;" axis="left" align="left">
                                                                                                        :
                                                                                                    </td>
                                                                                                    <td align="right" colspan="2" style="width: 18%;">
                                                                                                        <asp:Label ID="lbltotalnet" runat="server" Width="71px">0.00</asp:Label>
                                                                                                    </td>
                                                                                                </tr>
                                                                                                <tr>
                                                                                                    <td align="right" style="width: 61%; height: 25px">
                                                                                                        <strong>Handling Charge&nbsp;(Rs.) </strong>
                                                                                                    </td>
                                                                                                    <td style="width: 2%;" axis="left" align="left">
                                                                                                        :
                                                                                                    </td>
                                                                                                   
                                                                                                    <td align="right" colspan="1"  >
                                                                                                        <asp:Label ID="lblhandling" runat="server" Width="71px" Enabled="False">0.00</asp:Label>
                                                                                                    </td>
                                                                                                </tr>
                                                                                                
                                                                                               
                                                                                                <tr>
                                                                                                    <td align="right" style="width: 61%; height: 25px">
                                                                                                        <strong>Grand Total (Rs.)</strong>
                                                                                                    </td>
                                                                                                    <td style="width: 2%;" axis="left" align="left">
                                                                                                        :
                                                                                                    </td>
                                                                                                    <td align="right" colspan="2" style=  "color: Black">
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
                                                                            <td align="center">
                                                                                &nbsp;<asp:Label ID="lblMsg" runat="server" EnableViewState="false" ForeColor="#C00000"></asp:Label>
                                                                            </td>
                                                                        </tr>
                                                                        <tr>
                                                                            <td align="center">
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
