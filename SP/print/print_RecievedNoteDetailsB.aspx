<%@ Page Language="C#" AutoEventWireup="true" CodeFile="print_RecievedNoteDetailsB.aspx.cs"
    Inherits="HO_print_print_RecievedNoteDetailsB" %>

<%@ Register src="../../UserControls/JqueryReferences.ascx" tagname="JqueryReferences" tagprefix="uc1" %>
<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title></title>
        <uc1:JqueryReferences ID="JqueryReferences1" runat="server" />
</head>
<body>
    <form id="form1" runat="server">
    <div>
        <table border="0" cellpadding="0" cellspacing="0" width="100%">
            <tr>
                <td align="center">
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
                                                            CONSIGNEE
                                                        </td>
                                                        <td align="left" style="border: 1px solid #000000;">
                                                            RECEIVING NOTE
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
                                                                                <td align="left" style="width: 100%">
                                                                                    <asp:Label ID="lblcaddress" runat="server">N/A</asp:Label>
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
                                                        <asp:GridView ID="GridView1" runat="server" AutoGenerateColumns="False" ForeColor="#333333"
                                                            HorizontalAlign="Center" Width="100%" PagerStyle-HorizontalAlign="Center" PagerStyle-CssClass="repEven"
                                                            AllowPaging="true" PageSize="50">
                                                            <RowStyle CssClass="griditem" />
                                                            <Columns>
                                                                <asp:TemplateField HeaderText="S.No.">
                                                                    <ItemTemplate>
                                                                        <%# Container.DataItemIndex+1 %>
                                                                    </ItemTemplate>
                                                                </asp:TemplateField>
                                                                <asp:TemplateField HeaderText=" Product Code">
                                                                    <ItemTemplate>
                                                                        <%# Eval("pcode")%>
                                                                    </ItemTemplate>
                                                                    <ItemStyle HorizontalAlign="Center" />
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
                                                                <asp:TemplateField HeaderText="Total Quantity">
                                                                    <ItemTemplate>
                                                                        <%# Eval("reqquantity")%>
                                                                        <%--  <asp:TextBox ID="txtpriceadjust" onpaste="return false"  runat="server" Text='<%# Eval("reqquantity")%>'></asp:TextBox>
                                                                                    <cc1:FilteredTextBoxExtender ID="FilteredTextBoxExtender3" runat="server" TargetControlID="txtpriceadjust"
                                                                                        ValidChars="0123456789">
                                                                                    </cc1:FilteredTextBoxExtender>--%>
                                                                    </ItemTemplate>
                                                                    <ItemStyle HorizontalAlign="Center" />
                                                                </asp:TemplateField>

                                                                 <asp:TemplateField HeaderText=" TEWP">
                                                                    <ItemTemplate>
                                                                       <%# Eval("unitprice","{0:f}")%>
                                                                    </ItemTemplate>
                                                                    <ItemStyle HorizontalAlign="Center" />
                                                                </asp:TemplateField>

                                                                 <asp:TemplateField HeaderText=" Tax (%)">
                                                                    <ItemTemplate>
                                                                       <%# Eval("Taxhead")%>
                                                                       <%# Eval("taxrate","{0:f}")%>
                                                                    </ItemTemplate>
                                                                    <ItemStyle HorizontalAlign="Center" />
                                                                </asp:TemplateField>

                                                                 <asp:TemplateField HeaderText=" Tax Amount">
                                                                    <ItemTemplate>
                                                                        <%# Eval("taxAmount","{0:f}")%>
                                                                    </ItemTemplate>
                                                                    <ItemStyle HorizontalAlign="Center" />
                                                                </asp:TemplateField>


                                                                <asp:TemplateField HeaderText="Received Quantity">
                                                                    <ItemTemplate>
                                                                        <%# Eval("dispatch_quantity")%>
                                                                    </ItemTemplate>
                                                                    <ItemStyle HorizontalAlign="Center" />
                                                                </asp:TemplateField>
                                                                 <asp:TemplateField HeaderText="Amount">
                                                                    <ItemTemplate>
                                                                        <%# Eval("totalMRP","{0:f}")%>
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
                                                                                  <input id="p" onclick="javascript: window.print();" class="button" type="button"
                                                                                    value="Print" />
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
                </td>
                <td>
                    &nbsp;
                </td>
            </tr>
        </table>
    </div>
    </form>
</body>
</html>
