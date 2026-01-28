<%@ Control Language="C#" AutoEventWireup="true" CodeFile="HeaderMenu.ascx.cs" Inherits="UserControl_HeaderMenu" %>
<div class="header">
    <%--<div class="logo col-lg-2">
        <a href="Default.aspx">
            <img src="images/KavirrLOGO.PNG" alt="" class="img-responsive" height="70px" />
        </a>
    </div>--%>
    <div class="header-menu  col-lg-9 col-md-10 col-sm-10 col-xs-12  col-lg-offset-2  col-md-offset-2 col-sm-offset-2 ">
        <ul class="megamenu skyblue ">
            <li><a class="color1" href="https://kavirrretails.com/Default.aspx">Home</a></li>
            <asp:Repeater runat="server" ID="catrepeater">
                <ItemTemplate>
                    <li class="grid"><a class="color2" href="<%#Eval("url") %>"> <%#Eval("Categoryname") %></a>
                        <div class="megapanel">
                            <div class="row">
                                <asp:Repeater runat="server" ID="subcatrepeater">
                                    <ItemTemplate>
                                        <div class="col1">
                                            <div class="h_nav">
                                                <h4>
                                                    <%#Eval("groupname")%></h4>
                                                <asp:Repeater runat="server" ID="subcatchildrepeater">
                                                    <ItemTemplate>
                                                        <ul>
                                                            <li><a href="<%#Eval("url") %>">
                                                                <%#Eval("subcategory")%></a></li>
                                                        </ul>
                                                    </ItemTemplate>
                                                </asp:Repeater>
                                            </div>
                                        </div>
                                    </ItemTemplate>
                                </asp:Repeater>
                            </div>
                            <div class="row">
                                <div class="col2">
                                </div>
                                <div class="col1">
                                </div>
                                <div class="col1">
                                </div>
                                <div class="col1">
                                </div>
                                <div class="col1">
                                </div>
                            </div>
                        </div>
                    </li>
                </ItemTemplate>
            </asp:Repeater>

            <li class="grid"><a class="color2" href=""> More</a>
                        <div class="megapanel">
                            <div class="row">
                                <asp:Repeater runat="server" ID="morecatrepeater">
                                    <ItemTemplate>
                                        <div class="col1">
                                            <div class="h_nav">
                                                
                                                 <a  href="<%#Eval("url")%>"> <%#Eval("Categoryname")%></a>
                                               
                                            </div>
                                        </div>
                                    </ItemTemplate>
                                </asp:Repeater>
                            </div>
                           
                        </div>
                    </li>
        </ul>
    </div>
</div>
