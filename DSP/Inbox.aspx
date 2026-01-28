<%@ Page Title="" Language="C#" MasterPageFile="~/DSP/FRANCHdynamic.master" AutoEventWireup="true" CodeFile="Inbox.aspx.cs" Inherits="FRANCHISEE_Inbox" %>

<asp:Content ID="Content1" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">
    <script language="javascript" type="text/javascript">


        jQuery.fn.dataTableExt.oSort['string-case-asc'] = function (x, y) {
            return ((x < y) ? -1 : ((x > y) ? 1 : 0));
        };

        jQuery.fn.dataTableExt.oSort['string-case-desc'] = function (x, y) {
            return ((x < y) ? 1 : ((x > y) ? -1 : 0));
        };

        $(document).ready(function () {
            hscroll = "useMinHeight";
            $('#tblDataTables').dataTable({
                "bJQueryUI": true,
                "bProcessing": false,
                "sPaginationType": "full_numbers",
                "aaSorting": [[0, 'desc']],
                "aoColumnDefs": [
                            { "sType": 'string-case', "aTargets": [7] }
                ],
                "aoColumns": [

                                    null,
                                     null,
                                     null,
                                     null,
                                     null,
                                     null,





                      { "bSortable": false }

                ]
            });
        });


    </script>
    <div class="content_pane_top">
        <div class="content_pane_top_right">
            <div class="content_pane_mid">
                <div class="content_pane_top_head">
                </div>
                <div class="content_pane_top_status">
                   Inbox
                </div>
                <div class="content_pane_top_sep">
                </div>
            </div>
        </div>
    </div>
    <div class="content_pane_cont" id="contentPane">
        <table style="width: 100%" >
            <%--<tr>
                <td class="tableHeading" style="text-align: left">
                    &nbsp; &nbsp; &nbsp; &nbsp; &nbsp;<strong><span style="color: white">Message Centre:</span></strong>
                </td>
            </tr>--%>
            <tr>
                <td align="center" width="950">
                    <br />
                </td>
            </tr>
            <tr>
                <td align="left" width="950">
                    <asp:ImageButton ID="btnDelete" runat="server" ImageUrl="~/images/but_delete.gif" OnClick="btnDelete_Click"
                         />&nbsp;
                    <asp:ImageButton ID="btnComp" runat="server" 
                        ImageUrl="~/images/but_compose.gif"  OnClick="btnComp_Click"
                        Visible="False" />&nbsp;&nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp;
                    &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp;
                    &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp;
                    &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp;
                    &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp;&nbsp;
                    <asp:Label ID="lblMsg" runat="server" Font-Bold="True" ForeColor="red"></asp:Label>
                </td>
            </tr>
            <tr>
                <td align="center" width="950">
                </td>
            </tr>
            <tr runat = "server" id = "tr1">
                <td >
                    <br />
                    
                                        <asp:Repeater ID="dataGrid1" runat="server" 
                        onitemcommand="dataGrid1_ItemCommand1" >
                                      
                                        <HeaderTemplate>
                                            <table cellpadding="0" cellspacing="0" style="width: 100%;" id="tblDataTables" class="display format">
                                                <thead>
                                                    <tr style="background-color: #E7E7E7">
                                                        <th style="width: 50px; border-right: #CABEFA 1px solid;" align="center">
                                                            Select
                                                        </th>
                                                        <th style="width: 100px; border-right: #CABEFA 1px solid;" align="center">
                                                           S No.
                                                        </th>
                                                        <th style="width: 100px; border-right: #CABEFA 1px solid;" align="center">
                                                            Date
                                                        </th>
                                                        <th style="width: 100px; border-right: #CABEFA 1px solid;" align="center">
                                                           From 
                                                        </th>

                                                          <th style="width: 100px; border-right: #CABEFA 1px solid;" align="center">
                                                          Message Type
                                                        </th>
                                                        <th style="width: 100px; border-right: #CABEFA 1px solid;" align="center">
                                                           MsgSubject
                                                        </th>
                                                        <th style="width: 350px; border-right: #CABEFA 1px solid;" align="center">
                                                            Messsage
                                                        </th>
                                                         <th style="width: 100px; border-right: #CABEFA 1px solid;" align="center">
                                                          Reply
                                                        </th>
                                                    </tr>
                                                </thead>
                                        </HeaderTemplate>
                                        <ItemTemplate>
                                            <tr class="<%= Settings.RepeaterCurrentRowCssClass %> input_noborder">
                                                <td style="width: 50px; border-right: #CABEFA 1px solid;" align="center">
                                                   <asp:CheckBox ID="ch1" runat="server"  />
                                                </td>
                                                <td style="width: 100px; border-right: #CABEFA 1px solid;" align="left">
                                                    <asp:Label ID="lblSerialNo" runat="server" Text='<%# FillSerialNumber()%>'></asp:Label>
                                                     <asp:HiddenField ID="HFmsgID" runat="server" Value='<%# Eval("MsgId") %>' />

                                                      <asp:HiddenField ID="HiddenField1" runat="server" Value='<%# Eval("MsgId") %>' />
                                                </td>
                                                <td align="left" style="width: 350px; border-right: #CABEFA 1px solid; padding-left: 5px;">
                                                    <%# Eval("ReadDate","{0:dd/MM/yyyy}")%>
                                                </td>
                                                <td align="right" style="width: 100px; border-right: #CABEFA 1px solid;">
                                                    <%# Eval("Branchname") %>
                                                   <asp:LinkButton  CommandName="" Text='' runat="server" ></asp:LinkButton>
                                                </td>

                                                <td align="right" style="width: 100px; border-right: #CABEFA 1px solid;">
                                                    <%# Eval("MsgType") %>
                                                   <asp:LinkButton ID="LinkButton2"  CommandName="" Text='' runat="server" ></asp:LinkButton>
                                                </td>
                                                <td align="right" style="width: 100px; border-right: #CABEFA 1px solid;">
                                                    <%# Eval("MsgSubject") %>
                                                </td>
                                                <td align="right" style="width: 100px; border-right: #CABEFA 1px solid;">
                                                     <asp:LinkButton CommandName="Show" Text=' <%# Eval("msg") %>' runat="server"></asp:LinkButton>
                                                    </td>
                                                <td align="left" style="width: 350px; border-right: #CABEFA 1px solid; padding-left: 5px;">
                                                    <asp:LinkButton CommandName="Reply" runat="server" Text="Reply" ></asp:LinkButton>
                                                </td>
                                            </tr>
                                        </ItemTemplate>
                                        <FooterTemplate>
                                          
                                            </table>
                                        </FooterTemplate>
                                    </asp:Repeater>

                </td>
            </tr>
            <tr>
                <td align="center" width="950">
                </td>
            </tr>
            <tr>
                <td width="950">
                    &nbsp;
                </td>
            </tr>
            <tr>
                <td width="100%">
                    &nbsp;
                </td>
            </tr>
        </table>
    </div>
</asp:Content>

