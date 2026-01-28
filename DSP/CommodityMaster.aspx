<%@ Page Title="" Language="C#" MasterPageFile="~/dynamic.master" AutoEventWireup="true"
    CodeFile="CommodityMaster.aspx.cs" Inherits="HO_CommodityMaster" %>

<%@ Register Assembly="AjaxControlToolkit" Namespace="AjaxControlToolkit" TagPrefix="cc1" %>
<asp:Content ID="Content1" ContentPlaceHolderID="ContentPlaceHolder1" runat="Server">
    <script src="../js/jquery-ui-1.10.1.custom.min.js" type="text/javascript"></script>
    <script type="text/javascript" charset="utf-8">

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
                "bProcessing": true,
                "sPaginationType": "full_numbers",
                "aaSorting": [[0, 'asc']],
                "aoColumnDefs": [
						{ "sType": 'string-case', "aTargets": [5] }
					],
                "aoColumns": [

                            
                                 { "bSortable": false },
                                 { "bSortable": false },
                                   { "bSortable": false },
                                 { "bSortable": false },
                                  { "bSortable": false },
                                   { "bSortable": false },
                                      { "bSortable": false },
                                         { "bSortable": false },


                                ]
            });
        });


       
    </script>
    <script type="text/javascript">
        debugger;
        function noapost(which) {
            if (/\'/.test(which)) {
                alert('No apostrophes allowed!')
                $('#<%=txtcommodityname.ClientID%>').val("");
                $("#<%=txtcommodityname.ClientID%>").focus()
                which.focus()
                return false;
            }
        }
    </script>
    <div class="content_pane_top">
        <div class="content_pane_top_right">
            <div class="content_pane_mid">
                <div class="content_pane_top_head">
                </div>
                <div class="content_pane_top_status">
                    Manage GST Slab</div>
                <div class="content_pane_top_sep">
                </div>
            </div>
        </div>
    </div>
    <div class="content_pane_cont" id="contentPane">
        <div style="float: left; margin-left: 10px; margin-top: 10px; width: 100%;">
            <tr>
                <td>
                    <asp:ImageButton ID="btCreate" runat="server" CssClass="button" OnClick="btncreate_Click"
                        Text="Create" ImageUrl="~/images/create.gif"  Visible="false" />
                </td>
            </tr>
        </div>
        <tr>
            <td align="center" style="text-align: center; height: 21px;">
                &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
                &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
                <asp:Label ID="Label1" runat="server" CssClass="lblStatus" Font-Names="Times New Roman"
                    Font-Size="12pt"></asp:Label>
                &nbsp;&nbsp;
            </td>
        </tr>
        <%--<div class="blog">--%>
        <div align="center" id="FIELDSET1" runat="server" style="width: 100%">
            <table class="infoTable" style="width: 70%; border: 1px solid #0099CC; box-shadow: inset 0px 0px 8px #90B6D8;
                border-radius: 10px;" align="center">
                <tr>
                    <td colspan="2" style="border-bottom: #389Bc5 1px solid; height: 17px;" class="tableHeading">
                        Manage GST Slab
                    </td>
                </tr>
                <tr>
                    <td align="right" style="width: 50%">
                        &nbsp;
                    </td>
                    <td style="width: 50%" align="left">
                        &nbsp;&nbsp;
                    </td>
                </tr>
                <tr>
                    <td align="right" style="width: 50%; padding-right: 20px; height: 40px;">
                         Name<span style="color: Red"></span> &nbsp;&nbsp;:
                    </td>
                    <td align="left" style="width: 50%; height: 40px;">
                        <asp:TextBox ID="txtcommodityname" runat="server" onchange="noapost(this.value);" OnTextChanged="txtcommodityname_TextChanged" CssClass="form-text required" ValidationGroup="g1"
                            Width="200px"></asp:TextBox>                                                
                       <%--  <asp:RegularExpressionValidator ID="RegularExpressionValidator1" runat="server" ControlToValidate="txtcommodityname"
                        ValidationExpression="^[a-zA-Z0-9]+$" ErrorMessage="No special character" ForeColor="Red"></asp:RegularExpressionValidator>--%>
                    </td>
                </tr>
                <tr>
                    <td align="right" style="width: 50%; padding-right: 20px; height: 40px;">
                         Slab%<span style="color: Red"></span> &nbsp;&nbsp;:
                    </td>
                   <%-- <td> <asp:dropdownlist ID="ddlslab" runat="server" width="50%">
                          <asp:ListItem Value="0">Exempted</asp:ListItem>
                         <asp:ListItem Value="5">5%</asp:ListItem>
                         <asp:ListItem Value="12">12%</asp:ListItem>
                          <asp:ListItem Value="18">18%</asp:ListItem>
                         <asp:ListItem Value="28">28%</asp:ListItem>

                         </asp:dropdownlist> 

                    </td>--%>
                   
                          <td align="left" style="width: 50%; height: 40px;">
                        <asp:TextBox ID="txtslab" runat="server"  CssClass="form-text required" 
                            Width="200px"></asp:TextBox>  
                    </td>

                </tr>
                <tr>
                    <td align="right" style="width: 50%; padding-right: 20px; height: 40px;">
                        Ratio  <span style="color: Red"></span> &nbsp;&nbsp;:
                    </td>
                  

                         <td align="left" style="width: 50%; height: 40px;">CGST :
                        <asp:TextBox ID="txtcgst" runat="server"  CssClass="form-text required" 
                            Width="50px"></asp:TextBox> %&nbsp
                             SGST :
                    
                     <asp:TextBox ID="txtsgst" runat="server"  CssClass="form-text required" 
                            Width="50px"></asp:TextBox> %
                         
                 <%--  <input type="checkbox" runat="server" id="chkcgst"  value="1" />CGST
                   <input type="checkbox" runat="server" id="chksgst" value="1" />SGST
                    <%--<input type="checkbox" runat="server" id="chkigst" value="1" >IGST<br>--%>
                
                      
                    </td>
                </tr>
                <tr>
                    <td align="right" style="width: 50%; padding-right: 20px; height: 40px;">
                        Description :
                    </td>
                    <td align="left" style="width: 50%; height: 40px;">
                        <asp:TextBox ID="txtdescription" runat="server" TextMode="MultiLine" Width="200px"></asp:TextBox>
                    </td>
                </tr>
                <tr>
                    <td align="right" style="width: 50%; padding-right: 20px; height: 30px;">
                        Status&nbsp;&nbsp;:
                    </td>
                    <td align="left" style="width: 50%; height: 30px;">
                        <asp:RadioButtonList ID="RadioButtonList1" runat="server" RepeatDirection="Horizontal">
                            <asp:ListItem Selected="True" Value="1">Active</asp:ListItem>
                            <asp:ListItem Value="0">Deactive</asp:ListItem>
                        </asp:RadioButtonList>
                    </td>
                </tr>
                <tr>
                    <td align="center" colspan="2" style="height: 21px">
                        &nbsp;
                    </td>
                </tr>
                <tr>
                    <td align="center" colspan="2" style="height: 21px">
                        <asp:ImageButton ID="btnsubmit" runat="server" ImageUrl="~/images/but_submit1.gif"
                            OnClick="btnsubmit_Click" Text="Submit" />&nbsp;
                        <asp:ImageButton ID="btnupdate" runat="server" CssClass="button" ImageUrl="~/images/but_update.gif"
                            OnClick="btnupdate_Click" Text="Update" ValidationGroup="g1" />
                        &nbsp;
                        <asp:ImageButton ID="Button4" runat="server" CausesValidation="False" CssClass="button"
                            ImageUrl="~/images/but_cancel.gif" OnClick="Button4_Click" Text="Cancel" Height="16px" />
                    </td>
                    <%--<td align="center" colspan="2" style="height: 21px">
                    
                </td>--%>
                </tr>
            </table>
            <table align="center">
                <tr>
                    <td>
                        <asp:Label ID="lblStatus" runat="server" EnableViewState="false" Font-Names="Times New Roman"
                            Font-Size="12pt"></asp:Label>
                        &nbsp;&nbsp;
                    </td>
                </tr>
            </table>
        </div>
        <div id="d" style="width: 100%; float: left;">
            <asp:Panel ID="p1" runat="server" ScrollBars="Horizontal" Width="100%">
                <asp:Repeater ID="rptCatalog" runat="server" OnItemCommand="StateGrid_ItemCommand">
                    <HeaderTemplate>
                        <table id="tblDataTables" cellpadding="0" cellspacing="0" class="display format"
                            style="width: 100%;">
                            <thead>
                                <tr>
                                    <th style="width: 5%">
                                        S.No.
                                    </th>
                                   <%-- <th style="width: 10%">
                                        Commodity ID
                                    </th>--%>
                                    <th style="width: 20%">
                                         Name
                                    </th>
                                     <th style="width: 10%">
                                        Slabrate
                                    </th>
                                     <th style="width: 10%">
                                        CGST
                                    </th>
                                     <th style="width: 10%">
                                       SGST
                                    </th>
                                    <th style="width: 20%">
                                        Description.
                                    </th>
                                    <th style="width: 10%">
                                        Status
                                    </th>
                                    <th style="width: 25%">
                                        Option
                                    </th>
                                </tr>
                            </thead>
                    </HeaderTemplate>
                    <ItemTemplate>
                        <tr class="odd">
                            <td style="width: 5%">
                                <%# Container.ItemIndex + 1 %>
                            </td>
                            <%--<td style="width: 10%">
                                <%# Eval("comoid")%>
                            </td>--%>
                            <td style="width: 20%">
                                <%# Eval("CommodityName")%>
                            </td>
                             <td style="width: 10%">
                                <%# Eval("slabrate")%>
                            </td>
                             <td style="width: 10%">
                                <%# Eval("ccgst")%>
                            </td>
                             <td style="width: 10%">
                                <%# Eval("ssgst")%>
                            </td>
                            <td style="width: 20%">
                                <%# Eval("CDescription")%>
                            </td>
                            <td style="width: 10%">
                                <%# Eval("status")%>
                            </td>
                            <td style="width: 25%">
                                <asp:LinkButton ID="Ed1" runat="server" CommandArgument='<%# Eval("CoMoID") %>' CommandName="Edit"
                                    Text="Edit" />|
                                <asp:LinkButton ID="DE1" runat="server" CommandArgument='<%# Eval("CoMoID") %>' CommandName="Deactivate"
                                    Text="Deactivate" OnClientClick="return confirm('Are you sure you want to deactivate this record?');" />
                                <asp:LinkButton ID="A1" runat="server" CommandArgument='<%# Eval("CoMoID") %>' CommandName="Activate"
                                    Text="Activate" OnClientClick="return confirm('Are you sure you want to Activate this record?');" />
                            </td>
                        </tr>
                    </ItemTemplate>
                    <FooterTemplate>
                        </tbody> </table>
                    </FooterTemplate>
                </asp:Repeater>
            </asp:Panel>
        </div>
    </div>
    </div>
</asp:Content>
