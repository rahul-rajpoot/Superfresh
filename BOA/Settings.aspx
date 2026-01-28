<%@ Page Title="" Language="C#" MasterPageFile="~/BOA/AdminMaster.master" AutoEventWireup="true" CodeFile="Settings.aspx.cs" Inherits="BOA_Settings" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="Server">
    <script>
        function getdetails() {
            $.ajax({
                type: "POST",
                url: "",

            });
        }
    </script>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="Server">
    <div class="main-content">
        <div class="breadcrumbs">
            <ul>
                <li><a href="Default.aspx" title="">Home</a></li>
                <li><a href="#/" title="">Settings</a></li>
                <li><a href="#/" title="">MLM Settings</a></li>
            </ul>
        </div>
        <div class="heading-sec">
            <div class="row">
                <div class="col-md-4 column">
                    <div class="heading-profile">
                        <h2>MLM Settings</h2>
                        <span>MLM Settings</span>
                    </div>
                </div>
                <div class="col-md-8 column hidden">
                    <div class="top-bar-chart">
                        <div class="quick-report">
                            <div class="quick-report-infos">
                                <p>Total Business</p>
                                <h3><%= Session["A_CurrencySymbol"]%>
                                    <asp:Label ID="lblTotalAmount" runat="server" Text="XXXXX"></asp:Label></h3>
                            </div>
                            <span class="bar2">5,7,4,6,9,10,13,6,5,4,7,6,5,3</span>
                        </div>
                        <div class="quick-report">
                            <div class="quick-report-infos">
                                <p>Amount Distributed</p>
                                <h3><%= Session["A_CurrencySymbol"]%>
                                    <asp:Label ID="lblAmountDistributed" runat="server" Text="XXXXX"></asp:Label></h3>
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

            <div id="errorDiv">
            </div>
            <div id="errorT" runat="server">
            </div>
            <div id="errorDiv_Step1"></div>
            <div id="div_msg" runat="server"></div>
            <div id="div_error" runat="server"></div>
            <div id="errorDiv_Step2"></div>
            <!-- END Enter Evoucher -->
            <!-- Deposit In Account CONTENT -->

            <div class="inbox-sec">
                <div class="row">
                    <div class="inbox-lists">
                        <div class="inbox-action mainheading">
                            <h4><i class=" fa fa-pencil"></i>MLM Settings</h4>
                        </div>
                        <div class="mesages-lists">
                            <div class="slimScrollDiv" style="position: relative; overflow: hidden; width: 100%;">
                                <div class="row">
                                    <div class="col-sm-12">
                                        <div class="table-d">
                                            <div class="table-responsive" id="printT">
                                                <table class="table table-striped table-bordered" id="example">
                                                    <asp:Repeater ID="repeter" runat="server" OnItemCommand="repeter_ItemCommand">
                                                        <HeaderTemplate>
                                                            <thead>
                                                                <tr>
                                                                    <th>#</th>
                                                                    <th>Club Desc</th>
                                                                    <th>Values</th>
                                                                    <th>Action</th>
                                                                </tr>
                                                            </thead>
                                                        </HeaderTemplate>
                                                        <ItemTemplate>
                                                            <tr>
                                                                <td><%#Container.ItemIndex + 1%></td>
                                                                <td><asp:Label ID="lblclubdesc" runat="server" Text='<%#Eval("ClubDesc") %>'></asp:Label>  </td>
                                                                <td><asp:TextBox ID="txtlimit" Enabled="false" CssClass="form-control" runat="server" Text='<%#Eval("Limits","{0:f}") %>'></asp:TextBox></td>
                                                                <td><asp:LinkButton ID="lnkbtn_edit" runat="server" CommandArgument='<%#Eval("sid") %>' CommandName="EDIT"><i class="fa fa-edit"></i> Edit</asp:LinkButton>
                                                                    <asp:LinkButton ID="lnkbtn_Cancel" runat="server" Visible="false" CommandName="CANCEL"><i class="fa fa-close"></i> Cancel /</asp:LinkButton>
                                                                    <asp:LinkButton ID="lnkbtn_save" runat="server" Visible="false" CommandName="SAVE" CommandArgument='<%#Eval("sid") %>'><i class="fa fa-save"></i> Save</asp:LinkButton>
                                                                </td>
                                                            </tr>
                                                        </ItemTemplate>
                                                    </asp:Repeater>

                                                    <tbody id="repMsg">
                                                    </tbody>
                                                </table>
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
    </div>
</asp:Content>

