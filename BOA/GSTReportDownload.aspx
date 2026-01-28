<%@ Page Language="C#" AutoEventWireup="true" CodeFile="GSTReportDownload.aspx.cs" Inherits="BOA_GSTReportDownload" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title></title>
</head>
<body>
    <form id="form1" runat="server">
        <asp:Label ID="lbMsg" runat="server" Text="Loading..."></asp:Label>
           <div style="display:none">
            <asp:GridView ID="GridView1" runat="server" Width="100%" AutoGenerateColumns="false">                            
                <Columns>
                    <asp:TemplateField HeaderText="S.No.">
                        <ItemTemplate>
                            <asp:Label ID="Label1" runat="server" Text="<%# Container.DataItemIndex+1 %>"></asp:Label>
                        </ItemTemplate>
                    </asp:TemplateField>
                    <asp:BoundField DataField="InvDate" HeaderStyle-Wrap="false" HeaderText="Inv Date"></asp:BoundField>
                    <asp:BoundField DataField="brName" HeaderStyle-Wrap="false" HeaderText="SP Name" ></asp:BoundField>
                    <asp:BoundField DataField="Loginid" HeaderStyle-Wrap="false" HeaderText="Cust No"></asp:BoundField>
                    <asp:BoundField DataField="Name" HeaderStyle-Wrap="false" HeaderText="Name"></asp:BoundField>
                    <asp:BoundField DataField="GSTNo" HeaderStyle-Wrap="false" HeaderText="GST No"></asp:BoundField>
                    <asp:BoundField DataField="LoginID" HeaderStyle-Wrap="false" HeaderText="Dist ID"></asp:BoundField>                                
                    <asp:BoundField DataField="Name" HeaderText="Dist Name" HeaderStyle-Wrap="false"></asp:BoundField>
                    <asp:BoundField DataField="GSTSales" HeaderText="GST Sales" HeaderStyle-Wrap="false"></asp:BoundField>
                    <asp:BoundField DataField="InvNo" HeaderText="Inv No" HeaderStyle-Wrap="false"></asp:BoundField>

                    <asp:BoundField DataField="OrderNo" HeaderText="Order No" HeaderStyle-Wrap="false"></asp:BoundField>
                    <asp:BoundField DataField="totalAmount" DataFormatString="{0:f}" HeaderText="Gross Total" HeaderStyle-Wrap="false"></asp:BoundField>

                    <asp:BoundField DataField="discount" DataFormatString="{0:f}" HeaderText="Discount" HeaderStyle-Wrap="false"></asp:BoundField>
                    <asp:BoundField DataField="taxableAmt" DataFormatString="{0:f}" HeaderText="Taxable Amount" HeaderStyle-Wrap="false"></asp:BoundField>
                    <asp:BoundField DataField="SalesGST12" DataFormatString="{0:f}" HeaderText="Sales GST (12%)" HeaderStyle-Wrap="false"></asp:BoundField>
                    <asp:BoundField DataField="CGST12" DataFormatString="{0:f}" HeaderText="Output CGST(6%)" HeaderStyle-Wrap="false"></asp:BoundField>
                    <asp:BoundField DataField="SGST12" DataFormatString="{0:f}" HeaderText="Output SGST(6%)" HeaderStyle-Wrap="false"></asp:BoundField>
                    <asp:BoundField DataField="SetDiscount12" DataFormatString="{0:f}" HeaderText="Set Discount GST(12%)" HeaderStyle-Wrap="false"></asp:BoundField>
                    <asp:BoundField DataField="SalesGST18" DataFormatString="{0:f}" HeaderText="Sales GST (18%)" HeaderStyle-Wrap="false"></asp:BoundField>
                    <asp:BoundField DataField="CGST18" DataFormatString="{0:f}" HeaderText="Output CGST(9%)" HeaderStyle-Wrap="false"></asp:BoundField>
                    <asp:BoundField DataField="SGST18" DataFormatString="{0:f}" HeaderText="Output SGST(9%)" HeaderStyle-Wrap="false"></asp:BoundField>
                    <asp:BoundField DataField="SetDiscount18" DataFormatString="{0:f}" HeaderText="Set Discount GST(18%)" HeaderStyle-Wrap="false"></asp:BoundField>
                    <asp:BoundField DataField="SalesIGST12" DataFormatString="{0:f}" HeaderText="Sales IGST (12%)" HeaderStyle-Wrap="false"></asp:BoundField>
                    <asp:BoundField DataField="IGST12" DataFormatString="{0:f}" HeaderText="Output IGST(12%)" HeaderStyle-Wrap="false"></asp:BoundField>
                    <asp:BoundField DataField="SetDiscountI12" DataFormatString="{0:f}" HeaderText="Set Discount IGST(12%)" HeaderStyle-Wrap="false"></asp:BoundField>
                    <asp:BoundField DataField="SalesIGST18" DataFormatString="{0:f}" HeaderText="Sales IGST (18%)" HeaderStyle-Wrap="false"></asp:BoundField>
                    <asp:BoundField DataField="IGST18" DataFormatString="{0:f}" HeaderText="Output IGST(18%)" HeaderStyle-Wrap="false"></asp:BoundField>
                    <asp:BoundField DataField="SetDiscountI18" DataFormatString="{0:f}" HeaderText="Set Discount IGST(18%)" HeaderStyle-Wrap="false"></asp:BoundField>
                    <asp:BoundField DataField="RoundingOff" DataFormatString="{0:f}" HeaderText="Rounding Off" HeaderStyle-Wrap="false"></asp:BoundField>
                    <asp:BoundField DataField="totalValue" DataFormatString="{0:f}" HeaderText="Total Value" HeaderStyle-Wrap="false"></asp:BoundField>
                    </Columns>
            </asp:GridView>
               </div>>
    </form>
</body>
</html>
