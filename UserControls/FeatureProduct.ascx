<%@ Control Language="C#" AutoEventWireup="true" CodeFile="FeatureProduct.ascx.cs" Inherits="UserControls_FeatureProduct" %>

          <asp:Repeater ID="Repeater1" runat="server">                 
            <HeaderTemplate>             
            </HeaderTemplate>
            <ItemTemplate>
             <div class="item">
              <div class="cau_left">
                <div class="projectPanel"> 
                    <a id="hrpname" runat="server" href='<%#Eval("pName","/Product/{0}") %>' class="projectcol">
                         <asp:Image ID="Image1" Style="height:200px;text-align: center" runat="server" ImageUrl='<%#Eval("imgurl") %>' />
                          <span><%# Eval("pname") %></span> 
                    </a> 
                </div>
              </div>
            </div>
                
            </ItemTemplate>
            <FooterTemplate> </FooterTemplate>
        </asp:Repeater>
        