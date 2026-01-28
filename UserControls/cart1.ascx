<%@ Control Language="C#" AutoEventWireup="true" CodeFile="cart.ascx.cs" Inherits="UserControls_cart" %>
<div class="btn-group">

 
  
    <div class="dropdown-menu cart-content pull-right">
        <table width="100%" style="font-family: Verdana; font-size: 10px; background-color: Silver;  height:100%">
           
            <tr>
                
                <td colspan="2" style="width:99%"  >
                    Recently Added Item(s)
                </td>
                 <td  align="right" style="width:10px" >
                    <img src="http://ecom.alpssoftech.us/images/amazing_icon.png" style="cursor:pointer">
                </td>
            </tr>
            <tr>
                
                <td  colspan="3"  style ="background-color: White;">
                    <asp:Repeater ID="repCart" runat="server" 
                        onitemdatabound="repCart_ItemDataBound">
                        <ItemTemplate>
                            <table width="100%" cellpadding="3px" style="font-family: Verdana; font-size: x-small;">
                                <tr>
                                    <td style="border-right: 1px solid gray; height:60px" width="55px">
                                        <asp:Image ID="image1" runat="server" Width="50px" ImageUrl='<%# Eval("pid","http://ecom.alpssoftech.us/HO/Handler.ashx?id={0}") %>' />
                                        <asp:HiddenField ID="pidhf" runat="server" Value='<%#Eval("pid") %>' />
                                          <asp:HiddenField ID="HiddenField2" runat="server" Value='<%#Eval("TotalPrice") %>' />
                                            <asp:HiddenField ID="HiddenField1" runat="server" Value='<%#Eval("sCharge") %>' />
                                    </td>
                                    <td>
                                        <%#Eval("pname") %><br />
                                        <%#Eval("Qty") %>
                                        X
                                        <asp:Label runat="server" ID="lblcurrencyamt"  ></asp:Label>
                                        <asp:Label runat="server" ID="LBLAMOUNT" Text='<%#Eval("DP","{0:f}") %>' ></asp:Label> 
                                    </td>
                                </tr>
                            </table>
                        </ItemTemplate>
                        <FooterTemplate>
                        <tr>
               
                <td colspan="3" align="left" >
                    Cart Subtotal: <asp:Label ID="lblcurrencyamts" runat="server" Width="30px" Style="font-size: small; font-weight: 700"></asp:Label>
                   
                   <asp:Label ID="lblIT" runat="server" Width="60px" Style="font-size: small; font-weight: 700">0.00</asp:Label>
                </td>
                 
            </tr>
                        </FooterTemplate>
                    </asp:Repeater>
                </td>
                
            </tr>
            
            <tr>
               
                <td colspan="3" style="padding-bottom:10px; padding-top:10px; text-align:center">
                    <asp:Button ID="btnputorder" runat="server" CssClass="button" OnClick="btnputorder_Click"
                        Text="CHECKOUT" />
                </td>
            </tr>
            
        </table>
    </div>
</div>