<%@ Control Language="C#" AutoEventWireup="true" CodeFile="DistributorDetails.ascx.cs" Inherits="BOA_UserControl_DistributorDetails" %>
<div id="TbBoard" runat="server">

    <div class="inbox-action mainheading">
        <h4>
            <i class="fa fa-user"></i> Your Details</h4>
    </div>
    <div class="mesages-lists">

        <div class="slimScrollDiv" style="position: relative; overflow: hidden; width: 100%;">


            <div class="rowa">
                <div class="col-sm-12">
                    <div class="table-d">
                        <div class="table-responsive">
                            <table class="table table-striped table-bordered table-advance table-hover">
                                <tbody>
                                    <tr>
                                        <td width="15%" id="tduserid" runat="server">
                                            <strong>User Name/Unique Id</strong>
                                        </td>
                                        <td width="35%">
                                            <asp:Label ID="lbl_userid" runat="server" Text="Label"></asp:Label>
                                        </td>
                                        <td width="15%">
                                            <strong>Name</strong>
                                        </td>
                                        <td width="35%">
                                            <asp:Label ID="lbl_usrename" runat="server" Text="Label"></asp:Label>
                                        </td>
                                    </tr>
                                    <tr>
                                        <td>
                                            <strong>D.O.J </strong>
                                        </td>
                                        <td>
                                            <asp:Label ID="lbl_doj" runat="server" Text="Label"></asp:Label>
                                        </td>
                                        <td>
                                            <strong>Direct Member</strong>
                                        </td>
                                        <td>
                                            <asp:Label ID="lbldirectred" runat="server" Text="0"></asp:Label>/<asp:Label ID="lblgreen" Visible="true" runat="server" Text="0"></asp:Label>
                                            <asp:Label ID="lbl_designation" runat="server" Visible="false" Text="No Designation"></asp:Label>
                                        </td>
                                    </tr>
                                    <tr>
                                        <td>
                                            <strong>Sponsor ID</strong>
                                        </td>
                                        <td>
                                            <asp:Label ID="lbl_suserid" runat="server" Text="Label"></asp:Label>
                                        </td>
                                        <td>
                                            <strong>Sponsor Name</strong>
                                        </td>
                                        <td>
                                            <asp:Label ID="lbl_susername" runat="server" Text="Label"></asp:Label>
                                        </td>
                                    </tr>
                                    <tr style="display:none">
                                        <td>
                                            <strong>Direct Member</strong>
                                        </td>
                                        <td>
                                            
                                        </td>
                                        <td>
                                            <strong>Package Name</strong>
                                        </td>
                                        <td>
                                            <asp:Label ID="lbl_package" runat="server" Text="Label"></asp:Label>
                                            <asp:ImageButton ID="img1" Visible="false" runat="server" />
                                        </td>
                                    </tr>
                                    
                                </tbody>
                            </table>

                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>
</div>
