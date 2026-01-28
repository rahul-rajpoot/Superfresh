<%@ Page Title="" Language="C#" MasterPageFile="~/CNF/CNFdynamic.master" AutoEventWireup="true" CodeFile="SentMail.aspx.cs" Inherits="CNF_SentMail" %>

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
                              { "sType": 'string-case', "aTargets": [6] }
                  ],
                  "aoColumns": [

                                      null,
                                       null,
                                       null,
                                       null,
                                       null,
                                       null,
                                       null,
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
                    Sent Message :
                </div>
                <div class="content_pane_top_sep">
                </div>
            </div>
        </div>
    </div>
    <div class="content_pane_cont" id="contentPane">
        <table id="TABLE1" align="center" class="" style="width: 100%">
            <tr>
                <td align="right" style="text-align: left; padding-top: 10px; padding-left: 10px;">
                    <asp:ImageButton ID="btnDelete" runat="server" CssClass="button" OnClick="btnDelete_Click"
                        Text="Delete" ImageUrl="~/images/but_delete.gif" />&nbsp;
                    <asp:ImageButton ID="btnComp" runat="server" ImageUrl="~/images/but_compose.gif"
                        OnClick="btnComp_Click" Text="Compose" Visible="False" />&nbsp;
                    <asp:ImageButton ID="Button1" runat="server" ImageUrl="~/images/but_inbox.gif" OnClick="Button1_Click"
                        Text="Inbox" Visible="False" />
                    &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp;
                    &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp;
                    &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp;&nbsp;
                    <asp:Label ID="lblMsg" runat="server" ForeColor="red" Font-Bold="True"></asp:Label>
                </td>
            </tr>
            <tr>
                <td align="right" style="text-align: center; height: 8px;">
                </td>
            </tr>
            <tr runat="server" id="tr1">
                <td  width="100%" >
                    <asp:Repeater ID="dataGrid1" runat="server" 
                        OnItemCommand="dataGrid1_ItemCommand1">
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
                                        <th style="width: 150px; border-right: #CABEFA 1px solid;" align="center">
                                            Date
                                        </th>
                                        <th style="width: 250px; border-right: #CABEFA 1px solid;" align="center">
                                            Status
                                        </th>
                                        <th style="width: 200px; border-right: #CABEFA 1px solid;" align="center">
                                            To
                                        </th>

                                        <th style="width: 200px; border-right: #CABEFA 1px solid;" align="center">
                                            Message Type
                                        </th>
                                        <th style="width: 250px; border-right: #CABEFA 1px solid;" align="center">
                                            MsgSubject
                                        </th>
                                     <%--   <th style="border-right: #CABEFA 1px solid;" align="center">
                                            Reply
                                        </th>--%>
                                    </tr>
                                </thead>
                        </HeaderTemplate>
                        <ItemTemplate>
                            <tr class="<%= Settings.RepeaterCurrentRowCssClass %> input_noborder">
                                <td style="width: 50px; border-right: #CABEFA 1px solid;" align="center">
                                    <asp:CheckBox ID="ch1" runat="server" />
                                </td>
                                <td style="width: 100px; border-right: #CABEFA 1px solid;" align="left">
                                    <asp:Label ID="lblSerialNo" runat="server" Text='<%# FillSerialNumber()%>'></asp:Label>
                                    <asp:HiddenField ID="HFmsgID" runat="server" Value='<%# Eval("MsgID") %>' />

                                     <asp:HiddenField ID="HiddenField1" runat="server" Value='<%# Eval("MsgID") %>' />
                                </td>
                                <td align="left" style="width: 150px; border-right: #CABEFA 1px solid; padding-left: 5px;">
                                    <%# Eval("SendDate", "{0:dd/MM/yyyy}")%>
                                </td>
                                <td align="right" style="width: 200px; border-right: #CABEFA 1px solid;">
                                     <%# Eval("Status") %>
                                    <asp:LinkButton ID="LinkButton4" CommandName="" Text=''
                                        runat="server"></asp:LinkButton>
                                <td align="right" style="width: 200px; border-right: #CABEFA 1px solid;">
                                    <asp:LinkButton ID="LinkButton1" CommandName="Show" Text='<%# Eval("Branchname") %>'
                                        runat="server"></asp:LinkButton>
                                </td>
                                 <td align="right" style="width: 200px; border-right: #CABEFA 1px solid;">
                                     <%# Eval("MsgType") %>
                                    <asp:LinkButton ID="LinkButton3" CommandName="" Text=''
                                        runat="server"></asp:LinkButton>
                                </td>

                                <td align="right" style="width: 250px; border-right: #CABEFA 1px solid;">
                                    <%# Eval("MsgSubject") %>
                                    <asp:LinkButton ID="LinkButton2" CommandName="" Text=''
                                        runat="server"></asp:LinkButton>
                                </td>
                               <%-- <td align="left" style="border-right: #CABEFA 1px solid; padding-left: 5px;">
                                    <asp:LinkButton ID="LinkButton3" CommandName="Reply" runat="server" Text="Reply"></asp:LinkButton>
                                </td>--%>
                            </tr>
                        </ItemTemplate>
                        <FooterTemplate>
                            </table>
                        </FooterTemplate>
                    </asp:Repeater>
                </td>
            </tr>
            <tr>
                <td align="right" style="text-align: center">
                    &nbsp;
                </td>
            </tr>
        </table>
    </div>
</asp:Content>

