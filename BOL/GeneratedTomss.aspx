<%@ Page Title="" Language="C#" MasterPageFile="~/BOL/Locmaster.master" AutoEventWireup="true"
    CodeFile="GeneratedTomss.aspx.cs" Inherits="BOA_mss" %>

<%@ Register Assembly="AjaxControlToolkit" Namespace="AjaxControlToolkit" TagPrefix="cc1" %>
<asp:Content ID="Content1" ContentPlaceHolderID="ContentPlaceHolder1" runat="Server">  
   <style type="text/css">
        .leftspace
        {
            padding-left: 17px;
        }
        
        .rightspace
        {
            padding-right: 17px;
        }
    </style>
    <style type="text/css">
        .completionList
        {
            border: solid 1px Gray;
            margin: 0px;
            padding: 3px; /*height: 120px;*/
            overflow: auto;
            font-size: 12px;
            background-color: #FFFFFF;
            font-family: Verdana;
        }
        
        .listItem
        {
            color: #191919;
        }
        
        .itemHighlighted
        {
            background-color: #ADD6FF;
        }
        .btn-success
        {
            background: #87bb33;
        }
        .mail-btn .btn-group > .btn + .btn
        {
            margin-left: 0;
        }
        .ajax__calendar_container
        {
            z-index: 1000;
        }
    </style>
    <script src="../assets/js/table2excel.js"></script>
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
						{ "sType": 'string-case', "aTargets": [9] }
                ],
                "aoColumns": [{ "bSortable": false },
                                { "bSortable": false },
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


          function Exportexcel() {
            var temtablem = $('#tblDataTables').clone();
            $(temtablem).find('tr').each(function (i) {
                $(this).find('th:eq(8)').remove();
                $(this).find('td:eq(8)').remove();
                return;
            });
            $(temtablem).table2excel({
            filename: "GeneratedTomss.xls"
        });
     }
    </script> 
      <style type="text/css">
        a[bubbletooltip]:link, a[bubbletooltip]:visited
        {
            text-decoration: none;
            position: relative;
            color: red;
        }
        
        a[bubbletooltip]:before
        {
        }
        
        a[bubbletooltip]:after
        {
            position: absolute;
            content: attr(bubbletooltip);
            color: #FFF;
            text-align: left; /*top: -35px;
             
            left: -26px;*/
            white-space: pre;
            background: #5B5BA3;
            padding: 5px 10px;
            -moz-border-radius: 6px;
            -webkit-border-radius: 6px;
            -khtml-border-radius: 6px;
            border-radius: 6px;
            visibility: hidden;
            min-width: 200px;
        }
        
        a[bubbletooltip]:hover:before, a[bubbletooltip]:hover:after
        {
            visibility: visible;
            -moz-transition: visibility 0s linear .3s;
        }
    </style>
    <div class="content_pane_top">
        <div class="content_pane_top_right">
            <div class="content_pane_mid">
                <div class="content_pane_top_head">
                </div>
                <div class="content_pane_top_status">
                   Bill To C & F
                </div>
                <div class="content_pane_top_sep">
                </div>
            </div>
        </div>
    </div>
    <div class="content_pane_cont" id="contentPane">
        <div class="div_form" style="max-height: 600px;">
            
             <table style="border: 1px solid #CAEEF3; width: 100%;" cellpadding="0" cellspacing="0">
                <tr>
                    <td align="center" colspan="2">
                        <asp:Label ID="lblmsg" runat="server" ForeColor="red" EnableViewState="false"></asp:Label>
                    </td>
                </tr>
                    <tr>
                    <br />
                    <td align="center" colspan="2">
                        <table id="Table1" runat="server" align="center" bgcolor="white" class="" cellpadding="0"
                            cellspacing="0" style="width: 100%; padding-top: 10px">
                            <tr>
                                <td align="center" style="width: 98%; height: 55px;" valign="top" colspan="3">
                                    <table width="95%" class="table_pdp" style="padding-bottom: 2px; padding-top: 2px">
                                        <tr>
                                            <td height="30px" align="center" style="width: 10%; box-shadow: inset 0px 0px 8px #90B6D8;
                                                border: 1px solid #0099CC;">
                                                <asp:ImageButton ID="tbcreate" runat="server" CssClass="button" ImageUrl="~/images/create.gif"
                                                    OnClick="tbcreate_Click" />
                                            </td>
                                            <td height="15px" valign="middle" align="right" style="padding-left: 15px; padding-top: 5px;
                                                width: 14%;">
                                                <asp:DropDownList ID="ddlwarehouse" runat="server" Width="130px">
                                                </asp:DropDownList>
                                            </td>
                                            <td height="16px" valign="middle" align="right" style="padding-left: 15px; padding-top: 5px;
                                                width: 14%;">
                                                <asp:DropDownList ID="ddlmss" runat="server" Width="130px">
                                                </asp:DropDownList>
                                            </td>
                                            <td style="width: 19%;" align="right">
                                                <asp:TextBox ID="txtfromdate" runat="server" Font-Size="10px" Width="115px"></asp:TextBox>
                                                <asp:ImageButton ID="ImageButton1" runat="server" ImageUrl="~/images/Calendar.gif"
                                                    OnClientClick="return false" return="false" />
                                                <cc1:CalendarExtender ID="CalendarExtender21" runat="server" Format="dd/MM/yyyy"
                                                    PopupButtonID="ImageButton1" PopupPosition="BottomLeft" TargetControlID="txtfromdate">
                                                </cc1:CalendarExtender>
                                            </td>
                                            <td style="width: 19%;" align="center">
                                                <asp:TextBox ID="txttodate" runat="server" Font-Size="10px" Width="115px"></asp:TextBox>
                                                <asp:ImageButton ID="ImageButton4" runat="server" ImageUrl="~/images/Calendar.gif"
                                                    OnClientClick="return false" return="false" />
                                                <cc1:CalendarExtender ID="CalendarExtender22" runat="server" Format="dd/MM/yyyy"
                                                    PopupButtonID="ImageButton4" TargetControlID="txttodate" PopupPosition="BottomLeft">
                                                </cc1:CalendarExtender>
                                            </td>
                                            <td align="left" style="width: 24%; padding-right: 20px; padding-top: 4px;" valign="middle">
                                                <asp:ImageButton ID="btnSearch" ValidationGroup="g1" runat="server" ImageUrl="~/images/but_search.gif"
                                                    Text="Search" OnClick="btnSearch_Click" Style="height: 17px" />&nbsp;&nbsp
                                                <asp:ImageButton ID="btnReset" runat="server" ImageUrl="~/images/but_reset.gif" Text="Reset"
                                                    OnClick="btnReset_Click" Style="height: 17px" />
                                            </td>
                                            <td align="left" style="width: 4%; padding-right: 20px; padding-top: 4px;" valign="middle">
                                                 <button id="btCreate21" type="button" value="Create" class="btn btn-sm btn-danger" onclick="Exportexcel();" style="padding: 2px 2px!important;width: 93px;font-size: 11px;color: #fff;background: #009504;">Export to Excel</button>
                                            </td>
                                        </tr>
                                    </table>
                                </td>
                            </tr>
                        </table>
                    </td>
                    <br />
                </tr>
                 <tr>
                    <td colspan="2" align="center">
                        <asp:Repeater ID="StateGrid" runat="server">
                            <HeaderTemplate>
                                <table id="tblDataTables" cellpadding="0" cellspacing="0" class="display format"
                                    style="width: 100%;">
                                    <thead>
                                        <tr>
                                            <th style="width: 30px">
                                                S.No.
                                            </th>
                                            <th style="width: 100px">
                                                Order No.
                                            </th>
                                            <th style="width: 100px">
                                                Date
                                            </th>
                                            <%--<th style="width: 100px">
                                                 Invoice No.
                                            </th>--%>
                                            <th style="width: 100px">
                                                From
                                            </th>
                                            <th style="width: 100px">
                                                To
                                            </th>
                                            <th style="width: 50px">
                                                No. of Items
                                            </th>
                                            <th style="width: 100px">
                                                No. of Quantity
                                            </th>
                                            <th style="width: 100px">
                                                Status
                                            </th>
                                                <th style="width: 100px">
                                                 Invoice No.
                                            </th>
                                            <th align="center" style="width: 100px">
                                                Details
                                            </th>
                                        </tr>
                                    </thead>
                            </HeaderTemplate>
                            <ItemTemplate>
                                <tr >
                                    <td style="width: 30px">
                                        <%# Container.ItemIndex + 1%>
                                    </td>
                                    <td align="left" style="width: 100px">
                                        <asp:Label ID="Label3" runat="server" Text='<%#Eval("PONumber") %>'></asp:Label>
                                    </td>
                                    <td align="left" style="width: 100px">
                                        <asp:Label ID="lblconfirmdate" runat="server" Text='<%# Eval("poGenerateddate","{0:dd/MM/yyyy}")%>'></asp:Label>
                                    </td>
                                  <%--  <td align="left" style="width: 100px">
                                        <asp:Label ID="lblorderdate" runat="server" Text='<%# Eval("POdate","{0:dd/MM/yyyy}")%>'></asp:Label>
                                    </td>--%>
                                    <td align="left" style="width: 100px">
                                        <asp:Label ID="lbltransferfrom" runat="server" Text='<%# Eval("warehousename")%>'></asp:Label>
                                        <asp:Label ID="lblpostatus" runat="server" Visible="false" Text='<%#Eval("postatus") %>'></asp:Label>
                                    </td>
                                    <td align="left" style="width: 100px">
                                        <asp:Label ID="lblrequistioner" runat="server" Text='<%# Eval("branchname")%>'></asp:Label>
                                        <asp:Label ID="lblpoid" runat="server" Visible="false" Text='<%#Eval("poid") %>'></asp:Label>
                                    </td>
                                    <td align="right" style="width: 50px">
                                        <%# Eval("ItemQty")%>
                                    </td>
                                    <td align="right" style="width: 50px">
                                        <asp:Label ID="lblQTY" runat="server" Text='<%# Eval("Qty")%>' Width="40px"></asp:Label>
                                    </td>
                                    <td align="right" style="width: 50px">
                                        <asp:Label ID="lblstatus" runat="server" Text='<%# Eval("Status")%>'></asp:Label>
                                    </td>
                                      <td align="right" style="width: 100px">
                                            <a id="grdAnchor" href="GetMss.aspx?id=<%#Eval("poid") %>" target="_blank" rel="gb_page_center[900,300]">
                                            <asp:Label ID="lblinvoiceno" runat="server" Font-Bold="false" Text="Getinvoice"
                                                ForeColor="Blue"></asp:Label>
                                        </a>
                                       
                                    </td>
                                    <td align="center" style="width: 100px">
                                       <%-- <a href="MDSSWIDetails.aspx?id=' + jsonData[iCount].PID + '" target="_blank" style="text-decoration:none;">Details</a>--%>
                                         <asp:HyperLink ID="hyp" runat="server" NavigateUrl='<%# Eval("poid","GeneratetotoCNFdetails.aspx?id={0}") %>' Text="Details"></asp:HyperLink>
                                        <%--<asp:HyperLink ID="hyp" runat="server" NavigateUrl='<%# Eval("urls") %>' Text="Details"></asp:HyperLink>--%>
                                    </td>
                                </tr>
                            </ItemTemplate>
                            <FooterTemplate>
                                </tbody> </table>
                            </FooterTemplate>
                        </asp:Repeater>
                    </td>
                </tr>
                   </table>
            <br />
        </div>
    </div>
</asp:Content>
