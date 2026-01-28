<%@ Page Title="" Language="C#" MasterPageFile="~/BOA/AdminMaster.master" AutoEventWireup="true" CodeFile="Genealogies.aspx.cs" Inherits="BOA_Genealogies" %>

<%@ Register Src="~/BOM/UserControl/DistributorDetails.ascx" TagPrefix="UserControl"
    TagName="Distributor" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="Server">
    <script>

        jQuery(function () {
            $('label').tooltip({
                placement: 'top'
            });

            $('.showtooltip').tooltip({
                placement: 'top'
            });

            var prm = Sys.WebForms.PageRequestManager.getInstance();

            prm.add_endRequest(function () {
                // re-bind your jQuery events here
                $('label').tooltip({
                    placement: 'top'
                });

            });
        });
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
            <div id="main-content">
                <!-- BEGIN PAGE CONTAINER-->
                <div class="container-fluid">
                    <!-- BEGIN PAGE HEADER-->
                    <div class="row-fluid">
                        <div class="span12">
                            <ul class="breadcrumb">
                                <li><a href="Default.aspx"><i class="icon-home"></i></a><span class="divider">&nbsp;</span>
                                </li>
                                <li><a href="#">My Team</a><span class="divider">&nbsp;</span> </li>
                                <li><a href="">My Structure</a><span class="divider-last">&nbsp;</span></li>
                            </ul>
                            <!-- END PAGE TITLE & BREADCRUMB-->
                        </div>
                    </div>
                    <UserControl:Distributor ID="Distributor1" runat="server" />
                    <div class="row-fluid">
                        <div class="span12">
                            <div class="widget">
                                <div class="widget-title">
                                    <h4>
                                        <i class="icon-pushpin"></i>My Structure:</h4>
                                    <span class="tools"><a href="javascript:;" id="A1" class="icon-chevron-down"></a>
                                    </span>
                                </div>
                                <div id="Div_memberDetails" class="widget-body" style="overflow-x: scroll; overflow-y: hidden; min-width: 500px">
                                    <div>
                                        <strong>Legend:</strong> <span style="color: Green">Name</span> (<span style="color: #B2BC48;">UserID</span>)-<span
                                            style="color: Maroon;">[Designation (%Slab)]</span>=> (<span style="color: #00005D;">Last
                                        Month Business </span>/ <span style="color: Green;">Current Month Business</span>)
                                    </div>
                                    <hr />
                                    <asp:TreeView ID="tView" runat="server" ExpandDepth="100" ShowLines="True" BorderStyle="None"
                                        ImageSet="Custom" BorderColor="DarkGray" OnTreeNodeExpanded="tView_TreeNodeExpanded">
                                        <ParentNodeStyle Font-Bold="False" />
                                        <LeafNodeStyle Font-Bold="False" />
                                        <RootNodeStyle Font-Bold="False" />
                                        <NodeStyle Font-Names="Verdana" Font-Size="8px" ForeColor="Black" />
                                        <HoverNodeStyle Font-Underline="True" BackColor="#CCCCCC" BorderColor="#888888" BorderStyle="Solid" />
                                        <SelectedNodeStyle Font-Underline="False" BackColor="White" BorderColor="#888888"
                                            BorderStyle="Solid" ChildNodesPadding="50px" />
                                    </asp:TreeView>
                                    <div class="span5" id="dhtmltooltip" style="left: 0px; top: 0px; position: absolute">
                                    </div>
                                    <div class="span7" id="Div1" style="left: 0px; top: 0px; position: absolute">
                                    </div>
                                    <div class="span12" style="font-size: 8pt">
                                        <strong>Legends:</strong><span style="color: RED">PBVR: Personal Business Value Repurchase,</span> <span style="color: RED">PBVA: Personal Business Value Activation,</span> <span style="color: RED">OBVR: Organisation Business Value Repurchase,</span> <span style="color: RED">OBVR: Organisation Business Value Activation</span>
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