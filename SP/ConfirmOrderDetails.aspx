<%@ Page Title="" Language="C#" MasterPageFile="~/SP/dynamicBF.master" AutoEventWireup="true"
    CodeFile="ConfirmOrderDetails.aspx.cs" Inherits="SP_ConfirmOrderDetails" %>

<asp:Content ID="Content1" ContentPlaceHolderID="ContentPlaceHolder1" runat="Server">
    <div class="content_pane_top">
        <div class="content_pane_top_right">
            <div class="content_pane_mid">
                <div class="content_pane_top_head">
                </div>
                <div class="content_pane_top_status">
                    &nbsp;&nbsp;<strong>Pending Order Details :</strong>
                </div>
            </div>
        </div>
    </div>
    <div class="content_pane_cont" id="contentPane">
        <div class="div_form" style="max-height: 600px; text-align: center">
            <table width="100%" cellpadding="0" cellspacing="0">
                <tr>
                    <td align="center">
                        <table style="border: 1px solid #CAEEF3; width: 80%;" cellpadding="0" cellspacing="0">
                            <tr>
                                <td align="left" style="height: 27px; font-weight: bold; padding-left: 50px;">
                                    <asp:Label ID="lblhead" runat="server"></asp:Label>
                                </td>
                            </tr>
                            <tr>
                                <td align="center" style="padding-bottom: 10px;">
                                    <table id="tabdetails" runat="server" width="100%" cellpadding="0" cellspacing="0">
                                        <tr>
                                            <td align="left" style="height: 20px; padding-left: 25px; width: 25%;">
                                                <strong>User ID/ Unique ID :</strong>
                                            </td>
                                            <td align="left" style="height: 5px; width: 25%;">
                                                &nbsp;&nbsp;
                                                <asp:Label ID="lbluserid" runat="server" Text="Label"></asp:Label>
                                            </td>
                                            <td align="center" style="height: 5px; width: 25%;">
                                                <strong>Name&nbsp; :</strong>
                                            </td>
                                            <td align="left" style="height: 5px; width: 25%;">
                                                &nbsp;
                                                <asp:Label ID="lblname" runat="server" Text="Label"></asp:Label>
                                            </td>
                                        </tr>
                                        <tr id="Tr1" runat="server" visible="true">
                                            <td align="left" style="padding-left: 25px;">
                                                <strong>Amount :</strong>
                                            </td>
                                            <td align="left">
                                                &nbsp;
                                                <asp:Label ID="lblamount" runat="server"></asp:Label>
                                            </td>
                                            <td align="center" style="height: 20px;">
                                                <strong>Order No. :</strong>
                                            </td>
                                            <td align="left" style="height: 5px;">
                                                &nbsp;
                                                <asp:Label ID="lblorderno" runat="server" Text="Label"></asp:Label>
                                            </td>
                                        </tr>
                                        <tr>
                                            <td align="left" style="height: 5px; padding-left: 25px;">
                                                <strong>BV :</strong>
                                            </td>
                                            <td align="left" style="height: 20px;">
                                                &nbsp;
                                                <asp:Label ID="lblBV" runat="server" Text="Label"></asp:Label>
                                            </td>
                                            <td align="center" style="height: 5px;">
                                                <strong>Order Date :</strong>
                                            </td>
                                            <td align="left" style="height: 5px;">
                                                &nbsp;
                                                <asp:Label ID="lblorderdate" runat="server" Text="lblorderdate"></asp:Label>
                                            </td>
                                        </tr>
                                        <tr>
                                            <td align="left" style="height: 20px; padding-left: 25px;">
                                                <strong>Payment Mode :</strong>
                                            </td>
                                            <td align="left" style="height: 5px;">
                                                &nbsp;
                                                <asp:Label ID="lblpaymentmode" runat="server"></asp:Label>
                                            </td>
                                            <td align="center" style="height: 5px;">
                                                <strong>Total Quantity :</strong>
                                            </td>
                                            <td align="left" style="height: 5px;">
                                                &nbsp;
                                                <asp:Label ID="lblqty" runat="server" Text="Label"></asp:Label>
                                            </td>
                                        </tr>
                                        <tr id="trmobile" runat="server" visible="true">
                                            <td align="left" style="height: 20px; padding-left: 25px;">
                                                <strong>Bank Name :</strong>
                                            </td>
                                            <td align="left" style="height: 5px;">
                                                &nbsp;
                                                <asp:Label ID="lblbankname" runat="server" Text="Label"></asp:Label>
                                            </td>
                                            <td align="center" style="height: 5px;">
                                                <strong>Payment Date :</strong>
                                            </td>
                                            <td align="left" style="height: 5px;">
                                                &nbsp;
                                                <asp:Label ID="lblpaymentdate" runat="server" Text="Label"></asp:Label>
                                            </td>
                                        </tr>
                                        <tr id="tr2" runat="server" visible="true">
                                            <td align="left" style="height: 20px; padding-left: 25px;">
                                                <strong>Remark :</strong>
                                            </td>
                                            <td align="left" style="height: 5px;">
                                                &nbsp;
                                                <asp:Label ID="lblremark" runat="server" Text="Label"></asp:Label>
                                            </td>
                                            <td align="center" style="height: 5px;">
                                                <strong>Reference No. :</strong>
                                            </td>
                                            <td align="left" style="height: 5px;">
                                                &nbsp;
                                                <asp:Label ID="lblrefno" runat="server" Text="Label"></asp:Label>
                                            </td>
                                        </tr>
                                    </table>
                                </td>
                            </tr>
                            <tr>
                                <td align="center">
                                    <br />
                                    <asp:Label ID="lblmsg" runat="server"></asp:Label>
                                    <br />
                                </td>
                            </tr>
                            <tr>
                                <td align="center">
                                    <asp:GridView ID="gvLastTransaction" runat="server" AutoGenerateColumns="False" Width="100%"
                                        EmptyDataText="Oops No Record Found !!" AllowSorting="True" ShowFooter="True">
                                        <Columns>
                                            <asp:TemplateField HeaderText="#" HeaderStyle-HorizontalAlign="Left">
                                                <HeaderStyle HorizontalAlign="Left" CssClass="leftspace" />
                                                <ItemStyle HorizontalAlign="Left" CssClass="leftspace" />
                                                <ItemTemplate>
                                                    <asp:Label ID="Label1" runat="server" Text="<%# Container.DataItemIndex+1 %>"></asp:Label>
                                                </ItemTemplate>
                                            </asp:TemplateField>
                                            <asp:TemplateField HeaderText="Category" HeaderStyle-HorizontalAlign="Left">
                                                <HeaderStyle HorizontalAlign="Left" CssClass="leftspace" />
                                                <ItemStyle HorizontalAlign="Left" CssClass="leftspace" />
                                                <ItemTemplate>
                                                    <asp:Label ID="lblorderno" runat="server" Text='<%#Eval("categoryname")%>'></asp:Label>
                                                    <asp:Label ID="lblmpoid" runat="server" Visible="false" Text='<%#Eval("mpoid")%>'></asp:Label>
                                                </ItemTemplate>
                                            </asp:TemplateField>
                                            <asp:TemplateField HeaderText="Product Name" HeaderStyle-HorizontalAlign="Left">
                                                <HeaderStyle HorizontalAlign="Left" CssClass="leftspace" />
                                                <ItemStyle HorizontalAlign="Left" CssClass="leftspace" />
                                                <ItemTemplate>
                                                    <asp:Label ID="lblpname" runat="server" Font-Bold="false" Text='<%#Eval("pname")%>'
                                                        ForeColor="Blue"></asp:Label>
                                                </ItemTemplate>
                                            </asp:TemplateField>
                                            <asp:TemplateField HeaderText="MRP" HeaderStyle-HorizontalAlign="Left">
                                                <HeaderStyle HorizontalAlign="Left" CssClass="leftspace" />
                                                <ItemStyle HorizontalAlign="Left" CssClass="leftspace" />
                                                <ItemTemplate>
                                                    <asp:Label ID="lblmrp" runat="server" Font-Bold="false" Text='<%#Eval("mrp","{0:f}")%>'
                                                        ForeColor="Blue"></asp:Label>
                                                </ItemTemplate>
                                            </asp:TemplateField>
                                            <asp:TemplateField HeaderText="Quantity" HeaderStyle-HorizontalAlign="Left">
                                                <HeaderStyle HorizontalAlign="Left" CssClass="leftspace" />
                                                <ItemStyle HorizontalAlign="Left" CssClass="leftspace" />
                                                <ItemTemplate>
                                                    <asp:Label ID="lblqty" runat="server" Text='<%# Eval("quantity") %>'></asp:Label>
                                                </ItemTemplate>
                                            </asp:TemplateField>
                                            <asp:TemplateField HeaderText="Total Amount" HeaderStyle-HorizontalAlign="Left">
                                                <HeaderStyle HorizontalAlign="Left" CssClass="leftspace" />
                                                <ItemStyle HorizontalAlign="Left" CssClass="leftspace" />
                                                <ItemTemplate>
                                                    <asp:Label ID="lblamt" runat="server" Text='<%# Eval("totalamount","{0:f}") %>'></asp:Label>
                                                </ItemTemplate>
                                            </asp:TemplateField>
                                            <asp:TemplateField HeaderText="BV" HeaderStyle-HorizontalAlign="Right">
                                                <HeaderStyle HorizontalAlign="Right" CssClass="leftspace" />
                                                <ItemStyle HorizontalAlign="Right" CssClass="leftspace" />
                                                <ItemTemplate>
                                                    <asp:Label ID="lbltotalbv" runat="server" Text='<%# Eval("totalbv","{0:f}") %>' />
                                                </ItemTemplate>
                                            </asp:TemplateField>
                                        </Columns>
                                        <HeaderStyle BackColor="#CAEEF3" />
                                        <RowStyle BackColor="" />
                                        <AlternatingRowStyle />
                                    </asp:GridView>
                                </td>
                            </tr>
                        </table>
                    </td>
                </tr>
                <tr>
                    <td align="center">
                        <table width="100%" style="border-bottom: 1px solid;">
                            <tr>
                                <td align="center" style="width: 45%;">
                                    <table width="80%" style="border: 0px solid #389Bc5; height: 150px;" cellspacing="0"
                                        cellpadding="0">
                                        <tr>
                                            <td style="border-top: 1px solid #389Bc5; border-right: 0px solid #389Bc5; border-bottom: 1px solid #389Bc5;
                                                border-left: 1px solid #389Bc5; text-align: center; height: 35px;">
                                                <strong>Status</strong> <span style="color: #CC3300">*</span> :
                                                <asp:DropDownList ID="ddlstatus" runat="server" Width="130px">
                                                    <asp:ListItem Value="-Select Status-"></asp:ListItem>
                                                    <asp:ListItem Value="1">Confirm</asp:ListItem>
                                                    <asp:ListItem Value="2">Reject</asp:ListItem>
                                                </asp:DropDownList>
                                            </td>
                                            <td style="border-top: 1px solid #389Bc5; border-right: 0px solid #389Bc5; border-bottom: 1px solid #389Bc5;
                                                border-left: 1px solid #389Bc5; text-align: center;" rowspan="2">
                                                <strong>Remarks</strong><span style="color: #CC3300">*</span> :
                                            </td>
                                            <td style="border: 1px solid #389Bc5; text-align: center;" rowspan="2">
                                                &nbsp;<asp:TextBox ID="txtAWB" runat="server" Height="59px" TextMode="MultiLine"
                                                    Style="resize: none" Width="183px"></asp:TextBox>
                                            </td>
                                        </tr>
                                        <tr>
                                            <td style="border-right: 0px solid #389Bc5; border-bottom: 1px solid #389Bc5; border-left: 1px solid #389Bc5;
                                                text-align: center; height: 34px;">
                                                <asp:ImageButton ID="btnsubmit" runat="server" ImageUrl="images/but_submit.gif" OnClientClick="return valid()"
                                                    Text="Submit" Style="height: 17px" OnClick="btnsubmit_Click" />
                                                &nbsp;&nbsp;
                                                <asp:ImageButton ID="btncancel" runat="server" ImageUrl="images/but_cancel.gif" OnClientClick="return valid()"
                                                    Text="Submit" Style="height: 17px" />
                                                &nbsp;&nbsp;
                                                <%--  <asp:ImageButton ID="btnreset" runat="server" ImageUrl="images/buts_reset.gif" OnClientClick="return valid()"
                                                    Text="Submit" Style="height: 17px" />
                                                &nbsp;--%>
                                            </td>
                                        </tr>
                                    </table>
                                </td>
                            </tr>
                        </table>
                    </td>
                </tr>
            </table>
            <br />
        </div>
    </div>
</asp:Content>
