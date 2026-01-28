<%@ Control Language="C#" AutoEventWireup="true" CodeFile="productlistVertical.ascx.cs" Inherits="UserControls_productlistVertical" %>
 <div  style=" width:80% ; border:1px solid #CCC; text-align:left">
            
            <asp:DataList ID="DataList1" runat="server" RepeatColumns="1" RepeatDirection="Horizontal"
                OnItemCommand="DataList1_ItemCommand" 
                OnItemDataBound="DataList1_ItemDataBound1" 
               Width="100%"  >
                <ItemTemplate>
                    <div class="box-content">
                        <div class="box-product">
                            <div class="products">
                                <div class="image" style=" padding-bottom:10px">
                                  <a  href='<%#Eval("pname","/Product/{0}") %>'>
                                        <asp:Image ID="Image1" Style="width: 54px; height: 78px;" runat="server" ImageUrl='<%#Eval("imgurl") %>' /></a></div>
                                <div class="name" style="width:150%; text-align:left"  >
                                    <a href="#">
                                        <asp:Label ID="lblpname" runat="server"></asp:Label></a></div>
                                <div class="price" style="width:150%;  text-align:left ; font-size:13pt" >
                                      <asp:Label ID="lbcurrency1" runat="server"></asp:Label>
                                 <asp:Label ID="Label1" runat="server" Text='<%#Eval("mrp","{0:f}") %>'></asp:Label>
                                 
                                </div>
                                <asp:HiddenField ID="hfpid" runat="server" Value='<%#Eval("pid") %>' />
                                <div class="cart" style="padding-top:30px"  >
           <asp:Button ID="imgaddtocart" runat="server" class="button" Text="View Detail" CommandName="detail" CommandArgument='<%#Eval("pid") %>' OnClick='<%#Eval("pname","/Product/{0}") %>' />

                                </div>
                                <div class="clear">
                                </div>
                            </div>
                        </div>
                    </div>
                </ItemTemplate>
            </asp:DataList>
        </div>