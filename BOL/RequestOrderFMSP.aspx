<%@ Page Title="" Language="C#" MasterPageFile="~/BOL/Locmaster.master" AutoEventWireup="true" CodeFile="RequestOrderFMSP.aspx.cs" Inherits="LOC_RequestOrderFMSP" %>


<%@ Register Assembly="AjaxControlToolkit" Namespace="AjaxControlToolkit" TagPrefix="cc1" %>
<asp:Content ID="Content1" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">
        <script type="text/javascript" src="http://ajax.googleapis.com/ajax/libs/jqueryui/1.8.1/jquery-ui.min.js">

        </script>
    <script type="text/javascript">
        function selectAll(involker) {
            var inputElements = document.getElementsByTagName('input');
            for (var i = 0; i < inputElements.length; i++) {
                var myElement = inputElements[i];
                if (myElement.type === "checkbox") {
                    myElement.checked = involker.checked;
                }
            }
        }
    </script>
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
                "aoColumns": [

							 { "bSortable": false },
                                { "bSortable": false },
                                 { "bSortable": false },
                                 { "bSortable": false },
                                { "bSortable": false },
                                 { "bSortable": false },
                                { "bSortable": false },
                                 { "bSortable": false },

                                { "bSortable": false }
                ]
            });
        });

    </script>
    <style type="text/css">
        .completionList {
            border: solid 1px Gray;
            margin: 0px;
            padding: 3px;
            height: 120px;
            overflow: auto;
            font-size: 10px;
            background-color: #FFFFFF;
            font-family: Calibri;
        }

        .listItem {
            color: #191919;
        }

        .itemHighlighted {
            background-color: #ADD6FF;
        }

        .ajax__calendar_container {
            z-index: 1000;
        }
    </style>
    <div class="content_pane_top">
        <div class="content_pane_top_right">
            <div class="content_pane_mid">
                <div class="content_pane_top_head">
                </div>
                <div class="content_pane_top_status">
                    Stock Point RO List                </div>
                <div class="content_pane_top_sep">
                </div>
            </div>
        </div>
    </div>
    <div class="content_pane_cont" id="contentPane">
        <div align="center" style="width: 100%">
            <table border="0" cellpadding="0" cellspacing="0" width="100%" style="font-size: 11px;">
                <tr>
                    <td align="center" style="height: 25px;">
                        <asp:UpdateProgress ID="UpdateProgress1" runat="server" AssociatedUpdatePanelID="UpdatePanel1">
                            <ProgressTemplate>
                                <img src="../image/progress new.gif" />
                            </ProgressTemplate>
                        </asp:UpdateProgress>
                    </td>
                </tr>
                <tr>
                    <td align="center">
                        <asp:UpdatePanel ID="UpdatePanel1" runat="server">
                            <ContentTemplate>
                                <table border="0" cellpadding="0" cellspacing="0" width="100%" style="text-align: center;">
                                    <tr>
                                        <td align="center">
                                            <table id="Table3" runat="server" class="table_pdp" style="width: 95%;">
                                                <tr style="height: 35px;">
                                                    <td style="border: 1px solid #389Bc5; width: 10%;" align="center">
                                                        <span id="Span1" style="font-weight: bold; vertical-align: middle;">Filter Criteria</span>
                                                    </td>                                                   
                                                    <td align="center" id="tdshow" runat="server" visible="true" style="width: 15%">
                                                        <asp:DropDownList ID="ddlDSP" runat="server" Width="200px" Font-Size="11px">
                                                        </asp:DropDownList>
                                                    </td>
                                                     <td align="center" id="td1" runat="server" visible="true" style="width: 15%">
                                                         <asp:TextBox ID="txtfromdate" runat="server" Width="150px"></asp:TextBox>&nbsp;<asp:ImageButton
                                                                        ID="ImageButton3" runat="server" ImageUrl="~/images/Calendar.gif" OnClientClick="return false"
                                                                        return="false" />
                                                                    <cc1:CalendarExtender ID="tctfromextender" TargetControlID="txtfromdate" Format="dd/MM/yyyy"
                                                                        runat="server" PopupButtonID="ImageButton3" PopupPosition="BottomLeft">
                                                                    </cc1:CalendarExtender>
                                                    </td>
                                                     <td align="center" id="td2" runat="server" visible="true" style="width: 15%">
                                                      <asp:TextBox ID="txttodate" runat="server" Width="150px"></asp:TextBox>
                                                                    <asp:ImageButton ID="imagebutton7" runat="server" ImageUrl="~/images/Calendar.gif"
                                                                        OnClientClick="return false" return="false" />
                                                                    <cc1:CalendarExtender ID="txttoextender" runat="server" Format="dd/MM/yyyy" TargetControlID="txttodate"
                                                                        PopupButtonID="imagebutton7">
                                                                    </cc1:CalendarExtender>
                                                    </td>
                                                    <td align="center" style="padding-right: 15px; width: 10%;">
                                                        <span id="Span2" style="font-weight: bold; vertical-align: middle;">
                                                            <asp:ImageButton ID="searchbt" runat="server" ImageUrl="~/images/but_search.gif"
                                                                OnClick="searchbt_Click" />
                                                            &nbsp;<asp:ImageButton ID="Button1" runat="server"  CssClass="button" ImageUrl="~/images/but_reset.gif"
                                                            OnClick="Button1_onclick" />
                                                        </span>
                                                    </td>
                                                    <td align="center" style="padding-right: 15px; width: 10%;">
                                                        <span id="Span3" style="font-weight: bold; vertical-align: middle;">
                                                            <asp:ImageButton ID="imageexcel" Style="margin-left: 50px;" runat="server" ImageUrl="~/images/Excel-32-d.gif"
                                                                ToolTip="Export To Excel" OnClick="imageexcel_Click" /></span>
                                                    </td>
                                                </tr>
                                            </table>
                                     
                                            <br />
                                        </td>
                                    </tr>
                        
                                    <tr>
                                                    <td align="center">
                                                        &nbsp;<asp:Label ID="lblMsg" Font-Size="12px" runat="server" ForeColor="#C00000"
                                                            EnableViewState="false"></asp:Label>
                                                    </td>
                                                </tr>
                                    <tr>
                                     <td style="height: 30px;">
                                                        <table id="Table2" runat="server" style="width: 100%;">
                                                            <tr>
                                                                <td align="center">
                                                                    <asp:Repeater ID="repeter1" runat="server">
                                                                        <HeaderTemplate>
                                                                             <table id="tblDataTables" cellpadding="0" cellspacing="0" class="display format"
                                                            style="width: 100%;">
                                                                                <thead>
                                                                                    <tr>
                                                                                        <th style="width: 30px">
                                                                                            S.No.
                                                                                        </th>
                                                                                        <th style="width: 100px">
                                                                                            RO No.
                                                                                        </th>
                                                                                        <th style="width: 100px">
                                                                                            RO Date
                                                                                        </th>
                                                                                        <th style="width: 100px">
                                                                                            Expected Date
                                                                                        </th>
                                                                                         <th style="width: 100px">
                                                                                            Request By
                                                                                        </th>
                                                                                        <th style="width: 100px">
                                                                                            From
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
                                                                                        <asp:Label ID="lblorderdate" runat="server" Text='<%# Eval("poGeneratedDate","{0:dd/MM/yyyy}")%>'></asp:Label>
                                                                                   
                                                                                </td>
                                                                                <td align="left" style="width: 100px">
                                                                                 <asp:Label ID="lblconfirmdate" runat="server" Text='<%# Eval("PODate","{0:dd/MM/yyyy}")%>'></asp:Label>
                                                                                </td>
                                                                                 <td align="left" style="width: 100px">
                                                                                    <asp:Label ID="lblrequistioner" runat="server" Text='<%# Eval("ToName")%>'></asp:Label>
                                                                                    <asp:Label ID="lblpoid" runat="server" Visible="false" Text='<%#Eval("poid") %>'></asp:Label>
                                                                                </td>
                                                                                <td align="left" style="width: 100px">
                                                                                    <asp:Label ID="lbltransferfrom" runat="server" Text='<%# Eval("FROMName")%>'></asp:Label>
                                                                                    
                                                                                </td>
                                                                               
                                                                                <td align="right" style="width: 50px">
                                                                                      <asp:Label ID="Label16" runat="server" Text='<%# Eval("TotalItems")%>' Width="40px"></asp:Label>
                                                                                    
                                                                                </td>
                                                                                <td align="right" style="width: 50px">
                                                                                    <asp:Label ID="lblQTY" runat="server" Text='<%# Eval("TotalQty")%>' Width="40px"></asp:Label>
                                                                                </td>
                                                                                <td align="right" style="width: 50px">
                                                                                    <asp:Label ID="lblstatus" runat="server" Text='<%# Eval("StatusText")%>'></asp:Label>
                                                                                </td>
                                                                                <td align="center" style="width: 100px">
                                                                                    <asp:HyperLink ID="hyp" runat="server" NavigateUrl='<%# Eval("POID","MSSWITDSPDetails.aspx?id={0}") %>'
                                                                                        Text="Details"></asp:HyperLink>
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
                                      
                            </ContentTemplate>
                        </asp:UpdatePanel>
                    </td>
                </tr>
            </table>
        </div>
    </div>
</asp:Content>

