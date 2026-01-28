<%@ Page Title="" Language="C#" MasterPageFile="~/BOA/AdminMaster.master" EnableEventValidation="false" AutoEventWireup="true" CodeFile="MessageDetails.aspx.cs" Inherits="BOA_MessageDetails" %>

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
    <script>
        function Reply() {
            var url = "ReplayMail.aspx?msgid=" + $("#<%=HiddenFieldMsgID.ClientID%>").val();
           $(location).attr('href', url);
       }
       function RepvlyAll() {
           var url = "mailbox.aspx";
           $(location).attr('href', url);
       }
       function Forward() {
           var url = "ComposeMail.aspx";
           $(location).attr('href', url);
       }
       function ForwardAsAttachments() {
           var url = "ComposeMail.aspx";
           $(location).attr('href', url);
       }
    </script>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="Server">
    <div class="main-content">
        <div class="breadcrumbs">
            <ul>
                <li><a href="#/" title="">Home</a></li>
                <li><a href="#/" title="">Dashboard</a></li>
            </ul>
        </div>
        <div class="heading-sec">
            <div class="row">
                <div class="col-md-4 column">
                    <div class="heading-profile">
                        <h2>Manage Brand</h2>
                        <span>Manage your Brand</span>
                    </div>
                </div>
                <div class="col-md-8 column">
                    <div class="top-bar-chart">
                        <div class="quick-report">
                            <div class="quick-report-infos">
                                <p>Total Business</p>
                                <h3>$21,561.21</h3>
                            </div>
                            <span class="bar2">5,7,4,6,9,10,13,6,5,4,7,6,5,3</span>
                        </div>
                        <div class="quick-report">
                            <div class="quick-report-infos">
                                <p>Amount Distributed</p>
                                <h3>17,561</h3>
                            </div>
                            <span class="bar">2,3,7,4,6,9,5,4,3,4,6,4,2</span>
                        </div>
                    </div>
                    <!-- Top Bar Chart -->
                </div>
            </div>
        </div>
        <!-- Top Bar Chart -->


        <!-- Panel Content -->

        <div class="panel-content ng-scope">
            <!-- BEGIN PAGE -->
            <div id="main-content">
                <!-- BEGIN PAGE CONTAINER-->
                <div class="container-fluid">
                    <!-- BEGIN PAGE HEADER-->
                    <div class="row-fluid">
                        <div class="span12">
                            <!-- BEGIN THEME CUSTOMIZER
                   <div id="theme-change" class="hidden-phone">
                       <i class="icon-cogs"></i>
                        <span class="settings">
                            <span class="text">Theme:</span>
                            <span class="colors">
                                <span class="color-default" data-style="default"></span>
                                <span class="color-gray" data-style="gray"></span>
                                <span class="color-purple" data-style="purple"></span>
                                <span class="color-navy-blue" data-style="navy-blue"></span>
                            </span>
                        </span>
                   </div>-->
                            <!-- END THEME CUSTOMIZER-->
                            <h3 class="page-title">Message Center
                     <small>View Message</small>
                            </h3>
                            <ul class="breadcrumb">
                                <li><a href="dashboard.html"><i class="icon-home"></i></a><span class="divider">&nbsp;</span></li>
                                <li><a href="">Message Center</a><span class="divider">&nbsp;</span></li>
                                <li><a href="news.html">View Message</a><span class="divider-last">&nbsp;</span></li>
                                <li class="pull-right search-wrap">
                                    <form class="hidden-phone">
                                        <div class="search-input-area">
                                            <input id=" " class="search-query" type="text" placeholder="Quick Member Search">
                                            <i class="icon-search"></i>
                                        </div>
                                    </form>
                                </li>
                            </ul>
                        </div>
                    </div>
                    <!-- END PAGE HEADER-->
                    <!-- BEGIN PAGE CONTENT-->



                    <!-- ANNOUNCEMENT EDITOR -->
                    <div class="row-fluid">
                        <div class="span12 sortable">
                            <!-- BEGIN SAMPLE FORMPORTLET-->
                            <div class="widget">
                                <div class="widget-title">
                                    <h4><i class="icon-envelope-alt"></i>View Message</h4>
                                    <span class="tools">
                                        <a href="javascript:;" class="icon-chevron-down"></a>
                                        <a href="javascript:;" class="icon-remove"></a>
                                    </span>
                                </div>

                                <div class="widget-body form">
                                    <p class="span11">
                                        <button class="btn btn-mini" type="button" onclick="Reply()"><i class=" icon-share-alt"></i>Reply</button>
                                        <asp:HiddenField ID="HiddenFieldMsgID" runat="server" />
                                        <button class="btn btn-mini hidden" type="button" onclick="Forward()"><i class=" icon-signin"></i>Forward</button>
                                        <button class="btn btn-mini " type="button" onclick="RepvlyAll()"><i class=" icon-inbox"></i>Inbox</button>
                                        <button class="btn btn-mini hidden" type="button" onclick="ForwardAsAttachments()"><i class=" icon-external-link"></i>Forward As Attachment</button>
                                        <button class="btn btn-mini hidden"><i class=" icon-calendar"></i>Message List</button>
                                        <button class="btn btn-mini hidden"><i class="  icon-check"></i>Unread</button>
                                        <button class="btn btn-mini hidden"><i class=" icon-trash"></i>Delete</button>

                                        <div class="btn-group ">


                                            <%--   <button ID="Button1" type="button" runat="server" onserverclick="Pre_button" class="btn btn-mini btn-primary element" data-placement="bottom" data-toggle="tooltip" data-original-title="Previous Message" ><i class=" icon-chevron-left"></i> </button> 
                                 <button ID="Button2" type="button" runat="server" onserverclick="Next_button" class="btn btn-mini btn-primary element" data-placement="bottom" data-toggle="tooltip" data-original-title="Next Message" ><i class=" icon-chevron-right"></i> </button>
                                            --%>
                                            <a class="btn btn-primary element" id="PreButton" data-placement="bottom" runat="server" onserverclick="Pre_button" data-toggle="tooltip" data-original-title="Previous Message" href="#"><i class=" icon-chevron-left"></i></a>
                                            <a class="btn btn-primary element" id="PreButtonView" visible="false" data-placement="bottom" runat="server" data-toggle="tooltip" data-original-title="Previous Message" href="#"><i class=" icon-chevron-left"></i></a>
                                            <a class="btn btn-primary element" id="NextButton" data-placement="bottom" runat="server" onserverclick="Next_button" data-toggle="tooltip" data-original-title="Next Message" href="#"><i class=" icon-chevron-right"></i></a>
                                            <a class="btn btn-primary element" id="NextButtonView" visible="false" data-placement="bottom" runat="server" data-toggle="tooltip" data-original-title="Next Message" href="#"><i class=" icon-chevron-right"></i></a>


                                        </div>
                                    </p>

                                    <div class="well">

                                        <dl class="dl-horizontal">
                                            <dt>Subject :</dt>
                                            <dd>
                                                <asp:Label ID="lbl_subject" runat="server"></asp:Label></dd>
                                            <dt>From :</dt>
                                            <dd>"<asp:Label ID="lbl_from_name" runat="server"></asp:Label>" &lt;<asp:Label ID="lbl_fromuserid" runat="server"></asp:Label>&gt;; </dd>

                                            <dt>Date :</dt>
                                            <dd>
                                                <asp:Label ID="lbl_date" runat="server" Text="Sat, April 5, 2014 5:44 am"></asp:Label></dd>
                                            <dt>To :</dt>
                                            <dd>"<asp:Label ID="lbl_to_name" runat="server"></asp:Label>" &lt;<asp:Label ID="lbl_touserid" runat="server"></asp:Label>&gt;; </dd>

                                        </dl>

                                    </div>

                                    <div class="widget-body block">
                                        <div id="Message_Div" runat="server">
                                        </div>
                                    </div>
                                    <div id="Attachments_Div" visible="false" runat="server" class="well">

                                        <asp:Repeater ID="AttachmentsRepeater" runat="server" OnItemCommand="AttachmentsRepeater_ItemCommand">
                                            <HeaderTemplate>
                                                <table>
                                                    <thead>
                                                        <th colspan="4" align="left">Attachments Files :</th>

                                                    </thead>
                                            </HeaderTemplate>
                                            <ItemTemplate>
                                                <tbody>
                                                    <tr>
                                                        <td></td>
                                                        <td>
                                                            <div class="span12">
                                                                <p><i class="icon icon-paper-clip"></i><a href="#"><%# Eval("Name")%></a></p>
                                                            </div>

                                                        </td>
                                                        <td>
                                                            <p>&nbsp;&nbsp;&nbsp; <%# Eval("size")%>.00 Bytes &nbsp;&nbsp;&nbsp;</p>
                                                        </td>
                                                        <td valign="top">
                                                            <asp:HiddenField ID="urlHiddenField" runat="server" Value='<%# Eval("url")%>' />
                                                            <asp:LinkButton ID="LinkButton1" CommandName="Download" runat="server"><button class="btn btn-mini btn-primary" type="button"><i class="icon-download-alt icon-white"> </i>Download</button></asp:LinkButton>
                                                            <%-- <a href="../<%# Eval("url")%>"><button class="btn btn-mini btn-primary" type="button"><i class="icon-download-alt icon-white"> </i>Download</button></a>--%>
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
                            <!-- END SAMPLE FORM PORTLET-->
                        </div>
                    </div>


                    <!-- ANNOUNCEMENT EDITOR END-->

                    <!-- ANNOUNCEMENT CONTENT -->

                    <!-- END ANNOUNCEMENT CONTENT -->

                    <!-- END PAGE CONTENT-->
                </div>
                <!-- END PAGE CONTAINER-->
            </div>


        </div>


    </div>








</asp:Content>

