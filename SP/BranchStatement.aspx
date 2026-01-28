<%@ Page Title="" Language="C#" MasterPageFile="~/SP/dynamicBF.master" AutoEventWireup="true"
    CodeFile="BranchStatement.aspx.cs" Inherits="HO_BranchStatement" %>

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
            z-index: 1050;
        }
        
        .listItem
        {
            color: #191919;
        }
        
        .itemHighlighted
        {
            background-color: #ADD6FF;
        }
        .ajax__calendar .ajax__calendar_container
        {
            z-index: 1050;
         }
    </style>
    <script language="javascript" type="text/javascript">
        function isNumberKey(evt) {
            var charCode = (evt.which) ? evt.which : event.keyCode
            if (charCode > 31 && (charCode < 48 || charCode > 57)) {
                alert("Please Enter Only Numeric Value:");
                return false;
            }

            return true;
        }


    </script>
    <script type="text/javascript">
        function SetContextKeymul() {
            $find('<%=AutoCompleteExtender1.ClientID%>').set_contextKey($get("<%=ddlbranch.ClientID %>").value);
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
						{ "sType": 'string-case', "aTargets": [5] }
					],
                "aoColumns": [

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
    <div class="content_pane_top">
        <div class="content_pane_top_right">
            <div class="content_pane_mid">
                <div class="content_pane_top_head">
                </div>
                <div class="content_pane_top_status">
                     Stock Statement</div>
                <div class="content_pane_top_sep">
                </div>
            </div>
        </div>
    </div>
    <div class="content_pane_cont" id="contentPane">
        <div align="center" style="width: 100%">
            <table border="0" cellpadding="0" cellspacing="0" width="100%">
                <tr>
                    <td align="center">
                        <asp:UpdateProgress ID="UpdateProgress1" runat="server" AssociatedUpdatePanelID="UpdatePanel1">
                            <ProgressTemplate>
                                <img src="../image/progress new.gif" />
                            </ProgressTemplate>
                        </asp:UpdateProgress>
                        <table cellpadding="0" cellspacing="0" width="100%" style="text-align: center;">
                            <tr>
                                <td align="right" style="padding-right: 30px;">
                                </td>
                            </tr>
                            <tr>
                                <td align="center">
                                    <table id="FIELDSET1" runat="server" class="infoTable" style="width: 70%; box-shadow: inset 0px 0px 8px #90B6D8;
                                        border-radius: 10px;">
                                        <tr>
                                            <td style="border-bottom: #389Bc5 1px solid; width: 1000px;" class="tableHeading">
                                                &nbsp; &nbsp; Filter Criteria :
                                            </td>
                                        </tr>
                                        <tr>
                                            <td align="right" style="height: 32px">
                                                <asp:UpdatePanel ID="UpdatePanel1" runat="server">
                                                    <ContentTemplate>
                                                        <table width="100%">
                                                            <tr>
                                                                <td align="right">
                                                                    Date : From <span style="color: #FF3300">*</span>:
                                                                </td>
                                                                <td align="left">
                                                                    <asp:TextBox ID="txtfromdate" runat="server" Width="158px"></asp:TextBox>&nbsp;<asp:ImageButton
                                                                        ID="ImageButton3" runat="server" ImageUrl="~/Images/calendar.gif" OnClientClick="return false"
                                                                        return="false" />
                                                                    <cc1:CalendarExtender ID="CalendarExtender2" runat="server" Format="dd/MM/yyyy" PopupButtonID="ImageButton3"
                                                                        TargetControlID="txtfromdate">
                                                                    </cc1:CalendarExtender>
                                                                </td>
                                                                <td align="right" style="width: 49px">
                                                                    To <span style="color: #FF3300">*</span>:
                                                                </td>
                                                                <td align="left">
                                                                    <asp:TextBox ID="txttodate" runat="server" Width="158px"></asp:TextBox>
                                                                    <asp:ImageButton ID="imagebutton7" runat="server" ImageUrl="~/images/Calendar.gif"
                                                                        OnClientClick="return false" return="false" />
                                                                    <cc1:CalendarExtender ID="CalendarExtender1" runat="server" Format="dd/MM/yyyy" PopupButtonID="imagebutton7"
                                                                        TargetControlID="txttodate">
                                                                    </cc1:CalendarExtender>
                                                                </td>
                                                            </tr>
                                                            <tr>
                                                                <td align="right">
                                                                    Branch <span style="color: #FF3300"></span>:
                                                                </td>
                                                                <td align="left">
                                                                    <asp:DropDownList ID="ddlbranch" runat="server" Enabled="false" Width="158px">
                                                                    </asp:DropDownList>
                                                                </td>
                                                                <td align="right" style="width: 49px">
                                                                    &nbsp;
                                                                </td>
                                                                <td align="left">
                                                                    <asp:DropDownList ID="ddcategory" visible="false" runat="server" Width="158px" AutoPostBack="true">
                                                                    </asp:DropDownList>
                                                                </td>
                                                            </tr>
                                                            <tr>
                                                                <td align="right">
                                                                    Product <span style="color: #FF3300">*</span>:
                                                                </td>
                                                                <td align="left">
                                                                    <asp:TextBox ID="txtproductname1" runat="server" Font-Size="10px" Width="210px" onchange="SetContextKey()"
                                                                        onkeyup="SetContextKeymul()" Style="text-transform: uppercase;" placeholder="Type Product Name"></asp:TextBox>
                                                                    <cc1:AutoCompleteExtender ID="AutoCompleteExtender1" runat="server" TargetControlID="txtproductname1"
                                                                        MinimumPrefixLength="1" EnableCaching="true" CompletionSetCount="10" CompletionInterval="1000"
                                                                        UseContextKey="true" ServiceMethod="getproductList" CompletionListCssClass="completionList"
                                                                        CompletionListHighlightedItemCssClass="itemHighlighted" CompletionListItemCssClass="listItem">
                                                                    </cc1:AutoCompleteExtender>
                                                                </td>
                                                                <td align="right" style="width: 49px">
                                                                    &nbsp;
                                                                </td>
                                                                <td align="left">
                                                                    &nbsp;
                                                                </td>
                                                            </tr>
                                                        </table>
                                                    </ContentTemplate>
                                                </asp:UpdatePanel>
                                            </td>
                                        </tr>
                                        <tr>
                                            <td align="center" style="height: 10px">
                                                <asp:Label ID="lblMsg" runat="server" ForeColor="#C00000" EnableViewState="false"></asp:Label>
                                            </td>
                                        </tr>
                                        <tr>
                                            <td align="center" style="height: 10px">
                                                <asp:ImageButton ID="btnSearch" runat="server" CssClass="button" ImageUrl="~/images/but_search.gif"
                                                    OnClick="btnSearch_Click" OnClientClick="javascript:return validateForm();" Text="Search"
                                                    ValidationGroup="g1" Style="height: 17px" />
                                                &nbsp; &nbsp;&nbsp; &nbsp;
                                                <asp:ImageButton ID="Button1" runat="server" CssClass="button" ImageUrl="~/images/but_reset.gif"
                                                    OnClick="Button1_onclick" />
                                            </td>
                                        </tr>
                                    </table>
                                    <br />
                                    
                                    <table id="tblStateGrid" runat="server" width="100%">
                                    <tr>
                                            <td align="right" style="padding-right: 30px;">
                                                <asp:ImageButton ID="imageexcel" Style="margin-left: 50px;" runat="server" ImageUrl="~/images/Excel-32-d.gif"
                                                    ToolTip="Export To Excel" OnClick="imageexcel_Click" />
                                            </td>
                                        </tr>
                                        <tr>
                                            <td align="center" style="padding-right: 20px;">
                                                <table width="100%" cellpadding="0" cellspacing="0">
                                                    <tr>
                                                        <td align="left" style="width: 100%;">
                                                            <table width="100%">
                                                                <tr>
                                                                    <td style="width: 15%;" align="right">
                                                                        Store Name:</td>
                                                                    <td style="width: 45%;" align="left">
                                                                        <asp:Label ID="lblStoreName" runat="server"></asp:Label>,&nbsp; (<asp:Label ID="lblfromdate"
                                                                            runat="server"></asp:Label>&nbsp;To&nbsp;<asp:Label ID="lbltodate" runat="server">TOdate</asp:Label>)
                                                                    </td>
                                                                    <td align="right" style="width: 30%;">
                                                            <table width="100%" cellpadding="0" cellspacing="0">
                                                                <tr>
                                                                    <td style="width: 90%;" align="right">
                                                                        QS&nbsp;=&nbsp;
                                                                        <asp:Label ID="lblquantityQS" runat="server">QS</asp:Label>,&nbsp;QH&nbsp;=&nbsp;<asp:Label
                                                                            ID="lblquantityQH" runat="server">QH</asp:Label>
                                                                    </td>
                                                                    
                                                                </tr>
                                                            </table>
                                                        </td>
                                                                </tr>
                                                            </table>
                                                        </td>


                                                    </tr>
                                                </table>
                                            </td>
                                        </tr>
                                        <tr>
                                            <td>
                                                <asp:Repeater ID="StateGrid" runat="server" OnItemDataBound="StateGrid_ItemDataBound">
                                                    <HeaderTemplate>
                                                        <table id="tblDataTables" cellpadding="0" cellspacing="0" class="display format"
                                                            style="width: 100%;">
                                                            <thead>
                                                                <tr>
                                                                    <th style="width: 30px">
                                                                        S.No.
                                                                    </th>
                                                                    <th style="width: 100px">
                                                                        SKU No.
                                                                    </th>
                                                                    <th style="width: 100px">
                                                                        Product Name
                                                                    </th>
                                                                       <th style="width: 100px">
                                                                        Transaction Date
                                                                    </th> 
                                                                   <%--<th style="width: 100px">
                                                                        Particulars
                                                                    </th> --%>
                                                                    <th style="width: 100px">
                                                                        In Qty
                                                                    </th>
                                                                    <th style="width: 100px">
                                                                        Sold Qty
                                                                    </th>
                                                                  
                                                                </tr>
                                                            </thead>
                                                    </HeaderTemplate>
                                                    <ItemTemplate>
                                                        <tr class="repOdd">
                                                            <td style="width: 30px">
                                                                <%# Container.ItemIndex + 1 %>
                                                            </td>
                                                            <td align="left" style="width: 100px">
                                                                <asp:Label ID="Label3" runat="server" Text='<%# Eval("Pcode")%>'></asp:Label>
                                                            </td>
                                                            <td align="left" style="width: 100px">
                                                                <asp:Label ID="Lbladdress" runat="server" Text='<%# Eval("Pname")%>'></asp:Label>
                                                                
                                                            </td>
                                                           <td align="center" style="width: 100px">
                                                                <asp:Label ID="Label4" runat="server" Text='<%# Eval("Transdate","{0:dd/MM/yyyy}") %>'></asp:Label>
                                                            </td> 
                                                        <%--<td align="center" style="width: 100px">
                                                                <asp:Label ID="lblVCost" runat="server" Text='<%# Eval("TransRemarks") %>'></asp:Label>
                                                            </td> --%>
                                                            <td align="center" style="width: 100px">
                                                                <asp:Label ID="lblcredit" runat="server" Text='<%# Eval("IN") %>'></asp:Label>
                                                            </td>
                                                            <td align="center" style="width: 100px">
                                                                <asp:Label ID="lbldebit" runat="server" Text='<%# Eval("Out") %>'></asp:Label>
                                                            </td>
                                                           
                                                        </tr>
                                                    </ItemTemplate>
                                                    <FooterTemplate>
                                                        </tbody> </table>
                                                    </FooterTemplate>
                                                </asp:Repeater>
                                            </td>
                                        </tr>
                                        <tr>
                                            <td align="right" style="padding-right: 10px;">
                                                <table cellpadding="0" cellspacing="0" width="100%">
                                                    <tr>
                                                        <td align="right" style="width: 100%;">
                                                            <table width="70%" cellpadding="0" cellspacing="0">
                                                                <tr>
                                                                    <td style="width: 68%;" align="right">
                                                                        Total
                                                                    </td>
                                                                    <td style="width: 2%;" align="center">
                                                                        :
                                                                    </td>
                                                                    <td style="width: 30%;" align="left">
                                                                        IN&nbsp;=&nbsp;
                                                                        <asp:Label ID="footertotalcreditPlushQH" runat="server">0</asp:Label>,&nbsp; OUT&nbsp;=&nbsp;<asp:Label
                                                                            ID="footertotaldebitplushout" runat="server">0</asp:Label>,&nbsp; Bal.&nbsp;=&nbsp;
                                                                        <asp:Label ID="lblbalanceINminudOUT" runat="server">0</asp:Label>
                                                                    </td>
                                                                </tr>
                                                            </table>
                                                        </td>
                                                    </tr>
                                                </table>
                                            </td>
                                        </tr>
                                        <tr style="display:none">
                                            <td id="tdexcelhead" runat="server" visible="false">
                                                <asp:GridView ID="gridview" runat="server" AutoGenerateColumns="false" Width="100%" Visible="false"
                                                    ShowFooter="true" ShowHeader="true" GridLines="Both" OnRowDataBound="gridview_RowDataBound">
                                                    <Columns>
                                                        <asp:TemplateField>
                                                            <HeaderTemplate>
                                                                <table width="100%" cellpadding="0" cellspacing="0" style="font-family: Calibri;
                                                                    font-size: 12px; border-bottom: 1px solid black;">
                                                                    <tr>
                                                                        <td style="width: 1%; text-align: center;">
                                                                        </td>
                                                                        <td style="width: 10%; text-align: left;">
                                                                            Store Names&nbsp;:&nbsp;
                                                                        </td>
                                                                        <td style="width: 10%; text-align: left;">
                                                                            <asp:Label ID="lblStoreNameG" runat="server"></asp:Label>,&nbsp;
                                                                        </td>
                                                                        <br />
                                                                        <td style="width: 10%; text-align: left;">
                                                                            (Fromdate
                                                                            <asp:Label ID="lblfromdateG" runat="server"></asp:Label>&nbsp;To&nbsp;
                                                                        </td>
                                                                        <td style="width: 10%; text-align: left;">
                                                                            <asp:Label ID="lbltodateG" runat="server">TOdate</asp:Label>)
                                                                        </td>
                                                                    </tr>
                                                                </table>
                                                                <table cellpadding="0" cellspacing="0" width="100%" style="font-family: Calibri;
                                                                    font-size: 12px; border-bottom: 1px solid black;">
                                                                    <tr>
                                                                        <td style="width: 2%; text-align: center;">
                                                                            S.No.
                                                                        </td>
                                                                        <td style="width: 10%; text-align: left;">
                                                                            SKU No.
                                                                        </td>
                                                                        <td style="width: 10%; text-align: left;">
                                                                            Product Name
                                                                        </td>
                                                                        <%--<td style="width: 10%; text-align: left;">
                                                                          Particulars
                                                                        </td> --%>
                                                                         <td style="width: 10%; text-align: left;">
                                                                          Transaction Date
                                                                        </td> 
                                                                        <td style="width: 9%; text-align: center;">
                                                                            In Qty
                                                                        </td>
                                                                        <td style="width: 9%; text-align: center;">
                                                                            Sold Qty
                                                                        </td>
                                                                    
                                                                    </tr>
                                                                </table>
                                                            </HeaderTemplate>
                                                            <ItemTemplate>
                                                                <table cellpadding="0" cellspacing="0" width="100%" style="font-family: Calibri;
                                                                    font-size: 12px;">
                                                                   <tr class="repOdd">
                                                                        <td style="width: 30px">
                                                                            <%# Container.DataItemIndex+1 %>
                                                                        </td>
                                                                        <td align="left" style="width: 100px">
                                                                            <asp:Label ID="Label3" runat="server" Text='<%# Eval("Pcode")%>'></asp:Label>
                                                                        </td>
                                                                        <td align="left" style="width: 100px">
                                                                            <asp:Label ID="Lbladdress" runat="server" Text='<%# Eval("Pname")%>'></asp:Label>
                                                                       
                                                                        </td>
                                                                            <%--  <td align="center" style="width: 100px">
                                                                      <asp:Label ID="lblVCost" runat="server" Text='<%# Eval("TransRemarks") %>'></asp:Label>
                                                                        </td> --%>
                                                                       <td align="center" style="width: 100px">
                                                                            <asp:Label ID="Label4" runat="server" Text='<%# Eval("Transdate") %>'></asp:Label>
                                                                        </td>
                                                                     
                                                                        <td align="center" style="width: 100px">
                                                                            <asp:Label ID="Label1" runat="server" Text='<%# Eval("IN") %>'></asp:Label>
                                                                        </td>
                                                                        <td align="center" style="width: 100px">
                                                                            <asp:Label ID="Label2" runat="server" Text='<%# Eval("OUT") %>'></asp:Label>
                                                                        </td>
                                                                       
                                                                    </tr>
                                                                </table>
                                                            </ItemTemplate>
                                                        </asp:TemplateField>
                                                    </Columns>
                                                </asp:GridView>
                                            </td>
                                        </tr>
                                    </table>

                                    <br />
                                    <br />
                                    <br />
                                </td>
                            </tr>
                        </table>
                    </td>
                </tr>
            </table>
        </div>
    </div>
</asp:Content>
