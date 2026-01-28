<%@ Control Language="C#" AutoEventWireup="true" CodeFile="DistributorDetails.ascx.cs" Inherits="BOA_UserControl_DistributorDetails" %>
<div id="TbBoard" runat="server">
                <div class="row-fluid">
                    <div class="span12">
                        <div class="widget">
                            <div class="widget-title">
                                <h4>
                                    <i class="icon-user"></i>Distributor Details</h4>
                                <span class="tools"><a href="javascript:;" class="icon-chevron-down"></a></span>
                            </div>
                            <div class="widget-body">
                                <div class="row-fluid">
                                    <span class="span12">
                                        <table class="table table-striped table-bordered table-advance table-hover">
                                            <tbody>
                                                <tr>
                                                    <td width="15%">
                                                        <strong>User ID</strong>
                                                    </td>
                                                    <td width="35%">
                                                        <asp:Label ID="lbl_userid" runat="server" Text="Label"></asp:Label>
                                                    </td>
                                                    <td width="15%">
                                                        <strong>User Name</strong>
                                                    </td>
                                                    <td width="35%">
                                                        <asp:Label ID="lbl_usrename" runat="server" Text="Label"></asp:Label>
                                                    </td>
                                                </tr>
                                                <tr>
                                                    <td>
                                                        <strong>Date of Joining </strong>
                                                    </td>
                                                    <td>
                                                      <asp:Label ID="lbl_doj" runat="server" Text="Label"></asp:Label>
                                                    </td>
                                                    <td>
                                                        <strong> Designation </strong>
                                                    </td>
                                                    <td>
                                                     <asp:Label ID="lbl_designation" runat="server" Text="No Designation" ></asp:Label>
                                                    
                                                    </td>
                                                </tr>
                                                <tr>
                                                    <td>
                                                        <strong>Introducer UserID</strong>
                                                    </td>
                                                    <td>
                                                        <asp:Label ID="lbl_suserid" runat="server" Text="Label"></asp:Label>
                                                    </td>
                                                    <td>
                                                    <strong>Introducer Name</strong>
                                                    </td>
                                                    <td>
                                                    <asp:Label ID="lbl_susername" runat="server" Text="Label"></asp:Label>
                                                    </td>
                                                </tr>
                                                   
                                            </tbody>
                                        </table>
                                    </span>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
             
            </div>
