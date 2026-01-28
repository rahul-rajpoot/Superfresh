<%@ Page Title="" Language="C#" MasterPageFile="~/BOL/Locmaster.master" AutoEventWireup="true" CodeFile="Logistics.aspx.cs" Inherits="HO_Logistics" %>

<%@ Register Assembly="AjaxControlToolkit" Namespace="AjaxControlToolkit" TagPrefix="cc1" %>
<asp:Content ID="Content1" ContentPlaceHolderID="ContentPlaceHolder1" runat="Server">
    <style type="text/css">
        .completionList
        {
            border: solid 1px Gray;
            margin: 0px;
            padding: 3px;
            height: 120px;
            overflow: auto;
            font-size: 10px;
            background-color: #FFFFFF;
            font-family: Calibri;
        }
        
        .listItem
        {
            color: #191919;
        }
        
        .itemHighlighted
        {
            background-color: #ADD6FF;
        }
          .ajax__calendar_container
        {
            z-index: 1000;
        }
    </style>
    <script type="text/javascript" charset="utf-8">
        jQuery.fn.dataTableExt.oSort['string-case-asc'] = function (x, y) {
            return ((x < y) ? -1 : ((x > y) ? 1 : 0));
        };

        jQuery.fn.dataTableExt.oSort['string-case-desc'] = function (x, y) {
            return ((x < y) ? 1 : ((x > y) ? -1 : 0));
        };

        $(document).ready(function () {

            table();

            var prm = Sys.WebForms.PageRequestManager.getInstance();

            prm.add_endRequest(function () {
                // re-bind your jQuery events here

                table();
            });


            function table() {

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
                                    null,
                                    null,
                                    null,
                                     null,
                                    null,
                                    null,
                                     null,
                                     null,
                                     null,

                                    { "bSortable": false }
                    ]
                });
            }
           
        });

    

    </script>
    <style>
        .ajax__calendar_container
        {
            z-index: 1000;
        }
    </style>
    <script type="text/javascript">
        function SetContextKeymul() {
            $find('<%=AutoCompleteExtender1.ClientID%>').set_contextKey($get("<%=ddlcnf.ClientID %>").value);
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
                    Logistics
                </div>
                <div class="content_pane_top_sep">
                </div>
            </div>
        </div>
    </div>
     <asp:UpdatePanel ID="UpdatePanel1" runat="server">
                                <ContentTemplate>
    <div class="content_pane_cont" id="contentPane">
        <div class="div_form">
            <div id="divPageContent" align="center" runat="server">
                <table width="100%">
                    <tr>
                        <td align="center" style="padding: 20px 0 30px 0; ">
                            
                           <table class="table_pdp" style="padding-bottom: 2px; padding-top: 2px; width:100%">
                                                        <tr>
                                                            <td align="center" class="table_pdp" rowspan="2" style="width: 5%;">
                                                                Filter:
                                                            </td>
                                                            <td height="30px" align="left" style="  width: 15%;">
                                                                <asp:DropDownList ID="ddlcnf" runat="server" AutoPostBack="true" Width="200px"
                                                                    OnSelectedIndexChanged="ddlpdpsell_SelectedIndexChanged">
                                                                </asp:DropDownList>
                                                            </td>
                                                             
                                                            <td height="30px" align="left" style=" width: 5%;">
                                                              
                                                            </td>
                                                          
                                                            
                                                            <td align="left" style="width: 10%;">
                                                                <asp:DropDownList ID="ddlFanchisee" runat="server" AutoPostBack="true" Width="150px"
                                                                    OnSelectedIndexChanged="ddlFanchisee_SelectedIndexChanged">
                                                                </asp:DropDownList>
                                                            </td>
                                                             
                                                            <td align="left" style="width: 5%;">
                                                               
                                                            </td>
                                                              <td align="left" style="width: 10%;">
                                                                <asp:DropDownList ID="ddlStockPoint" runat="server" Width="80%">
                                                                </asp:DropDownList>
                                                            </td>
                                                             
                                                            <td align="center"   style="width: 5%;">
                                                                <asp:ImageButton ID="ImageButton1" runat="server" ImageUrl="~/images/but_search.gif"
                                                                    OnClick="ImageButton1_Click" Width="55px" />
                                                            </td>
                                                           
                                                            <td align="center"   style="width: 5%;" rowspan="2">
                                                                  <asp:ImageButton ID="imgexcel" runat="server" Style="margin-left: 50px;" ToolTip="Export To Excel" OnClick="imageexcel_Click" ImageUrl="~/images/Excel-32-d.gif" />
                                                            </td>
                                                           
                                                        </tr>
                                                         <tr>
                                                            
                                                            <td height="30px" align="left" style="padding-left: 1px; ">
                                                                <asp:TextBox ID="txtponumber" runat="server" Font-Size="11px" Width="75%" onchange="SetContextKey()"
                                                                    onkeyup="SetContextKeymul()" Style="text-transform: uppercase;" placeholder="Type Po Number"></asp:TextBox>
                                                                <cc1:AutoCompleteExtender ID="AutoCompleteExtender1" runat="server" TargetControlID="txtponumber"
                                                                    MinimumPrefixLength="1" EnableCaching="true" CompletionSetCount="10" CompletionInterval="1000"
                                                                    UseContextKey="true" ServiceMethod="getponumberlist" CompletionListCssClass="completionList"
                                                                    CompletionListHighlightedItemCssClass="itemHighlighted" CompletionListItemCssClass="listItem">
                                                                </cc1:AutoCompleteExtender>  
                                                                

                                                                <asp:DropDownList Visible="false" ID="ddlstatus" runat="server" Width="200px">
                                                                </asp:DropDownList>
                                                            </td>
                                                            <td align="right" style="width: 5%;">
                                                                From:&nbsp;
                                                            </td>
                                                            <td height="30px" align="left" style=" width: 10%;">
                                                                  <asp:TextBox ID="txtfromdate" runat="server" Width="75%"></asp:TextBox>&nbsp;<asp:ImageButton
                                                                    ID="ImageButton3" runat="server" ImageUrl="~/Images/calendar.gif" OnClientClick="return false"
                                                                    return="false" />
                                                                <cc1:CalendarExtender ID="CalendarExtender2" runat="server" Format="dd/MM/yyyy" PopupButtonID="ImageButton3"
                                                                    TargetControlID="txtfromdate">
                                                                </cc1:CalendarExtender> 
                                                            </td>
                                                              <td align="right" style="width: 5%;">
                                                                To:&nbsp;
                                                            </td>
                                                            <td height="30px" align="left" style=" width: 10%;">
                                                                  <asp:TextBox ID="txttodate" runat="server" Width="75%"></asp:TextBox>&nbsp;<asp:ImageButton
                                                                    ID="ImageButton4" runat="server" ImageUrl="~/Images/calendar.gif" OnClientClick="return false"
                                                                    return="false" />
                                                                <cc1:CalendarExtender ID="CalendarExtender1" runat="server" Format="dd/MM/yyyy" PopupButtonID="ImageButton4"
                                                                    TargetControlID="txttodate">
                                                                </cc1:CalendarExtender> 
                                                            </td>
                                                             
                                                              <td align="center"   style="width: 5%;">
                                                                <asp:ImageButton ID="ImageButton2" runat="server" Width="55px" ImageUrl="~/images/but_reset.gif"
                                                                    OnClick="ImageButton2_Click" style="height: 15px" />
                                                            </td>
                                                             
                                                        </tr>
                                                    </table>
                                    
                            <br />
                            <asp:Label ID="lblresult" runat="server" EnableViewState="False" ForeColor="Red"></asp:Label>
                        </td>
                    </tr>
                    <tr>
                        <td align="center">
                            <asp:Repeater ID="Repeater1" runat="server" 
                                onitemdatabound="Repeater1_ItemDataBound">
                                <HeaderTemplate>
                                    <table width="100%" id="tblDataTables" cellpadding="0" cellspacing="0" class="display format" style="width: 100%;">
                                        <thead>
                                            <tr>
                                                <th>
                                                    #
                                                </th>
                                                <th>
                                                    Type
                                                </th>
                                                <th>
                                                    Trans No.
                                                </th>
                                                <th>
                                                    Date
                                                </th>
                                                <th>
                                                    From
                                                </th>
                                                <th>
                                                    To
                                                </th>
                                                <th>
                                                    Amount
                                                </th>
                                                <th>
                                                    Qty.
                                                </th>
                                                <th>
                                                    No Of Items
                                                </th>
                                                <th>
                                                    Status
                                                </th>
                                            </tr>
                                        </thead>
                                </HeaderTemplate>
                                <ItemTemplate>
                                    <tr>
                                        <td>
                                            <%# Container.ItemIndex + 1 %>
                                        </td>
                                        <td>
                                            <asp:Label ID="lbltype" runat="server" Text='<%# Eval("potype")%>'></asp:Label>
                                        </td>
                                        <td>
                                            <%# Eval("PONumber","{0:dd/MM/yyyy}")%>
                                        </td>
                                        <td>
                                           <%# Eval("poGenerateddate","{0:dd/MM/yyyy}")%>
                                        </td>

                                        <td>
                                            
                                                <asp:Label ID="lblstatus" runat="server" Text=' <%# Eval("warehousename")%>'></asp:Label>
                                           
                                        </td>
                                        <td>
                                         <a id="anchorDetailsofAmount" runat="server" href=' <%# Eval("URL")%>' target="_blank" >
                                           <asp:Label ID="lblAmountDetails" runat="server" Visible="false" Text=' <%# Eval("warehousedetails")%>'></asp:Label>
                                            <asp:Label ID="lblbranchname" runat="server" ForeColor="BlueViolet" Text=' <%# Eval("branchname")%>'></asp:Label>
                                            </a>
                                        </td>
                                        <td>
                                            <asp:Label ID="lblgenerate" runat="server" Text=' <%# Eval("Amount","{0:f}")%>'></asp:Label>
                                        </td>
                                         <td align="center" style="width: 50px;">
                                          <asp:Label ID="lblquantity" runat="server" Text='<%# Eval("NoofQty") %>'></asp:Label>
                                         </td>
                                         <td align="center" style="width: 50px;">
                                          <asp:Label ID="lblnoofqty" runat="server" Text='<%# Eval("NoOfItems") %>'></asp:Label>
                                         </td>
                                        <td>
                                            <asp:HyperLink ID="hyp" runat="server" NavigateUrl='<%#Eval("poid","LogisticsDetails.aspx?id={0}") %>' Text='<%# Eval("Status") %>'></asp:HyperLink>
                                            <%--<asp:Label ID="lblsttus" runat="server" Text=' <%# Eval("Status")%>'></asp:Label>--%>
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
                                    
            </div>
        </div>
    </div>
                                    </ContentTemplate>

         <Triggers>
             <asp:PostBackTrigger  ControlID="imgexcel"/>
         </Triggers>
                                    </asp:UpdatePanel>
    </div>
</asp:Content>
