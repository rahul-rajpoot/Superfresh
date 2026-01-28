<%@ Control Language="C#" AutoEventWireup="true" CodeFile="productlistHorizontol.ascx.cs" Inherits="UserControls_productlistVertical" %>
    <asp:Panel ID="Panel1" runat="server">
      <div class="featured" style="width:98%; margin-left:1%">
                <img align="absmiddle" alt="" title="" src="http://kavirrretails.com/images/star.jpg">
                <h2>
                   Recently Viewed Products</h2>
            </div>
    <div class="feat-bor" style="width:98%; overflow-x:scroll; margin-left:1%; overflow-Y:hidden;">
          
            
            <asp:DataList ID="DataList1" runat="server" RepeatDirection="Horizontal"  
                OnItemCommand="DataList1_ItemCommand" 
                OnItemDataBound="DataList1_ItemDataBound1"  Width="100%" >
          
                <ItemTemplate>
                    <div class="box-content">
                        <div class="box-product">
                            <div class="products">
                              <center>
                                <div class="image" style=" padding-bottom:10px">                                  
                              <a  href='<%#Eval("prodname","/Product/{0}") %>'>
                                     <asp:Image ID="Image1" Style="width: 54px; height: 78px;" runat="server"  ImageUrl='<%#Eval("imgurl") %>'  />
                                        </a>
                                        </div>
                                        </center>
                                         <div class="cart" style="margin-top: 85px;"  >
                         <asp:Button ID="imgaddtocart" runat="server" class="button" Text="View Detail" CommandName="detail" CommandArgument='<%#Eval("pid") %>' OnClick='<%#Eval("pname","/Product/{0}") %>' />
                                </div>
                                <div class="name" style="width:100%; text-align:left"  >
                                    <a href="#">
                                        <asp:Label ID="lblpname" runat="server"></asp:Label></a></div>
                                <div class="price"  >
                                      <asp:Label ID="lbcurrency1" runat="server"></asp:Label>
                                 <asp:Label ID="Label1" runat="server" Text='<%#Eval("mrp","{0:f}") %>'></asp:Label>
                                 
                                </div>
                                <asp:HiddenField ID="hfpid" runat="server" Value='<%#Eval("pid") %>' />
                               
                                <div class="clear">
                                </div>
                            </div>
                        </div>
                    </div>
                </ItemTemplate>
            </asp:DataList>
        </div>
        </asp:Panel>