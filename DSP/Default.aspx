<%@ Page Title="" Language="C#" MasterPageFile="~/DSP/FRANCHdynamic.master" AutoEventWireup="true"
    CodeFile="Default.aspx.cs" Inherits="CNF_Default" %>

<%@ Register Assembly="AjaxControlToolkit" Namespace="AjaxControlToolkit" TagPrefix="cc1" %>
<%@ Register Src="../UserControls/SalesDetail.ascx" TagName="memberDetail" TagPrefix="uc1" %>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="Server">
     <script>
         jQuery(document).ready(function ($) {

             $(".hppop_close, .hppop").click(function () {
                 $(".hppop_bg").fadeOut(500);
                 $(".hppop").fadeOut(500);
             });


         });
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
    <style type="text/css">
        .leftspace
        {
            padding-left: 17px;
        }
        
        .rightspace
        {
            padding-right: 17px;
        }
        .gobtn
        {
            float: right;
            border: 1px solid #00748f;
            height: 18px;
            width: 22px;
            padding: 0;
            cursor: pointer;
            font: bold 8px Arial, Helvetica;
            color: #fafafa;
            text-transform: uppercase;
            background-color: #0483a0;
            background-image: linear-gradient(top, #31b2c3, #0483a0);
            -moz-border-radius: 3px;
            -webkit-border-radius: 3px;
            border-radius: 3px;
            text-shadow: 0 1px 0 rgba(0, 0 ,0, .3);
            box-shadow: 0 1px 0 rgba(255, 255, 255, 0.3) inset, 0 1px 0 #fff;
        }
    </style>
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
     <style>
        .hppop_bg
        {
            position: fixed;
            width: 100%;
            height: 100%;
            top: 0px;
            left: 0px;
            z-index: 9999999999;
            background: #000;
            opacity: 0.5;
        }
        .hppop
        {
            position:absolute;
            width: 100%;
            height: 100%;
            top: 0px;
            left: 0px;
            z-index: 9999999999;
        }
        .hppop_pic
        {
            position:absolute;
            top: 168px;
            left: 40%;
            width: 700px;
            height: 356px;
            margin: 0px 0px 0px -225px;
            z-index: 9999999999;
        }
        .hppop_pic img
        {
            width: 100%;
        }
        .hppop_close
        {
           position: absolute;
  top: 124px;
  left: 76%;
  z-index: 9999999999;
        }
    </style>
  <%--  <div class="hppop_bg"></div>
    <div class="hppop">
 <div class="hppop_pic">
     <img src="../MFA%20STP.jpg"></img>
    </div>
 <a href="javascript:;" class="hppop_close"><img src="../close-icon-17.png" alt="close" border="0" width="20px">
  
    </a>
    
</div>--%>
    <div class="content_pane_top">
        <div class="content_pane_top_right">
            <div class="content_pane_mid">
                <div class="content_pane_top_head">
                </div>
                <div class="content_pane_top_status">
                    Home
                </div>
                <div class="content_pane_top_sep">
                </div>
            </div>
        </div>
    </div>
    <div class="content_pane_cont" id="contentPane">
        <div class="div_form">
            <div id="divPageContent" align="center" runat="server" visible="false">
                <table style="width: 100%">
                    <tr style="display: none;">
                        <td colspan="2" align="center">
                            <uc1:memberDetail ID="memberDetail" runat="server" />
                        </td>Logistics
                    </tr>
                    <tr>
                        <td style="padding-left: 15px; width: 50%" align="left">
                            <h3>
                                Recent Invoice List</h3>
                        </td>
                        <td align="right" style="width: 50%;">
                            <a href="billingform.aspx" rel="gb_page_center[1200,900]" title="New Invoice "
                                style="color: Gray;">
                                <img src="../images/coins.png" height="25px" style="padding-right: 15px;" />
                            </a>
                            <%--<asp:ImageButton ID="Recentordermore" runat="server" ImageUrl="~/images/More.png"
                                Height="20px" Width="20px" ToolTip="More.." Style="padding-right: 15px;" OnClick="Recentordermore_Click" />--%>
                        </td>
                    </tr>
                    <tr>
                        <td colspan="2">
                            <asp:GridView ID="gvLastTransaction" runat="server" AutoGenerateColumns="False" Width="100%"
                                EmptyDataText="Oops No Record Found !!" OnRowCommand="gvLastTransaction_RowCommand"
                                OnRowDataBound="gvLastTransaction_RowDataBound">
                                <Columns>
                                    <asp:TemplateField HeaderText="#" HeaderStyle-HorizontalAlign="Left">
                                        <HeaderStyle HorizontalAlign="Left" CssClass="leftspace" />
                                        <ItemStyle HorizontalAlign="Left" CssClass="leftspace" />
                                        <ItemTemplate>
                                            <asp:Label ID="Label1" runat="server" Text="<%# Container.DataItemIndex+1 %>"></asp:Label>
                                        </ItemTemplate>
                                    </asp:TemplateField>
                                    <asp:TemplateField HeaderText="DID/CID" HeaderStyle-HorizontalAlign="Left">
                                        <HeaderStyle HorizontalAlign="Left" CssClass="leftspace" />
                                        <ItemStyle HorizontalAlign="Left" CssClass="leftspace" />
                                        <ItemTemplate>
                                            <asp:Label ID="lblorderno" runat="server" Visible="false" Text='<%#Eval("orderno")%>'></asp:Label>
                                            <asp:Label ID="lblRmpoid" runat="server" Visible="false" Text='<%#Eval("Rmpoid")%>'></asp:Label>
                                            <asp:Label ID="lblagentid" runat="server"></asp:Label>
                                            <asp:HiddenField ID="hf" runat="server" Value='<%#Eval("regno")%>' />
                                            <asp:HiddenField ID="hdfieldmpoid" runat="server" Value='<%#Eval("mpoid")%>' />
                                            <asp:HiddenField ID="hfcustid" runat="server" Value='<%#Eval("custid")%>' />
                                            <asp:HiddenField ID="dhsubcriptionid" runat="server" Value='<%#Eval("SubID")%>' />
                                        </ItemTemplate>
                                    </asp:TemplateField>
                                    <asp:TemplateField HeaderText="Invoice No." HeaderStyle-HorizontalAlign="Left">
                                        <HeaderStyle HorizontalAlign="Left" CssClass="leftspace" />
                                        <ItemStyle HorizontalAlign="Left" CssClass="leftspace" />
                                        <ItemTemplate>
                                            <a href='<%# Eval("Url") %>' rel="gb_page_center[1100,850]">
                                                <asp:Label ID="lblinvoiceno" runat="server" Font-Bold="false" Text='<%#Eval("invno")%>'
                                                    ForeColor="Blue"></asp:Label>
                                            </a>
                                        </ItemTemplate>
                                    </asp:TemplateField>
                                    <asp:TemplateField HeaderText="Invoice Date" HeaderStyle-HorizontalAlign="Left">
                                        <HeaderStyle HorizontalAlign="Left" CssClass="leftspace" />
                                        <ItemStyle HorizontalAlign="Left" CssClass="leftspace" />
                                        <ItemTemplate>
                                            <asp:Label ID="lblinvoicedate" runat="server" Text='<%# Eval("invdate","{0:dd/MM/yyyy}") %>'></asp:Label>
                                        </ItemTemplate>
                                    </asp:TemplateField>
                                    <asp:BoundField DataField="loginid" HeaderText="Email Id">
                                        <HeaderStyle HorizontalAlign="Left" CssClass="leftspace" />
                                        <ItemStyle HorizontalAlign="Left" CssClass="leftspace" />
                                    </asp:BoundField>
                                    <asp:BoundField DataField="Mobile" HeaderText="Mobile">
                                        <HeaderStyle HorizontalAlign="Left" CssClass="leftspace" />
                                        <ItemStyle HorizontalAlign="Left" CssClass="leftspace" />
                                    </asp:BoundField>
                                    <asp:TemplateField HeaderText="Discount" HeaderStyle-HorizontalAlign="Right">
                                        <HeaderStyle HorizontalAlign="Right" CssClass="leftspace" />
                                        <ItemStyle HorizontalAlign="Right" CssClass="leftspace" />
                                        <ItemTemplate>
                                            <asp:Label ID="lbldiscount" runat="server" Text='<%# Eval("companydiscount","{0:f}") %>' />
                                        </ItemTemplate>
                                    </asp:TemplateField>
                                    <asp:TemplateField HeaderText="Tax Amount" HeaderStyle-HorizontalAlign="Right">
                                        <HeaderStyle HorizontalAlign="Right" CssClass="leftspace" />
                                        <ItemStyle HorizontalAlign="Right" CssClass="leftspace" />
                                        <ItemTemplate>
                                            <asp:Label ID="lbltax" runat="server" Text='<%# Eval("taxAmount","{0:f}") %>' />
                                        </ItemTemplate>
                                    </asp:TemplateField>
                                    <asp:TemplateField HeaderText="Bill Amount" HeaderStyle-HorizontalAlign="Right">
                                        <HeaderStyle HorizontalAlign="Right" CssClass="leftspace" />
                                        <ItemStyle HorizontalAlign="Right" CssClass="leftspace" />
                                        <ItemTemplate>
                                             <asp:HyperLink ID="hylkoffer" runat="server" Text='<%# Eval("totaldp","{0:f}") %>' />
                                           <%-- <asp:HyperLink ID="hylkoffer" runat="server" ToolTip="Print Receipt" NavigateUrl='<%# Eval("mpoid", 
                                                              "~/BO/printPOSprinterBA.aspx?id={0}") %>' Target="_blank"><%# Eval("totaldp", "{0:f}")%><%--</asp:HyperLink>--%>
                                            <%--     <asp:Label ID="lblbillamt" runat="server" Text='<%# Eval("totalamount","{0:f}") %>' />--%>
                                        </ItemTemplate>
                                    </asp:TemplateField>
                                    <asp:TemplateField HeaderText="Retail Point" HeaderStyle-HorizontalAlign="Right">
                                        <HeaderStyle HorizontalAlign="Right" CssClass="leftspace" />
                                        <ItemStyle HorizontalAlign="Right" CssClass="leftspace" />
                                        <ItemTemplate>
                                            <asp:HyperLink ID="lnktotalamt" runat="server" Text='<%# Eval("totalbv","{0:f}") %>' />
                                        </ItemTemplate>
                                    </asp:TemplateField>
                                    <asp:TemplateField HeaderText="Status" ItemStyle-HorizontalAlign="Center">
                                        <HeaderStyle HorizontalAlign="Left" CssClass="leftspace" />
                                        <ItemStyle HorizontalAlign="Left" CssClass="leftspace" />
                                        <ItemTemplate>
                                            <asp:LinkButton ID="LinkButton3" runat="server" Font-Bold="true" CommandName="confirm"
                                                CommandArgument='<%# Eval("mpoid") %>' Text='<%# Bind("status") %>'></asp:LinkButton>
                                        </ItemTemplate>
                                    </asp:TemplateField>
                                    <asp:TemplateField HeaderText="Edit" ItemStyle-HorizontalAlign="Center">
                                        <HeaderStyle HorizontalAlign="Center" CssClass="leftspace" />
                                        <ItemStyle HorizontalAlign="Center" CssClass="leftspace" />
                                        <ItemTemplate>
                                            <asp:ImageButton ID="imagecancel" runat="server" Width="20px" Height="20px" Visible="false"
                                                ToolTip="Cancel Order" CommandArgument='<%# Eval("mpoid") %>' CommandName="cancel"
                                                ImageUrl="~/images/cancel.png" />
                                            <a id="anchorInvoice" runat="server">
                                                <%--  <img src="~/images/edit_inline.gif"/>--%>
                                                <asp:ImageButton ID="imageedit" runat="server" Width="20px" Height="20px" visible="false"
                                                    ToolTip="Edit Invoice" ImageUrl="~/images/edit_inline.gif" />
                                            </a>
                                        </ItemTemplate>
                                    </asp:TemplateField>
                                </Columns>
                                <HeaderStyle BackColor="#CAEEF3" />
                                <RowStyle BackColor="" />
                                <AlternatingRowStyle />
                            </asp:GridView>
                        </td>
                    </tr>
                    <tr>
                        <td style="width: 50%" align="left">
                            <table style="width: 100%; line-height: 30px;">
                                <tr>
                                    <td align="left">
                                        <b>Logistics</b>
                                    </td>
                                </tr>
                                <tr>
                                    <td>
                                        <asp:GridView ID="GridView1" runat="server" AutoGenerateColumns="False" Width="100%"
                                            EmptyDataText="Oops No Record Found !!">
                                            <Columns>
                                                <asp:TemplateField HeaderText="Type" HeaderStyle-HorizontalAlign="Left">
                                                    <ItemStyle HorizontalAlign="Left" />
                                                    <ItemTemplate>
                                                        <asp:Label ID="Label1" runat="server" Text='<%# Eval("potype")%>'></asp:Label>
                                                    </ItemTemplate>
                                                </asp:TemplateField>
                                                <asp:BoundField DataField="PONumber" HeaderText="Trans No.">
                                                    <HeaderStyle HorizontalAlign="Center" />
                                                    <ItemStyle HorizontalAlign="Left" />
                                                </asp:BoundField>
                                                <asp:BoundField DataField="pogenerateddate" HeaderText="Date" DataFormatString="{0:dd/MM/yyyy}">
                                                    <HeaderStyle HorizontalAlign="Center" />
                                                    <ItemStyle HorizontalAlign="Right" />
                                                </asp:BoundField>
                                                <asp:TemplateField HeaderText="From" HeaderStyle-HorizontalAlign="Center">
                                                    <ItemStyle HorizontalAlign="Left" />
                                                    <ItemTemplate>
                                                        <a class="bubbletooltip" title="<%# Eval("warehousedetails")%>">
                                                            <asp:Label ID="lblstatus" runat="server" Text=' <%# Eval("warehousename")%>'></asp:Label>
                                                        </a>
                                                    </ItemTemplate>
                                                </asp:TemplateField>
                                                <asp:TemplateField HeaderText="To" HeaderStyle-HorizontalAlign="Center">
                                                    <ItemStyle HorizontalAlign="Left" />
                                                    <ItemTemplate>
                                                        <%--  <a class="bubbletooltip" title="<%# Eval("branchdetails")%>">--%>
                                                        <asp:Label ID="lblstatus" runat="server" Text=' <%# Eval("branchname")%>'></asp:Label>
                                                        <%-- </a>--%>
                                                    </ItemTemplate>
                                                </asp:TemplateField>
                                                <asp:TemplateField HeaderText="By" HeaderStyle-HorizontalAlign="Center">
                                                    <ItemStyle HorizontalAlign="Left" />
                                                    <ItemTemplate>
                                                        <%-- <a class="bubbletooltip" title="<%# Eval("genarerateddetails")%>">--%>
                                                        <asp:Label ID="lblstatus" runat="server" Text=' <%# Eval("genarerated")%>'></asp:Label>
                                                        <%--  </a>--%>
                                                    </ItemTemplate>
                                                </asp:TemplateField>
                                                <asp:TemplateField HeaderText="Status" HeaderStyle-HorizontalAlign="Center">
                                                    <ItemStyle HorizontalAlign="Center" />
                                                    <ItemTemplate>
                                                        <asp:Label ID="lblstatus" runat="server" Text=' <%# Eval("Status")%>'></asp:Label>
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
                        <td style="width: 50%" align="center">
                            <table style="width: 100%; line-height: 30px;">
                                <tr>
                                    <td align="left">
                                        <b>Top Selling Prouducts</b>
                                    </td>
                                </tr>
                                <tr>
                                    <td>
                                        <asp:GridView ID="GridView2" runat="server" AutoGenerateColumns="False" Width="100%"
                                            Height="180px" EmptyDataText="Oops No Record Found !!">
                                            <Columns>
                                                <asp:TemplateField HeaderText="#" HeaderStyle-HorizontalAlign="Left">
                                                    <ItemStyle HorizontalAlign="Left" />
                                                    <ItemTemplate>
                                                        <asp:Label ID="Label1" runat="server" Text="<%# Container.DataItemIndex+1 %>"></asp:Label>
                                                    </ItemTemplate>
                                                </asp:TemplateField>
                                                <asp:BoundField DataField="pname" HeaderText="Product Name">
                                                    <HeaderStyle HorizontalAlign="Center" />
                                                    <ItemStyle HorizontalAlign="Left" />
                                                </asp:BoundField>
                                                <asp:TemplateField HeaderText="Category" HeaderStyle-HorizontalAlign="Left">
                                                    <ItemStyle HorizontalAlign="Left" />
                                                    <ItemTemplate>
                                                        <asp:Label ID="ccc" runat="server" Text='<%# Eval("categoryname") %>'></asp:Label>
                                                    </ItemTemplate>
                                                </asp:TemplateField>
                                                <asp:TemplateField HeaderText="Sold" HeaderStyle-HorizontalAlign="Left">
                                                    <ItemStyle HorizontalAlign="Left" />
                                                    <ItemTemplate>
                                                        <asp:Label ID="wew" runat="server" Text='<%# Eval("count") %>'></asp:Label>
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
                        <td colspan="1" style="width: 15%; padding-left: 15px;" align="left">
                            <h3>
                                Inventory</h3>
                        </td>
                        <td align="center">
                            <asp:UpdateProgress ID="UpdateProgress1" runat="server" AssociatedUpdatePanelID="UpdatePanel1">
                                <ProgressTemplate>
                                    <img src="../image/progress new.gif" />
                                </ProgressTemplate>
                            </asp:UpdateProgress>
                        </td>
                    </tr>
                    <tr>
                        <td colspan="2">
                            <asp:UpdatePanel ID="UpdatePanel1" runat="server">
                                <ContentTemplate>
                                    <table width="100%" cellpadding="0" cellspacing="0" style="background: #DDDDD7; border: 1px solid #DDDDD7;">
                                        <tr>
                                            <td align="right" style="width: 10%; padding-left: 5px;">
                                                Search Criteria :
                                            </td>
                                            <td align="left" style="width: 20%;">
                                                <asp:DropDownList ID="ddwarehouse" runat="server" Width="158px" AutoPostBack="false"
                                                    OnSelectedIndexChanged="ddwarehouse_SelectedIndexChanged">
                                                </asp:DropDownList>
                                            </td>
                                            <td align="left" style="width: 30%;">
                                                <asp:DropDownList ID="ddcategory" runat="server" Width="158px" AutoPostBack="false"
                                                    OnSelectedIndexChanged="ddcategory_SelectedIndexChanged">
                                                </asp:DropDownList>
                                            </td>
                                            <td style="width: 30%; padding-right: 15px;" align="left">
                                                <asp:Label ID="lblmsg" runat="server" ForeColor="Red" Font-Size="Smaller" EnableViewState="false"></asp:Label>
                                                <asp:TextBox ID="txtskucode" runat="server" AutoPostBack="false" placeholder="Search within results"
                                                    Width="300px" OnTextChanged="txtskucode_TextChanged"></asp:TextBox><asp:Button ID="Button1"
                                                        runat="server" Text="Go" CssClass="gobtn" OnClick="Button1_Click" />
                                            </td>
                                        </tr>
                                    </table>
                                    <table width="100%" cellpadding="0" cellspacing="0">
                                        <tr>
                                            <td align="center">
                                                <table cellpadding="0" cellspacing="0" width="100%" style="background-color: #CAEEF3;
                                                    height: 10px; font-weight: bold;">
                                                    <tr>
                                                        <td style="width: 2%; text-align: center;">
                                                            #
                                                        </td>
                                                        <td style="width: 20%; text-align: justify;">
                                                            SKU No.
                                                        </td>
                                                        <td style="width: 30%; text-align: justify;">
                                                            Product Name
                                                        </td>
                                                        <td style="width: 13%; text-align: justify;">
                                                            Category
                                                        </td>
                                                         
                                                       <td style="width: 10%; text-align: justify;">
                                                            DP
                                                        </td>
                                                        <td style="width: 10%; text-align: justify;">
                                                            Qty. In Stock
                                                        </td>
                                                          <td style="width: 15%; text-align: justify;">
                                                            Total DP
                                                        </td>
                                                       
                                                    </tr>
                                                </table>
                                                <asp:Panel ID="dispatchpnl" ScrollBars="Vertical" runat="server" Height="150px" Width="100%"
                                                    Font-Bold="false">
                                                    <asp:GridView ID="GridView3" runat="server" AutoGenerateColumns="False" Width="100%"
                                                        EmptyDataText="No matching records found." ShowHeader="false">
                                                        <Columns>
                                                            <asp:TemplateField>
                                                                <ItemTemplate>
                                                                    <table cellpadding="0" cellspacing="0" width="100%" style="font-family: Calibri;
                                                                        font-size: 12px;">
                                                                        <tr>
                                                                            <td style="width: 2%; text-align: center;">
                                                                                <%# Container.DataItemIndex+1 %>
                                                                            </td>
                                                                            <td style="width: 20%; text-align: left;">
                                                                                <%# Eval("pcode") %>
                                                                            </td>
                                                                            <td style="width: 30%; text-align: left;">
                                                                                <%# Eval("Pname") %>
                                                                               <asp:HiddenField ID="hfpid" runat="server" Value='<%# Eval("pid") %>' />
                                                                            </td>
                                                                            <td style="width: 13%; text-align: left;">
                                                                                <%# Eval("ScatName")%>
                                                                            </td
                                                                            <td style="width: 10%; text-align: left; display:none">
                                                                                
                                                                                    </td>
                                                                              <td style="width: 10%; text-align: left;">
                                                                                <%# Eval("dp","{0:f}") %>
                                                                                    </td>
                                                                                                                                                        <td style="width: 10%; text-align: center;">
                                                                                <%# Eval("QuantityInStock") %>
                                                                            </td>
                                                                            <td style="width: 15%; text-align: center;">
                                                                                <%# Eval("totaldp","{0:f}") %>
                                                                            </td>
                                                                           

                                                                        </tr>
                                                                    </table>
                                                                </ItemTemplate>
                                                            </asp:TemplateField>
                                                          
                                                    </Columns>
                                                        <RowStyle Font-Bold="false" Font-Size="11px" />
                                                    </asp:GridView>
                                                </asp:Panel>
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
    </div>
</asp:Content>
