<%@ Page Title="" Language="C#" MasterPageFile="~/BOM/newMaster.master" AutoEventWireup="true" CodeFile="MessageDetail.aspx.cs" Inherits="BOM_newMessageDetail" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="Server">
    <script>
        $(document).ready(function () {
            /*  
            ========================= Start =============================
            this code use for Active Vertical menu 
            */
            $('.has-sub li a').each(function () {
                var _pagename = 'Mailbox.aspx';
                $('a[href="' + _pagename + '"]').parent('li').parent('ul').parent('li').removeClass().addClass('has-sub active');
                $('a[href="' + _pagename + '"]').parent('li').addClass('active');
            });
            /*
            ========================= End =============================
            */
        })

    </script>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="Server">
    <div class="app-content content">
        <div class="content-wrapper">
            <div class="content-header row">
                <div class="content-header-left col-md-6 col-12 mb-2 breadcrumb-new">
                    <h3 class="content-header-title mb-0 d-inline-block">Message Center</h3>
                    <div class="row breadcrumbs-top d-inline-block">
                        <div class="breadcrumb-wrapper col-12">
                            <ol class="breadcrumb">
                                <li class="breadcrumb-item active">View Message </li>
                            </ol>
                        </div>
                    </div>
                </div>
            </div>
            <div class="content-header row"></div>
            <div class="content-body">
                <!-- eCommerce statistic -->
                <!-- Basic Horizontal Timeline -->
                <div class="row match-height">

                    <div class="col-md-12 order-md-1">
                        <div class="card">
                                <div class="card-header">
                                    <h4 class="card-title" id="hidden-label-square-controls">View Message</h4>
                                    <a class="heading-elements-toggle"><i class="la la-ellipsis-v font-medium-3"></i></a>
                                    <div class="heading-elements">
                                        <ul class="list-inline mb-0">
                                            <li><a data-action="collapse"><i class="ft-minus"></i></a></li>
                                            <li><a data-action="reload"><i class="ft-rotate-cw"></i></a></li>
                                            <li><a data-action="expand"><i class="ft-maximize"></i></a></li>
                                            <li><a data-action="close"><i class="ft-x"></i></a></li>
                                        </ul>
                                    </div>
                                </div>
                          
                            <div>
                            </div>
                          <div class="card-content collpase show">
              <div class="card-body card-bodyother">
                            
                            <div class="widget-body form">
                                <p class="span11 hidden">
                                    <button class="btn btn-mini hidden"><i class=" icon-share-alt"></i>Reply</button>
                                    <button class="btn btn-mini hidden"><i class=" icon-share"></i>Reply All</button>
                                    <button class="btn btn-mini hidden"><i class=" icon-signin"></i>Forward</button>
                                    <button class="btn btn-mini hidden"><i class=" icon-external-link"></i>Forward As Attachment</button>
                                    <button class="btn btn-mini hidden"><i class=" icon-calendar"></i>Message List</button>
                                    <button class="btn btn-mini hidden"><i class="  icon-check"></i>Unread</button>
                                    <button class="btn btn-mini hidden"><i class=" icon-trash"></i>Delete</button>

                                </p>

                                <div class="welldha">
                                    <table>
                                        <tr>
                                            <th>Subject :</th>
                                            <td>
                                                <asp:Label ID="lbl_subject" runat="server"></asp:Label>
                                            </td>
                                        </tr>
                                        <tr>
                                            <th>From :</th>
                                            <td>"<asp:Label ID="lbl_from_name" runat="server"></asp:Label>" &lt;<asp:Label ID="lbl_fromuserid" runat="server"></asp:Label>&gt;; </td>
                                        </tr>
                                        <tr>
                                            <th>Date :</th>
                                            <td>
                                                <asp:Label ID="lbl_date" runat="server" Text="Sat, April 5, 2014 5:44 am"></asp:Label>
                                            </td>
                                        </tr>
                                        <tr>
                                            <th>To :</th>
                                            <td>"<asp:Label ID="lbl_to_name" runat="server"></asp:Label>" &lt;<asp:Label ID="lbl_touserid" runat="server"></asp:Label>&gt;; </td>
                                        </tr>
                                    </table>
                                    <%--    <dl class="dl-horizontal">
                                        <dt>Subject :</dt>
                                        <dd>
                                            <asp:Label ID="lbl_subject" runat="server"></asp:Label></dd>
                                        <dt>From :</dt>
                                        <dd></dd>

                                        <dt>Date :</dt>
                                        <dd>
</dd>
                                        <dt>To :</dt>
                                        <dd></dd>

                                    </dl>--%>
                                </div>

                                <div class="widget-body block">
                                    <div id="Message_Div" runat="server" class="p-2">
                                    </div>
                                </div>
                                <div id="Attachments_Div" visible="false" runat="server" class="well">

                                    <asp:Repeater ID="AttachmentsRepeater" runat="server">
                                        <HeaderTemplate>
                                            <table>
                                                <thead>
                                                    <th colspan="4" align="left" >Attachments Files :</th>

                                                </thead>
                                        </HeaderTemplate>
                                        <ItemTemplate>
                                            <tbody>
                                                <tr>
                                                    <td></td>
                                                    <td>
                                                        <div class="span12">
                                                            <h3><i class="icon icon-paper-clip"></i><a href="#"><%# Eval("Name")%></a></h3>
                                                        </div>

                                                    </td>
                                                    <td>
                                                        <p>&nbsp;&nbsp;&nbsp; <%# Eval("size")%>.00 kb &nbsp;&nbsp;&nbsp;</p>
                                                    </td>
                                                    <td valign="top">
                                                        <a href="../<%# Eval("url")%>">
                                                            <button class="btn btn-mini btn-primary" type="button"><i class="icon-download-alt icon-white"></i>Download</button></a>
                                                        <a target="_blank" href="../<%# Eval("url")%>">
                                                            <button class="btn btn-mini btn-inverse" type="button"><i class=" icon-eye-open icon-white"></i>View File</button></a>
                                                    </td>
                                                </tr>
                                            </tbody>
                                        </ItemTemplate>
                                        <FooterTemplate>
                                            <tfoot>
                                            </tfoot>
                                            </table>
                                        </FooterTemplate>
                                    </asp:Repeater>


                                </div>
                            </div>
                            </div>
                              </div>
                        </div>
                    </div>

                </div>
            </div>
        </div>
    </div>
</asp:Content>
<asp:Content ID="Content3" ContentPlaceHolderID="ContentPlaceHolder2" runat="Server">
</asp:Content>

