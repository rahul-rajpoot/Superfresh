<%@ Page Title="" Language="C#" MasterPageFile="~/BOL/Locmaster.master" AutoEventWireup="true"
    CodeFile="MSSWITDSPDetails.aspx.cs" Inherits="DSP_DSPWITMSPDetails" %>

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
                "aoColumns": [{ "bSortable": false },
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
    <div class="content_pane_top">
        <div class="content_pane_top_right">
            <div class="content_pane_mid">
                <div class="content_pane_top_head">
                </div>
                <div class="content_pane_top_status">
                   Details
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
            <asp:UpdatePanel ID="UpdatePanel1" runat="server">
                <ContentTemplate>
                    <table width="100%">
                        <tr>
                            <td>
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
                                    <table width="100%">
                                        <tr>
                                            <td align="center" style="width:50%;">
                                                <table width="100%">
                                                    <tr>
                                                        <td align="center" class="style2" colspan="3">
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
                                                        <td align="left" style="width: 70%">
                                                            <asp:DropDownList ID="ddTware" runat="server" AutoPostBack="true" Font-Size="10px"
                                                                OnSelectedIndexChanged="ddTware_SelectedIndexChanged" Width="200px">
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
                                                        <td align="left" style="width: 70%">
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
                                                        <td align="left" style="width: 70%">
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
                                                        <td align="left" style="width: 70%">
                                                            <asp:Label ID="lblFAddress" runat="server">CP</asp:Label>
                                                        </td>
                                                    </tr>
                                                    <tr>
                                                        <td align="right" class="style2">
                                                        </td>
                                                        <td align="right" style="width: 2%">
                                                            &nbsp;
                                                        </td>
                                                        <td align="left" style="width: 70%">
                                                        </td>
                                                    </tr>
                                                </table>
                                            </td>
                                            <td align="center" style="height: 30px; padding-right: 10px; width:50%;">
                                                <table width="100%">
                                                    <tr>
                                                        <td align="center" class="style2" colspan="3">
                                                            <span style="color: Red;">*</span>Consignee Details<asp:Label ID="lblstatetsnmessage"
                                                                runat="server" ForeColor="Red"></asp:Label>
                                                        </td>
                                                    </tr>
                                                    <tr>
                                                        <td align="right" style="width: 30%">
                                                             <asp:Label ID="lblToName" runat="server">To</asp:Label> <span class="style1">*</span>
                                                        </td>
                                                        <td align="right" style="width: 2%">
                                                            :
                                                        </td>
                                                        <td align="left" style="width: 70%">
                                                            <asp:DropDownList ID="ddlMSP" runat="server" AutoPostBack="true" Font-Size="10px"
                                                                OnSelectedIndexChanged="ddlMSP_SelectedIndexChanged" Width="200px">
                                                            </asp:DropDownList>
                                                            
                                                        </td>
                                                    </tr>
                                                    <tr>
                                                        <td align="right" style="width: 30%">
                                                            Contact Person
                                                        </td>
                                                        <td align="right" style="width: 2%">
                                                            :
                                                        </td>
                                                        <td align="left" style="width: 70%">
                                                            <asp:Label ID="lblcontactCP" runat="server">CP</asp:Label>
                                                        </td>
                                                    </tr>
                                                    <tr>
                                                        <td align="right" style="width: 30%">
                                                            Mobile No.
                                                        </td>
                                                        <td align="right" style="width: 2%">
                                                            :
                                                        </td>
                                                        <td align="left" style="width: 70%">
                                                            <asp:Label ID="lblmobileT" runat="server">Mobile</asp:Label>
                                                        </td>
                                                    </tr>
                                                    <tr>
                                                        <td align="right" style="width: 30%">
                                                            Address
                                                        </td>
                                                        <td align="right" style="width: 2%">
                                                            :
                                                        </td>
                                                        <td align="left" style="width: 70%">
                                                            <asp:Label ID="lblCAddress" runat="server">CP</asp:Label>
                                                        </td>
                                                    </tr>
                                                    <tr>
                                                        <td align="right" style="width: 30%">
                                                            Form
                                                        </td>
                                                        <td align="right" style="width: 2%">
                                                            :
                                                        </td>
                                                        <td align="left" style="width: 70%">
                                                            <asp:CheckBox ID="cform" runat="server" AutoPostBack="true" Text="C Form" OnCheckedChanged="cform_CheckedChanged" /><asp:CheckBox ID="FForm" 
                                                                                        runat="server" AutoPostBack="true"   Text="F Form" 
                                                                                           OnCheckedChanged="FForm_CheckedChanged"></asp:CheckBox>
                                                        </td>
                                                    </tr>
                                                </table>
                                            </td>
                                        </tr>
                                    </table>
                                </td>
                            </tr>
                            
                            <tr>
                                <td align="center" style="height: 20px;">
                                    <asp:UpdateProgress ID="UpdateProgress1" runat="server" AssociatedUpdatePanelID="UpdatePanel1">
                                        <ProgressTemplate>
                                        <img src="../image/progress new.gif" />
                                           <%-- <img src="../BOA/Images/Progressbar_Content.gif" />--%>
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
                                                <asp:Repeater ID="StateGrid" runat="server" OnItemCommand="StateGrid_ItemCommand" OnItemDataBound="StateGrid_ItemDataBound">
                                                    <HeaderTemplate>
                                                        <table id="ss" cellpadding="0" cellspacing="0" class="display format"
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
                                                          
                                                            <td align="right" style="width: 50px">
                                                                <asp:Label ID="lblPrice" runat="server" Text='<%# Eval("FP","{0:f}") %>'></asp:Label>
                                                            </td>
                                                            <td align="right" style="width: 100px">
                                                                <asp:Label ID="showTaxType" runat="server" Text='<%# Eval("TaxrateShow") %>'></asp:Label>
                                                                <asp:Label ID="lbltaxrate" runat="server" Text='<%# Eval("TaxRate") %>' Visible="false"></asp:Label>
                                                                <asp:Label ID="lbltaxhead" runat="server" Text='<%# Eval("TaxHead") %>' Visible="false"></asp:Label>
                                                            </td>
                                                            <td align="right" style="width: 100px">
                                                                <asp:Label ID="lbltaxAmount" runat="server" Text='<%# Eval("TaxAmount","{0:f}") %>'
                                                                    Visible="true"></asp:Label>
                                                            </td>
                                                            <td align="right" style="width: 50px">
                                                                <asp:TextBox ID="txtquantity" runat="server" Text='<%# Eval("QTy") %>' Width="50px"></asp:TextBox>
                                                                <cc1:FilteredTextBoxExtender ID="FilteredTextBoxExtender2" runat="server" FilterType="Numbers"
                                                                    TargetControlID="txtquantity">
                                                                </cc1:FilteredTextBoxExtender>
                                                            </td>
                                                            <td align="right" style="width: 100px">
                                                                <asp:Label ID="lbltotalAmount" runat="server" Text='<%# Eval("totalmrp","{0:f}") %>'
                                                                    Visible="true"></asp:Label>
                                                            </td>
                                                            
                                                        </tr>
                                                        <tr id="trcombo" runat="server">
                                                                    <td colspan="11" style="font-size:10px;">
                                                                        <asp:GridView ID="GridView2" runat="server" AutoGenerateColumns="false" ForeColor="#3366CC" OnRowDataBound="GridView2_RowDataBound" ShowFooter="false" ShowHeader="false" Width="100%">
                                                                            <Columns>
                                                                                <asp:TemplateField HeaderText="S.No" HeaderStyle-HorizontalAlign="Center">
                                                                                    <HeaderStyle />
                                                                                    <ItemStyle HorizontalAlign="Left" Width="10px" />
                                                                                    <ItemTemplate>
                                                                                        <asp:Label ID="Label5" runat="server" Text="<%#Container.DataItemIndex+1 %>"></asp:Label>
                                                                                    </ItemTemplate>
                                                                                </asp:TemplateField>

                                                                                 <asp:TemplateField HeaderText="Product Name" HeaderStyle-HorizontalAlign="Left">
                                                                                    <ItemStyle HorizontalAlign="Left" Width="130px" />
                                                                                    <ItemTemplate>
                                                                                        <asp:Label ID="Label6" runat="server" Text='<%# Eval("Pname")%>'></asp:Label>
                                                                                        (<asp:Label ID="Label7" runat="server" Text='<%# Eval("Pcode")%>'></asp:Label>)
                                                                                        
                                                                                    </ItemTemplate>
                                                                                </asp:TemplateField>
                                                                                <asp:TemplateField HeaderText="MRP" HeaderStyle-HorizontalAlign="Left">
                                                                                    <ItemStyle HorizontalAlign="Left" Width="10px" />
                                                                                    <ItemTemplate>
                                                                                        <asp:Label ID="Label8" runat="server" Text='<%# Eval("CMRP","{0:f}") %>'></asp:Label>
                                                                                    </ItemTemplate>
                                                                                </asp:TemplateField>
                                                                                  <asp:TemplateField HeaderText="DP" HeaderStyle-HorizontalAlign="Left">
                                                                                    <ItemStyle HorizontalAlign="Left" Width="10px" />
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
                                                                                 <asp:TemplateField HeaderText="TEVP" HeaderStyle-HorizontalAlign="Left">
                                                                                    <ItemStyle HorizontalAlign="Left" Width="50px" />
                                                                                    <ItemTemplate>
                                                                                          <asp:Label ID="lblTEWP" runat="server" Text='<%#Eval("TEWPSP","{0:f}") %>' >0.00</asp:Label>
                                                                                    </ItemTemplate>
                                                                                </asp:TemplateField>

                                                                                <asp:TemplateField HeaderText="Tax(%)" HeaderStyle-HorizontalAlign="Left">
                                                                                    <ItemStyle HorizontalAlign="Left" Width="50px" />
                                                                                    <ItemTemplate>
                                                                                          <asp:Label ID="lbltaxheadG" runat="server" Text='<%#Eval("TaxHead")%>' Visible="true"></asp:Label>
                                                                                          <asp:Label ID="lbltaxrateG" runat="server" Text='<%#Eval("TaxRate","{0:f}") %>' Visible="true"></asp:Label>                                                                                          
                                                                                        <%--<asp:Label ID="showTaxType" runat="server" Text='<%#Eval("Showtax") %>'></asp:Label>--%>
                                                                                    </ItemTemplate>
                                                                                </asp:TemplateField>
                                                                                    <asp:TemplateField HeaderText="Tax Amount" HeaderStyle-HorizontalAlign="Left">
                                                                                    <ItemStyle HorizontalAlign="Left" Width="50px" />
                                                                                    <ItemTemplate>                                                                                     
                                                                                          <asp:Label ID="lblGtaxAmount" runat="server" Text='<%#Eval("TaxAmount","{0:f}") %>' Visible="true"></asp:Label>                                                                                        
                                                                                    </ItemTemplate>
                                                                                </asp:TemplateField>
                                                                                <asp:TemplateField HeaderText="Qty" HeaderStyle-HorizontalAlign="Left">
                                                                                    <ItemStyle HorizontalAlign="Left" Width="60px" />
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
                                            <td style="border-bottom: #389Bc5 1px solid; width: 1000px;">
                                                &nbsp; &nbsp;
                                            </td>
                                        </tr>
                                        <tr>
                                            <td align="right" style="width: 100%;">
                                                <table id="TB1" runat="server" cellpadding="0" cellspacing="0" style="width: 100%;
                                                    font-family: Verdana; font-size: x-small; border-bottom: 1px solid">
                                                     <tr>
                                                                                    <td colspan="4" align="right">
                                                                                        TEWP : Tax Exclusive Whosale Price
                                                                                    </td>
                                                                                </tr>
                                                    <tr>
                                                        <td align="right" style="width: 80%; border-top: 1px solid #4DA7C4; height: 25px">
                                                            <strong>Total TEWP (Rs.)</strong>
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
                                                        <td align="left" axis="left" style="width: 2%;">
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
                                                        <td align="left" axis="left" style="width: 2%;">
                                                            :
                                                        </td>
                                                        <td align="left">
                                                            <asp:TextBox ID="txthandling" runat="server" AutoPostBack="true" OnTextChanged="txthandling_TextChanged"
                                                                Width="70px">0</asp:TextBox>
                                                            <cc1:FilteredTextBoxExtender ID="FilteredTextBoxExtender2" runat="server" TargetControlID="txthandling"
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
                                                        <td align="left" axis="left" style="width: 2%;">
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
                                            <td>
                                            </td>
                                        </tr>
                                        <tr>
                                            <td align="center">
                                                <table width="100%">
                                                    <tr>
                                                        <td align="right" colspan="6" style="height: 5px">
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
                                                            <asp:TextBox ID="txtremark" runat="server" Height="80px" TabIndex="15" TextMode="MultiLine"
                                                                Width="200px"></asp:TextBox>
                                                        </td>
                                                        <td align="right" style="width: 150px; height: 32px">
                                                            <span style="color: Red;">*</span>Term &amp; Condition
                                                        </td>
                                                        <td style="width: 3px; height: 32px">
                                                            :
                                                        </td>
                                                        <td align="left" style="width: 100px; height: 32px">
                                                            <asp:TextBox ID="txtTerms" runat="server" Height="80px" TabIndex="16" TextMode="MultiLine"
                                                                Width="200px"></asp:TextBox>
                                                        </td>
                                                    </tr>
                                                    <tr>
                                                        <td align="right" style="width: 100px; height: 32px">
                                                            <span style="color: Red;">*</span>Order Status
                                                        </td>
                                                        <td style="width: 3px; height: 32px">
                                                            :
                                                        </td>
                                                        <td align="left" style="width: 100px; height: 32px">
                                                            <asp:DropDownList ID="ddlOrderStatus" runat="server">
                                                            </asp:DropDownList>
                                                        </td>
                                                        <td align="right" style="width: 150px; height: 32px">
                                                        </td>
                                                        <td style="width: 3px; height: 32px">
                                                        </td>
                                                        <td align="left" style="width: 100px; height: 32px">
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
                                                <table cellpadding="0" cellspacing="0" class="infoTable" style="width: 100%; box-shadow: inset 0px 0px 8px #90B6D8;
                                                    border-radius: 10px;">
                                                    <tr>
                                                        <td align="left" style="padding: 20px;">
                                                            <table width="100%">
                                                                <thead>
                                                                    <tr>
                                                                        <td align="center">
                                                                            <b>Related Documents</b>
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
                                                                            <asp:GridView ID="GridView1" runat="server" AllowPaging="true" AutoGenerateColumns="false"
                                                                                EmptyDataText="Pending Dispatch !!" GridLines="Both" HeaderStyle-CssClass="header"
                                                                                HorizontalAlign="Left" OnRowDataBound="GridView1_RowDataBound" PagerStyle-CssClass="repEven"
                                                                                PagerStyle-HorizontalAlign="Center" PageSize="10" Width="50%">
                                                                                <Columns>
                                                                                    <asp:TemplateField HeaderText="Sl.No.">
                                                                                        <ItemTemplate>
                                                                                            <%# Container.DataItemIndex+1 %>
                                                                                        </ItemTemplate>
                                                                                    </asp:TemplateField>
                                                                                    <asp:TemplateField HeaderText="D.No.">
                                                                                        <ItemTemplate>
                                                                                            <a id="angrHyperdispatch" runat="server">
                                                                                                <%# Eval("NoteCode")%>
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
                                                                                            <a id="grdAnchorInvoice" runat="server" target="_black">
                                                                                                <asp:Label ID="lblinvoice" runat="server"></asp:Label>
                                                                                            </a>
                                                                                        </ItemTemplate>
                                                                                        <ItemStyle HorizontalAlign="Center" />
                                                                                    </asp:TemplateField>
                                                                                    <asp:TemplateField HeaderText="Receiving Note">
                                                                                        <ItemTemplate>
                                                                                            <a id="angrHyperrev" runat="server">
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
                                        <tr id="bttr" runat="server">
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
