<%@ Page Title="" Language="C#" MasterPageFile="~/DSP/FRANCHdynamic.master" AutoEventWireup="true" CodeFile="Show_SentMessage.aspx.cs" Inherits="FRANCHISEE_Show_SentMessage" %>

<asp:Content ID="Content1" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">
    <div class="content_pane_top">
        <div class="content_pane_top_right">
            <div class="content_pane_mid">
                <div class="content_pane_top_head">
                </div>
                <div class="content_pane_top_status">
                    Message Center
                </div>
                <div class="content_pane_top_sep">
                </div>
            </div>
        </div>
    </div>
    <div class="content_pane_cont" id="contentPane">
        <table id="TABLE1" align="center"  style="width: 100%">
            <%--<tr>
            <td class="formTitle" style="width: 100%">
                <span>Message Center :</span></td>
        </tr>--%>
            <tr>
                <td align="center">
                    <br />
                    &nbsp;
                </td>
            </tr>
            <tr>
                <td align="right" style="text-align: left; padding-left:30px;">
                    <asp:ImageButton ID="btnDelete" runat="server" ImageUrl="~/images/but_delete.gif" OnClick="btnDelete_Click"
                        OnClientClick="javascript:return confirm('Are you sure to delete this message');"
                        Text="Delete" />&nbsp;
                    <asp:ImageButton ID="btnComp" runat="server" Visible="false" ImageUrl="~/images/but_reply.gif" OnClick="btnComp_Click"
                        Text="Reply" />&nbsp;
                    <asp:ImageButton ID="btnInbox" runat="server"  OnClick="btnInbox_Click"
                        Text="Inbox" Visible="False" ImageUrl="~/images/but_inbox.gif" />
                </td>
            </tr>
            <tr>
                <td align="right" style="text-align: center; height: 8px;">
                </td>
            </tr>
            <tr>
                <td align="right" style="height: 8px; text-align: center; padding-left:35px;">
                    <br />
                    <table id="Table2" style="width: 70%; 
                        height: 156px;" class="table"">
                        <tr><td colspan="4"></td></tr>
                        <tr>
                            <td style="width: 10%; height: 17px">
                            </td>
                            <td align="right" style="font-weight: bold; width: 17%; height: 17px">
                                <strong>To</strong>
                            </td>
                            <td style="font-weight: bold; width: 2%; height: 17px">
                                <strong>:</strong>
                            </td>
                            <td align="left" style="width: 75%; height: 17px">
                                <asp:Label ID="lblFromAdd" runat="server"></asp:Label>
                            </td>
                        </tr>
                        <tr>
                            <td style="width: 10%; height: 17px">
                            </td>
                            <td align="right" style="font-weight: bold; width: 17%; height: 17px">
                                Date
                            </td>
                            <td style="font-weight: bold; width: 2%; height: 17px">
                                :
                            </td>
                            <td align="left" style="width: 75%; height: 17px">
                                <asp:Label ID="lblDate" runat="server"></asp:Label>
                            </td>
                        </tr>
                        <tr>
                            <td style="width: 10%; height: 19px">
                            </td>
                            <td align="right" style="font-weight: bold; width: 17%; height: 19px">
                                <strong>Message Type</strong>
                            </td>
                            <td style="font-weight: bold; width: 2%; height: 19px">
                                <strong>:</strong>
                            </td>
                            <td align="left" style="width: 75%; height: 19px">
                                <asp:Label ID="lblMsgType" runat="server"></asp:Label>
                            </td>
                        </tr>
                        <tr>
                            <td style="width: 10%; height: 25px">
                            </td>
                            <td align="right" style="font-weight: bold; width: 17%; height: 25px">
                                <strong>Subject</strong>
                            </td>
                            <td style="font-weight: bold; width: 2%; height: 25px">
                                <strong>:</strong>
                            </td>
                            <td align="left" style="width: 75%; height: 25px">
                                <asp:Label ID="lblSubject" runat="server"></asp:Label>
                            </td>
                        </tr>
                      
                        <tr>
                            <td style="width: 10%">
                            </td>
                            <td align="right" style="font-weight: bold; width: 17%; height: 25px">
                                
                           Message</td>
                            <td style="font-weight: bold; width: 2%; height: 25px">
                               :
                            </td>
                            <td align="right" colspan="3" style="width: 90%; padding-left:5px; text-align: left;">
                                <asp:Label ID="lblMessage" runat="server"></asp:Label>
                            </td>
                        </tr>
                         <tr><td colspan="4"></td></tr>
                    </table>
                    &nbsp;
                </td>
            </tr>
            <tr>
                <td align="right" style="text-align: center">
                    <asp:Label ID="lblMsg" runat="server" ForeColor="#C00000"></asp:Label>
                </td>
            </tr>
            <tr>
                <td align="right" style="text-align: center">
                    <asp:HiddenField ID="HiddenField1" runat="server" />
                    &nbsp;
                </td>
            </tr>
        </table>
    </div>
</asp:Content>

