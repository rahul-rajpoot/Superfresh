<%@ Page Title="" Language="C#" MasterPageFile="~/DSP/FRANCHdynamic.master" AutoEventWireup="true"
    CodeFile="StockStatement.aspx.cs" Inherits="HO_StockStatement" %>

<%@ Register Assembly="AjaxControlToolkit" Namespace="AjaxControlToolkit" TagPrefix="cc1" %>
<asp:Content ID="Content1" ContentPlaceHolderID="ContentPlaceHolder1" runat="Server">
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
        function chkvalid() {
            if (document.getElementById("ctl00_ContentPlaceHolder1_ddlbranch").value == "0") {
                alert("Please select branch !!");
                document.getElementById("ctl00_ContentPlaceHolder1_ddlbranch").focus();
                return false;
            }
            if (document.getElementById("ctl00_ContentPlaceHolder1_ddcategory").value == "0") {
                alert("Please select category !!");
                document.getElementById("ctl00_ContentPlaceHolder1_ddcategory").focus();
                return false;
            }
            return true;
        }


        //        $(document).ready(function () {
        //            $.ajax({
        //                type: "POST",
        //                url: "StockStatement.aspx/BindDropdownlist",
        //                data: {},
        //                dataType: "json",
        //                contentType: "application/json; charset=utf-8",
        //                success: function (data) {
        //                    var jsdata = JSON.parse(data.d);
        //                    $.each(jsdata, function (key, value) {
        //                        $("#<%=ddlbranch.ClientID %>").append($("<option></option>").val(value.Brid).html(value.brName));
        //                    });
        //                },
        //                error: function (data) {
        //                    alert("error found");
        //                }
        //            });
        //        });

        //___________________fill parameter for product______________________________

        function SetContextKeymul() {
            if ($("#<%=ddlbranch.ClientID %>").val() == "0") {
                alert("Please select branch !");
                return false;
            }
            var varsubid = 0;
            var barBrid = $("#<%=ddlbranch.ClientID %>").val();
            var varcatid = $("#<%=ddcategory.ClientID %>").val();
            //            var contextkeydata = barBrid + "/" + varcatid;
            //            $find('AutoCompleteExtender3').set_contextKey(contextkeydata);

            $find('<%=AutoCompleteExtender1%>').set_contextKey($("#<%=ddlbranch.ClientID %>").val() + '/' + $("#<%=ddcategory.ClientID %>").val());

        }

        function blanktext() {
            $("#<%=ddcategory.ClientID %>").val(-1);
            $("#<%=txtproductname1.ClientID %>").val('');
        }

        //___________Get product id_________________
        function ClientItemSelected(sender, e) {
            if ($get("<%=txtproductname1.ClientID %>").value == "") {
                $get("<%=hf_productid.ClientID %>").value = e.get_value(0)
            }
            else {
                $get("<%=hf_productid.ClientID %>").value = e.get_value();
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
						{ "sType": 'string-case', "aTargets": [7] }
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
            z-index:1000;
            }
    </style>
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
                        <%-- <asp:UpdateProgress ID="UpdateProgress1" runat="server" AssociatedUpdatePanelID="UpdatePanel1">
                            <ProgressTemplate>
                                <img src="../image/progress new.gif" />
                            </ProgressTemplate>
                        </asp:UpdateProgress>--%>
                        <table border="0" cellpadding="0" cellspacing="0" width="100%" style="text-align: center;">
                            <tr>
                                <td align="right" style="padding-right: 30px;">
                                    <asp:HiddenField ID="hf_productid" runat="server" />
                                </td>
                            </tr>
                            <tr>
                                <td align="center">
                                    <br />
                                    <table id="FIELDSET1" runat="server" class="infoTable" style="width: 70%; box-shadow: inset 0px 0px 8px #90B6D8;
                                        border-radius: 10px;">
                                        <tr>
                                            <td style="border-bottom: #389Bc5 1px solid; width: 1000px;" class="tableHeading">
                                                &nbsp; &nbsp; Filter Citeria :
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
                                                                    <asp:TextBox ID="txtfromdate" runat="server" Width="200px"></asp:TextBox>&nbsp;<asp:ImageButton
                                                                        ID="ImageButton3" runat="server" ImageUrl="~/Images/calendar.gif" OnClientClick="return false"
                                                                        return="false" />
                                                                    <cc1:CalendarExtender ID="CalendarExtender2" runat="server" Format="dd/MM/yyyy" PopupButtonID="ImageButton3"
                                                                        TargetControlID="txtfromdate">
                                                                    </cc1:CalendarExtender>
                                                                </td>
                                                                <td align="right">
                                                                    To <span style="color: #FF3300">*</span>
                                                                </td>
                                                                <td align="left">
                                                                    <asp:TextBox ID="txttodate" runat="server" Width="200px"></asp:TextBox>
                                                                    <asp:ImageButton ID="imagebutton7" runat="server" ImageUrl="~/images/Calendar.gif"
                                                                        OnClientClick="return false" return="false" />
                                                                    <cc1:CalendarExtender ID="CalendarExtender1" runat="server" Format="dd/MM/yyyy" PopupButtonID="imagebutton7"
                                                                        TargetControlID="txttodate">
                                                                    </cc1:CalendarExtender>
                                                                </td>
                                                            </tr>
                                                            <tr>
                                                                <td align="right">
                                                                    Store <span style="color:Red;">*</span>:<td align="left">
                                                                        <asp:DropDownList ID="ddlbranch" runat="server" Width="200px">
                                                                        </asp:DropDownList>
                                                                    </td>
                                                                    <td align="right">
                                                                        &nbsp;
                                                                    </td>
                                                                    <td align="left">
                                                                        <asp:DropDownList ID="ddcategory" runat="server" Width="200px" AutoPostBack="true">
                                                                        </asp:DropDownList>
                                                                    </td>
                                                            </tr>
                                                            <tr>
                                                                <td align="right">Product <span style="color: Red;">*</span>:
                                                                </td>
                                                                <td align="left">
                                                                    <asp:TextBox ID="txtproductname1" runat="server" Font-Size="10px" Width="220px" onchange="SetContextKey()"
                                                                        onkeyup="SetContextKeymul()" Style="text-transform: uppercase;" placeholder="Type Product Name"></asp:TextBox>
                                                                    <cc1:AutoCompleteExtender ID="AutoCompleteExtender1" runat="server" TargetControlID="txtproductname1"
                                                                        MinimumPrefixLength="1" EnableCaching="true" CompletionSetCount="10" CompletionInterval="1000"
                                                                        UseContextKey="true" ServiceMethod="GetPnameList" CompletionListCssClass="completionList"
                                                                        CompletionListHighlightedItemCssClass="itemHighlighted" CompletionListItemCssClass="listItem">
                                                                    </cc1:AutoCompleteExtender>
                                                                </td>
                                                                <td align="right">
                                                                    &nbsp;
                                                                </td>
                                                                <td align="left">
                                                                    &nbsp;
                                                                </td>
                                                            </tr>
                                                            <tr>
                                                                <td align="right">
                                                                </td>
                                                                <td align="left">
                                                                    &nbsp;
                                                                </td>
                                                                <td align="right">
                                                                    &nbsp;
                                                                </td>
                                                                <td align="left">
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
                                                <%--  <asp:ImageButton ID="btnSearch" runat="server" CssClass="button" ImageUrl="~/images/but_search.gif"
                                                    OnClick="btnSearch_Click" OnClientClick="return chkvalid()" Text="Search" ValidationGroup="g1"
                                                    Height="17px" />--%>
                                                <asp:ImageButton ID="btnSearch" runat="server" CssClass="button" ImageUrl="~/images/but_search.gif"
                                                    OnClick="btnSearch_Click" Text="Search" ValidationGroup="g1" Height="17px" />
                                                &nbsp; &nbsp;&nbsp; &nbsp;
                                                <asp:ImageButton ID="Button1" runat="server" CssClass="button" ImageUrl="~/images/but_reset.gif"
                                                    OnClick="Button1_onclick" />
                                            </td>
                                        </tr>
                                    </table>
                                    <br />
                                    <table id="tblStateGrid" runat="server" width="100%">
                                        <tr>
                                            <td align="center" style="padding-right: 20px;">
                                                <table width="100%" cellpadding="0" cellspacing="0">
                                                    <tr>
                                                        <td align="left" style="width: 50%;">
                                                            <table width="100%">
                                                                <tr>
                                                                    <td style="width: 5%;" align="right">
                                                                        Store&nbsp;:&nbsp;
                                                                    </td>
                                                                    <td style="width: 20%;" align="left">
                                                                        <asp:Label ID="lblStoreName" runat="server">StoreName</asp:Label>,&nbsp; (<asp:Label
                                                                            ID="lblfromdate" runat="server">Fromdate</asp:Label>&nbsp;To&nbsp;<asp:Label ID="lbltodate"
                                                                                runat="server">TOdate</asp:Label>)
                                                                    </td>
                                                                </tr>
                                                            </table>
                                                        </td>
                                                        <td align="center" style="width: 20%;">
                                                            <table width="100%" cellpadding="0" cellspacing="0">
                                                                <tr>
                                                                    <td style="width: 30%;" align="right">
                                                                        SKU No.&nbsp;:&nbsp;
                                                                    </td>
                                                                    <td style="width: 70%;" align="left">
                                                                        <asp:Label ID="lblSKUNo" runat="server">HEADSKU</asp:Label>
                                                                    </td>
                                                                </tr>
                                                            </table>
                                                        </td>
                                                        <td align="right" style="width: 30%;">
                                                            <table width="100%" cellpadding="0" cellspacing="0">
                                                                <tr>
                                                                    <td style="width: 90%;" align="right">
                                                                        QS&nbsp;=&nbsp;
                                                                        <asp:Label ID="lblquantityQS" runat="server">QS</asp:Label>,&nbsp;QH&nbsp;=&nbsp;<asp:Label
                                                                            ID="lblquantityQH" runat="server">QH</asp:Label>
                                                                    </td>
                                                                    <td style="width: 10%;" align="left">
                                                                        <asp:ImageButton ID="imageexcel" Style="margin-left: 15px;" runat="server" ImageUrl="~/images/Excel-32-d.gif"
                                                                            ToolTip="Export To Excel" OnClick="imageexcel_Click" />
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
                                                                        Store Name
                                                                    </th>
                                                                    <th style="width: 100px">
                                                                        Transtn. Date
                                                                    </th>
                                                                   <%-- <th style="width: 100px">
                                                                        Category
                                                                    </th>--%>
                                                                    <th style="width: 70px">
                                                                        SKU No.
                                                                    </th>
                                                                    <th style="width: 200px">
                                                                        Product Name
                                                                    </th>
                                                                    <th style="width: 70px">
                                                                        IN
                                                                    </th>
                                                                    <th style="width: 70px">
                                                                        OUT
                                                                    </th>
                                                                    <th style="width: 150px">
                                                                        Remarks
                                                                    </th>
                                                                </tr>
                                                            </thead>
                                                    </HeaderTemplate>
                                                    <ItemTemplate>
                                                        <tr class="<%= DataUtility.RepeaterCurrentRowCssClass %> ">
                                                            <td style="width: 30px">
                                                                <%# Container.ItemIndex + 1 %>
                                                            </td>
                                                            <td align="center" style="width: 100px">
                                                                <asp:Label ID="lblwarehouse" runat="server" Text='<%# Eval("brname") %>'></asp:Label>
                                                            </td>
                                                            <td align="left" style="width: 100px">
                                                                <asp:Label ID="ddd" runat="server" Text='<%# Eval("transdate","{0:dd/MM/yyyy}")%>'></asp:Label>
                                                            </td>
                                                          <%--  <td align="left" style="width: 100px">
                                                                <asp:Label ID="Lblstorename" runat="server" Text='<%# Eval("categoryname")%>'></asp:Label>
                                                            </td>--%>
                                                            <td align="left" style="width: 70px">
                                                                <asp:Label ID="Label3" runat="server" Text='<%# Eval("Pcode")%>'></asp:Label>
                                                            </td>
                                                            <td align="left" style="width: 200px">
                                                                <asp:Label ID="Lbladdress" runat="server" Text='<%# Eval("Pname")%>'></asp:Label>
                                                                <asp:Label ID="lblpid" runat="server" Visible="false" Text='<%# Eval("pid")%>'></asp:Label>
                                                            </td>
                                                            <td align="center" style="width: 70px">
                                                                <asp:Label ID="lblcredit" runat="server" Text='<%# Eval("Credit") %>'></asp:Label>
                                                            </td>
                                                            <td align="center" style="width: 70px">
                                                                <asp:Label ID="lbldebit" runat="server" Text='<%# Eval("debit") %>'></asp:Label>
                                                            </td>
                                                            <td align="center" style="width: 150px">
                                                                <asp:Label ID="Label1" runat="server" Text='<%# Eval("transRemarks") %>'></asp:Label>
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
                                        <tr>
                                            <td id="tdexcelhead" runat="server" visible="false">
                                                <asp:GridView ID="gridview" runat="server" AutoGenerateColumns="false" Width="100%"
                                                    ShowFooter="true" ShowHeader="true" OnRowDataBound="gridview_RowDataBound" GridLines="Both">
                                                    <Columns>
                                                        <asp:TemplateField>
                                                            <HeaderTemplate>
                                                                <table width="100%" cellpadding="0" cellspacing="0" style="font-family: Calibri;
                                                                    font-size: 12px; border-bottom: 1px solid black;">
                                                                    <tr>
                                                                        <td style="width: 1%; text-align: center;">
                                                                        </td>
                                                                        <td style="width: 10%; text-align: left;">
                                                                            Store&nbsp;:&nbsp;
                                                                        </td>
                                                                        <td style="width: 10%; text-align: left;">
                                                                            <asp:Label ID="lblStoreNameG" runat="server">StoreName</asp:Label>,&nbsp;
                                                                        </td>
                                                                        <td style="width: 10%; text-align: left;">
                                                                            (<asp:Label ID="lblfromdateG" runat="server">Fromdate</asp:Label>&nbsp;To&nbsp;
                                                                        </td>
                                                                        <td style="width: 10%; text-align: left;">
                                                                            <asp:Label ID="lbltodateG" runat="server">TOdate</asp:Label>)
                                                                        </td>
                                                                        <td style="width: 10%; text-align: center;">
                                                                            SKU No.&nbsp;:&nbsp;
                                                                        </td>
                                                                        <td style="width: 10%; text-align: center;">
                                                                            <asp:Label ID="lblSKUNoG" runat="server">HEADSKU</asp:Label>
                                                                        </td>
                                                                        <td style="width: 9%; text-align: center;">
                                                                        </td>
                                                                        <td style="width: 10%; text-align: center;">
                                                                        </td>
                                                                        <td style="width: 20%; text-align: left;">
                                                                            QS&nbsp;=&nbsp;
                                                                            <asp:Label ID="lblquantityQSG" runat="server">QS</asp:Label>,&nbsp;QH&nbsp;=&nbsp;<asp:Label
                                                                                ID="lblquantityQHG" runat="server">QH</asp:Label>
                                                                        </td>
                                                                    </tr>
                                                                </table>
                                                                <table cellpadding="0" cellspacing="0" width="100%" style="font-family: Calibri;
                                                                    font-size: 12px; border-bottom: 1px solid black;">
                                                                    <tr>
                                                                        <td style="width: 2%; text-align: center;">
                                                                            Sl.No.
                                                                        </td>
                                                                        <td style="width: 10%; text-align: left;">
                                                                            Store
                                                                        </td>
                                                                        <td style="width: 10%; text-align: left;">
                                                                            Transaction Date
                                                                        </td>
                                                                        <td style="width: 10%; text-align: left;">
                                                                            Category
                                                                        </td>
                                                                       
                                                                        <td style="width: 10%; text-align: center;">
                                                                            SKU No.
                                                                        </td>
                                                                        <td style="width: 10%; text-align: center;">
                                                                            Product Name
                                                                        </td>
                                                                        <td style="width: 9%; text-align: center;">
                                                                            IN
                                                                        </td>
                                                                        <td style="width: 9%; text-align: center;">
                                                                            OUT
                                                                        </td>
                                                                        <td style="width: 20%; text-align: left;">
                                                                            Remarks
                                                                        </td>
                                                                    </tr>
                                                                </table>
                                                            </HeaderTemplate>
                                                            <ItemTemplate>
                                                                <table cellpadding="0" cellspacing="0" width="100%" style="font-family: Calibri;
                                                                    font-size: 12px;">
                                                                    <tr>
                                                                        <td style="width: 1%; text-align: center;">
                                                                            <asp:Label ID="lblsno" runat="server" Text="<%# Container.DataItemIndex+1 %>"></asp:Label>
                                                                        </td>
                                                                        <td style="width: 10%; text-align: left;">
                                                                            <asp:Label ID="lblbranch" runat="server" Text='<%# Eval("brname") %>'></asp:Label>
                                                                        </td>
                                                                        <td style="width: 10%; text-align: left;">
                                                                            <asp:Label ID="Label2" runat="server" Text='<%# Eval("transdate","{0:dd/MM/yyyy}") %>'></asp:Label>
                                                                        </td>
                                                                        <td style="width: 10%; text-align: left;">
                                                                            <asp:Label ID="Lblstorename" runat="server" Text='<%# Eval("categoryname")%>'></asp:Label>
                                                                        </td>
                                                                     
                                                                        <td style="width: 10%; text-align: center;">
                                                                            <asp:Label ID="Lbladddress" runat="server" Text='<%# Eval("Pcode")%>'></asp:Label>
                                                                        </td>
                                                                        <td style="width: 10%; text-align: center;">
                                                                            <asp:Label ID="Lbladdress" runat="server" Text='<%# Eval("Pname")%>'></asp:Label>
                                                                        </td>
                                                                        <td style="width: 9%; text-align: center;">
                                                                            <asp:Label ID="lblVCost" runat="server" Text='<%# Eval("Credit") %>'></asp:Label>
                                                                        </td>
                                                                        <td style="width: 10%; text-align: center;">
                                                                            <asp:Label ID="f" runat="server" Text='<%# Eval("debit") %>'></asp:Label>
                                                                        </td>
                                                                        <td style="width: 20%; text-align: left;">
                                                                            <asp:Label ID="lblRemark" runat="server" Text='<%# Eval("transRemarks") %>'></asp:Label>
                                                                        </td>
                                                                    </tr>
                                                                </table>
                                                            </ItemTemplate>
                                                            <FooterTemplate>
                                                                <table width="100%" cellpadding="0" cellspacing="0" style="font-family: Calibri;
                                                                    font-size: 12px; text-align: right;">
                                                                    <tr>
                                                                        <td style="width: 1%; text-align: center;">
                                                                        </td>
                                                                        <td style="width: 10%; text-align: left;">
                                                                        </td>
                                                                        <td style="width: 10%; text-align: left;">
                                                                        </td>
                                                                        <td style="width: 10%; text-align: left;">
                                                                        </td>
                                                                        <td style="width: 10%; text-align: left;">
                                                                        </td>
                                                                        <td style="width: 10%; text-align: center;">
                                                                        </td>
                                                                        <td style="width: 10%; text-align: center;">
                                                                            Total&nbsp;:&nbsp;
                                                                        </td>
                                                                        <td style="width: 9%; text-align: center;">
                                                                            IN&nbsp;=&nbsp;
                                                                            <asp:Label ID="footertotalcreditPlushQHG" runat="server">0</asp:Label>,
                                                                        </td>
                                                                        <td style="width: 10%; text-align: center;">
                                                                            &nbsp; OUT&nbsp;=&nbsp;<asp:Label ID="footertotaldebitplushoutG" runat="server">0</asp:Label>,
                                                                        </td>
                                                                        <td style="width: 20%; text-align: center;">
                                                                            &nbsp; Bal.&nbsp;=&nbsp;
                                                                            <asp:Label ID="lblbalanceINminudOUTG" runat="server">0</asp:Label>
                                                                        </td>
                                                                    </tr>
                                                                </table>
                                                            </FooterTemplate>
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
