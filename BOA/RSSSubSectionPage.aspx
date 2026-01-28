<%@ Page Title="" Language="C#" MasterPageFile="~/BOA/adminDynamic.master" AutoEventWireup="true" CodeFile="RSSSubSectionPage.aspx.cs" Inherits="BOA_RSSSubSectionPage" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="Server">
    <style>
        .accordion-heading .accordion-toggle
        {
            display: inline-block;
            padding: 8px 15px;
        }
    </style>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="Server">
    <!-- BEGIN PAGE -->
    <div id="main-content">
        <!-- BEGIN PAGE CONTAINER-->
        <div class="container-fluid">
            <!-- BEGIN PAGE HEADER-->
            <div class="row-fluid">
                <div class="span12">
                    <!-- BEGIN THEME CUSTOMIZER-->
                    <!-- END THEME CUSTOMIZER-->
                    <!-- BEGIN PAGE TITLE & BREADCRUMB-->
                    <h3 class="page-title">
                        News Feeds <small>News feeds page</small>
                    </h3>
                    <ul class="breadcrumb">
                        <li><a href="Default.aspx"><i class="icon-home"></i></a><span class="divider">&nbsp;</span> </li>
                        <li><a href="javascript:;">Master</a> <span class="divider">&nbsp;</span> </li>
                        <li><a href="javascript:;">RSS Feeds</a><span class="divider-last">&nbsp;</span></li>
                    </ul>
                    <!-- END PAGE TITLE & BREADCRUMB-->
                </div>
            </div>
            <!-- END PAGE HEADER-->
            <!-- BEGIN PAGE CONTENT-->
            <div class="row-fluid">
                <div class="span9">
                    <div class="widget">
                        <div class="widget-title">
                            <h4>
                                <i class="icon-edit"></i>News Feeds</h4>
                            <span class="tools"><a href="javascript:;" class="icon-chevron-down"></a><a href="javascript:;" class="icon-remove"></a></span>
                        </div>
                        <div class="widget-body">
                            <!--begin blog post-->
                            <div class="row-fluid ">
                                <%--     <div class="row-fluid blog">--%>
                                <div class="span12 news">
                                    <h1>
                                        Choose your news feeds</h1>
                                    <div class="space20">
                                    </div>
                                    <asp:Repeater ID="RSSRepeater1" runat="server" onitemdatabound="RSSRepeater1_ItemDataBound">
                                    <ItemTemplate>
                                    <div class="control-group">
                                        <div class="accordion in collapse" id="accordion1" style="height: auto;">
                                            <div class="accordion-group">
                                                <div class="accordion-heading ">
                                                    <a class="accordion-toggle collapsed" data-toggle="collapse" data-parent="#accordion1" href="#collapse_1" style="margin-right: 40%;"><i><strong><%# Container.ItemIndex+1 %>.</strong> </i>&nbsp;&nbsp; <i class=" icon-plus"></i> <%# Eval("ChaneelTitle")%> </a><a id="rsslink" runat="server" target="_blank" class="btn btn-warning"><i class="icon-rss icon-white"></i>&nbsp;RSS</a> <a target="_blank"  href='<%# Eval("ViewLink") %>' class="btn btn-info">Continue Reading</a>
                                                    <asp:HiddenField ID="ChannelIDHiddenField1" Value='<%# Eval("ChannelID") %>' runat="server" />
                                                    
                                                </div>
                                                <div id="collapse_1" class="accordion-body collapse" style="height: 0px;">
                                                    <div class="accordion-inner">
                                                        <strong>Link : </strong>&nbsp; <u><a href="#"> <asp:Label ID="lblrsslink" runat="server" Text="Label"></asp:Label></a><br />
                                                        </u>Duis autem vel eum iriure dolor in hendrerit in vulputate velit esse molestie consequat, vel illum dolore eu feugiat nulla facilisis at vero eros et accumsan et iusto odio dignissim qui blandit praesent luptatum zzril delenit augue duis dolore te feugait nulla facilisi. Lorem ipsum dolor sit amet, consectetuer adipiscing elit,
                                                    </div>
                                                </div>
                                            </div>
                                        </div>
                                    </div>
                                    </ItemTemplate>
                                    </asp:Repeater>
                                    
                                    
                                    
                                </div>
                            </div>
                            <div class="space20">
                            </div>
                            <%--<div class="pagination pagination-centered">
                                <ul>
                                    <li><a href="javascript:;">«</a></li>
                                    <li><a href="javascript:;">1</a></li>
                                    <li><a href="javascript:;">2</a></li>
                                    <li><a href="javascript:;">3</a></li>
                                    <li><a href="javascript:;">4</a></li>
                                    <li><a href="javascript:;">»</a></li>
                                </ul>
                            </div>--%>
                            <!--end blog post-->
                        </div>
                    </div>
                </div>
                <div class="span3">
                    <div class="blog-side-bar">
                        <h2>
                            categories</h2>
                        <asp:Repeater ID="RSSRepeater2" runat="server">
                        <HeaderTemplate>
                        <ul class="unstyled">
                        </HeaderTemplate>
                        <ItemTemplate>
                         <li><a href='<%# Eval("ViewLink")%>'><i class="icon-chevron-right"></i><%# Eval("ChaneelTitle")%></a></li>
                        </ItemTemplate>
                        <FooterTemplate>
                        </ul>
                        <hr>
                        </FooterTemplate>
                        </asp:Repeater>
                        
                           
                        
                        
                    </div>
                </div>
            </div>
            <!-- END PAGE CONTENT-->
        </div>
        <!-- END PAGE CONTAINER-->
    </div>
    <!-- END PAGE -->
</asp:Content>
