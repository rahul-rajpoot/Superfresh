<%@ Page Title="" Language="C#" MasterPageFile="~/BOA/AdminMaster.master" AutoEventWireup="true" CodeFile="quickPOandTO.aspx.cs" Inherits="LOC_quickPOandTO" %>

<%@ Register Assembly="AjaxControlToolkit" Namespace="AjaxControlToolkit" TagPrefix="cc1" %>
<asp:Content ID="cc" ContentPlaceHolderID="head" runat="server">
    <script>

        $(window).load(function () {
            $('#136').addClass('active');
            $('#139').addClass('active1111');
        });
    </script>
    <style>
        .active1111 {
            background-color: #f9f9f9 !important;
        }
    </style>
    <style>
        .text-error {
            color: Red;
        }
        th {
        text-align:center !important;}
    </style>
</asp:Content>
<asp:Content ID="Content1" ContentPlaceHolderID="ContentPlaceHolder1" runat="Server">
    <asp:ScriptManager ID="sm1" runat="server"></asp:ScriptManager>
    <div class="main-content">
     <div class="breadcrumbs">
            <ul>
                <li><a href="Default.aspx" title="">Home</a></li>
                <li><a href="#" title="">Store Manager</a></li>
                <li><a href="#" title="">Receive Inventory</a></li>
            </ul>
        </div>
     <div class="heading-sec">
    <div class="row">
      <div class="col-md-4 column">
        <div class="heading-profile">
          <h2>Receive Inventory</h2>
          <span>Manage your product inventory</span> </div>
      </div>
      
    </div>
  </div>
  <!-- Top Bar Chart -->
  
  
  <!-- Panel Content --> 


      <div class="panel-content ng-scope">
            <div id="main-content">

                <div id="errorDiv"></div>
                <div id="errorT" runat="server"></div>
                <div class="row-fluid">
                    <div class="span12">
                        <div class="widget">
                            <div class="inbox-action mainheading">
                                <h4>
                                    <i class="icon-edit"></i>Manage  Inventory</h4>
                                <span class="tools"><a href="javascript:;" id="A1" class="icon-chevron-down"></a>
                                </span>
                            </div>

                            <div class="mesages-lists">
								<div id="searchDir" class="stepsForm sf-theme-red" style="padding:10px 22px 22px 22px;">
                                    <div class=" ng-pristine ng-valid" >

                                        <div class="widget-body" id="ManageProductBox">
                                <div align="center" style="width: 100%">
                                    <style type="text/css">
                                        .tableHeading {
                                            background-image: url("../../images/bullet.gif");
                                            background-repeat: no-repeat;
                                            background-position: left;
                                            font-family: Verdana;
                                            font-size: 11px;
                                            text-align: left;
                                            height: 12px;
                                            border-bottom: 1px solid #0099CC;
                                            vertical-align: middle;
                                            color: Black;
                                            font-weight: Bold;
                                            word-spacing: 2px;
                                        }

                                        .table {
                                            box-shadow: inset 0px 0px 8px #90B6D8;
                                            border: 0px solid #0099CC;
          
                                        }

                                        .button {
                                            background-image: url('../Images/but_add.gif');
                                            cursor: pointer;
                                        }

                                        .buttoncancel {
                                            background-image: url('../Images/but_cancel.gif');
                                            cursor: pointer;
                                        }

                                        .buttonsale {
                                            background-image: url('../Images/but_submit1.gif');
                                            cursor: pointer;
                                        }

                                        .buttonprint {
                                            background-image: url('../Images/buts_print.gif');
                                            cursor: pointer;
                                        }

                                        .tbody {
                                            border-color: White;
                                        }


                                       div#ctl00_ContentPlaceHolder1_UpdatePanel1 select, div#ctl00_ContentPlaceHolder1_UpdatePanel1 input {
                                        margin:0px;
                                        }
                                    </style>
                                    <style type="text/css">
                                        .completionList {
                                            border: solid 1px Gray;
                                            margin: 0px;
                                            padding: 3px;
                                            height: 120px;
                                            overflow: auto;
                                            font-size: 10px;
                                            background-color: #FFFFFF;
                                        }

                                        .listItem {
                                            color: #191919;
                                        }

                                        .itemHighlighted {
                                            background-color: #ADD6FF;
                                        }

                                        .style1 {
                                            color: red;
                                        }

                                        label {
                                            display: inline-block;
                                            margin-bottom: 5px;
                                            padding: 0 10px 10px 10px;
                                        }
                                    </style>
                                
                                <%--<asp:UpdatePanel ID="UpdatePanel1" runat="server">
                                    <ContentTemplate>--%>
                                        <table width="95%">
                                             
                                            <tr>
                                                <td align="center">
                                                    <table width="100%" class="table">
                                                            <tr><td colspan="6" style="height:20px;"></td></tr>
                                                        <tr>
                                                            <td width="14%" align="right" style="padding-left: 50px;">
                                                                Receive Type
                                                            </td>
                                                            <td width="1%" align="center">
                                                                :
                                                            </td>
                                                            <td align="left" width="39%">
                                                                New Supplier Order (SO)
                                                                <asp:RadioButtonList ID="radioPOtype" Visible="false" runat="server" AutoPostBack="true"
                                                                    RepeatDirection="Horizontal" OnSelectedIndexChanged="radioPOtype_SelectedIndexChanged"
                                                                    Font-Size="11px" Width="100%">
                                                                    <asp:ListItem Value="0" Selected="True">Receive Product</asp:ListItem>
                                                                    <%-- <asp:ListItem Value="1">OLD PO (Append)</asp:ListItem>--%>
                                                                </asp:RadioButtonList>
                                                            </td>
                                                            <td align="right" style="padding-left: 50px;">
                                                                Receive In (Warehouse)<span class="style1">*</span>
                                                            </td>
                                                            <td align="center">
                                                                :
                                                            </td>
                                                            <td align="left">
                                                                <asp:DropDownList ID="ddlwarehouse" runat="server" Font-Size="12px" Width="200px">
                                                                </asp:DropDownList>
                                                            </td>
                                                        </tr>
                                                        <tr >
                                                            
                                                            <td align="right">
                                                                Transfer Via (CNF)<span class="style1">*</span>
                                                            </td>
                                                            <td align="center">
                                                                :
                                                            </td>
                                                            <td align="left">
                                                                <asp:DropDownList ID="ddlMSP" runat="server" AutoPostBack="true" Font-Size="12px"
                                                                    Width="200px" OnSelectedIndexChanged="ddlMSP_SelectedIndexChanged">
                                                                </asp:DropDownList>
                                                            </td>
                                                            <td align="right">Franchisee</td>
                                                            <td align="center">:</td>
                                                            <td align="left">
                                                                <asp:DropDownList ID="ddlDSPMSP" runat="server" Font-Size="12px" Width="200px" AutoPostBack="true" OnSelectedIndexChanged="ddlDSPMSP_SelectedIndexChanged"></asp:DropDownList>
                                                            </td>
                                                            
                                                        </tr>
                                                        <tr>
                                                            <td align="right" style="padding-left: 50px;">
                                                                Transfer To (SP)<span class="style1">*</span>
                                                            </td>
                                                            <td align="center">
                                                                :
                                                            </td>
                                                            <td align="left">
                                                                <asp:DropDownList ID="ddlbranch" runat="server" Font-Size="12px" Width="200px"></asp:DropDownList>
                                                            </td>
                                                        </tr>
                                                        <tr style="display:none">
                                                            <td align="right" width="10%">
                                                            <asp:Label ID="lblVendorORpo" runat="server"></asp:Label>
                                                            <span class="style1">*</span>
                                                        </td>
                                                        <td align="center" width="1%"  style="display:none;">
                                                            :
                                                        </td>
                                                        <td align="left" width="35%"  style="display:none;">
                                                            <asp:DropDownList ID="ddvendor" Width="200px" Font-Size="12px" runat="server">
                                                            </asp:DropDownList>
                                                            <asp:DropDownList ID="ddlpo" Width="200px" Font-Size="12px" Visible="false" runat="server">
                                                            </asp:DropDownList>
                                                        </td>
                                                        </tr>
                                                        <tr><td colspan="6" style="height:20px;"></td></tr>
                                                    </table>
                                                </td>
                                            </tr>
                                            <tr>
                                                <td align="center">
                                                    <%-- <table width="100%" class="table">--%>
                                                    <table width="100%">
                                                        <tr>
                                                            <td>
                                                                <table width="98%">
                                                                    <tr>
                                                                        <td align="left" style="Font-Size:8pt;">
                                                                            <asp:Label ID="lblRemark" runat="server" Font-Size="8pt" Text="Enter existing product name  and genearte the New Receive Challan, Receive Note,TO & TO Receive Note."></asp:Label><br />
                                                                            Date Format : dd/MM/yyyy, W Cost : Warehouse Cost, S Cost : Supplier Cost
                                                                        </td>
                                                                        <td align="right" style="height: 30px; padding-right: 10px;">
                                                                            <asp:ImageButton ID="ImbAddnew" runat="server" Width="40px" Height="20px" ImageUrl="~/Images/More.png"
                                                                                OnClick="ImbAddnew_Click" />
                                                                        </td>
                                                                    </tr>
                                                                </table>
                                                            </td>
                                                        </tr>
                                                        <tr>
                                                            <td>
                                                                <asp:GridView ID="GrdDoc" runat="server" AutoGenerateColumns="false" ShowFooter="true"
                                                                    Width="98%" OnRowCommand="GrdDoc_RowCommand" OnRowDeleting="GrdDoc_RowDeleting"
                                                                    OnRowUpdating="GrdDoc_RowUpdating">
                                                                    <Columns>
                                                                        <asp:TemplateField HeaderText="S.No.">
                                                                            <ItemTemplate>
                                                                                <asp:Label ID="lbl1" runat="server" Text='<%#Container.DataItemIndex+1 %>'></asp:Label>
                                                                                <asp:Label ID="slno" runat="server" Visible="false" Text='<%# Eval("SNo")%>'></asp:Label>
                                                                            </ItemTemplate>
                                                                            <HeaderStyle HorizontalAlign="Center" />
                                                                            <ItemStyle HorizontalAlign="Left" />
                                                                            <FooterTemplate>
                                                                                S.No.</FooterTemplate>
                                                                        </asp:TemplateField>
                                                                      <%--  <asp:TemplateField HeaderText="Supplier Name">
                                                                            <ItemTemplate>
                                                                                <asp:Label ID="lblVendorname" runat="server" Text='<%# Eval("Vname") %>'></asp:Label>
                                                                            </ItemTemplate>
                                                                            <HeaderStyle HorizontalAlign="Center" />
                                                                            <ItemStyle HorizontalAlign="Left" />
                                                                            <FooterTemplate>
                                                                                Supplier Name</FooterTemplate>
                                                                        </asp:TemplateField>
                                                                        <asp:TemplateField HeaderText="Recieve In">
                                                                            <ItemTemplate>
                                                                                <asp:Label ID="lblWareName" runat="server" Text='<%# Eval("WRName") %>'></asp:Label>
                                                                            </ItemTemplate>
                                                                            <HeaderStyle HorizontalAlign="Center" />
                                                                            <ItemStyle HorizontalAlign="Left" />
                                                                            <FooterTemplate>
                                                                                Recieve In</FooterTemplate>
                                                                        </asp:TemplateField>
                                                                        <asp:TemplateField HeaderText="Transfer To">
                                                                            <ItemTemplate>
                                                                                <asp:Label ID="lblBranchName" runat="server" Text='<%# Eval("BRName") %>'></asp:Label>
                                                                            </ItemTemplate>
                                                                            <HeaderStyle HorizontalAlign="Center" />
                                                                            <ItemStyle HorizontalAlign="Left" />
                                                                            <FooterTemplate>
                                                                                Transfer To</FooterTemplate>
                                                                        </asp:TemplateField>--%>
                                                                        <asp:TemplateField HeaderText="SKU No.">
                                                                            <ItemTemplate>
                                                                                <asp:TextBox ID="txtskuno" runat="server" TabIndex='<%# TabIndexOfSKUno %>' Font-Size="11px"
                                                                                    Text='<%# Eval("pcode") %>' placeholder="Type SKU No./Scan BARCODE" AutoPostBack="true"
                                                                                    Width="80px" OnTextChanged="txtskuno_TextChanged"></asp:TextBox>
                                                                                <cc1:AutoCompleteExtender ID="AutoCompleteExtender5" runat="server" TargetControlID="txtskuno"
                                                                                    MinimumPrefixLength="1" EnableCaching="true" CompletionSetCount="1" CompletionInterval="1000"
                                                                                    ServiceMethod="GetSku" CompletionListCssClass="completionList" CompletionListHighlightedItemCssClass="itemHighlighted"
                                                                                    CompletionListItemCssClass="listItem">
                                                                                </cc1:AutoCompleteExtender>
                                                                            </ItemTemplate>
                                                                            <HeaderStyle HorizontalAlign="Center" />
                                                                            <ItemStyle HorizontalAlign="Left" />
                                                                            <FooterTemplate>
                                                                                SKU No.</FooterTemplate>
                                                                        </asp:TemplateField>
                                                                        <asp:TemplateField HeaderText="Product Name*">
                                                                            <ItemTemplate>
                                                                                <asp:TextBox ID="txtproductname" TabIndex='<%# TabIndexOfpname %>' runat="server"
                                                                                    Font-Size="11px" Text='<%# Eval("pname") %>' placeholder="Type Product Name" AutoPostBack="true"
                                                                                    OnTextChanged="txtproductname_TextChanged" Width="180px"></asp:TextBox>
                                                                                <cc1:AutoCompleteExtender ID="AutoCompleteExtender6" runat="server" TargetControlID="txtproductname"
                                                                                    MinimumPrefixLength="1" EnableCaching="true" CompletionSetCount="1" CompletionInterval="1000"
                                                                                    ServiceMethod="GetPname" CompletionListCssClass="completionList" CompletionListHighlightedItemCssClass="itemHighlighted"
                                                                                    CompletionListItemCssClass="listItem">
                                                                                </cc1:AutoCompleteExtender>
                                                                            </ItemTemplate>
                                                                            <HeaderStyle HorizontalAlign="Center" ForeColor="Red" />
                                                                            <ItemStyle HorizontalAlign="Left" />
                                                                            <FooterTemplate>
                                                                                Product Name*</FooterTemplate>
                                                                            <FooterStyle HorizontalAlign="Center" ForeColor="Red" />
                                                                        </asp:TemplateField>

                                                                          <asp:TemplateField HeaderText="S Cost*">
                                                                            <ItemTemplate>
                                                                                <asp:TextBox ID="txtVCOST" runat="server" TabIndex='<%# TabIndexOfVCOST %>' Font-Size="11px"
                                                                                    Text='<%# Eval("VCOST","{0:f}") %>' Width="60px"></asp:TextBox>
                                                                                <cc1:FilteredTextBoxExtender ID="FilteredTextBoxExtender109" runat="server" TargetControlID="txtVCOST"
                                                                                    ValidChars=".0123456789">
                                                                                </cc1:FilteredTextBoxExtender>
                                                                            </ItemTemplate>
                                                                            <HeaderStyle HorizontalAlign="Center" ForeColor="Red"/>
                                                                            <ItemStyle HorizontalAlign="Left" />
                                                                            <FooterTemplate>
                                                                                S Cost*</FooterTemplate>
                                                                            <FooterStyle HorizontalAlign="Center" ForeColor="Red" />
                                                                        </asp:TemplateField>

                                                                        <asp:TemplateField HeaderText="W Cost*">
                                                                            <ItemTemplate>
                                                                                <asp:TextBox ID="txtmrp" runat="server" TabIndex='<%# TabIndexOfMRP %>' Font-Size="11px"
                                                                                    Text='<%# Eval("MRP","{0:f}") %>' Width="60px"></asp:TextBox>
                                                                                <cc1:FilteredTextBoxExtender ID="FilteredTextBoxExtender19" runat="server" TargetControlID="txtmrp"
                                                                                    ValidChars=".0123456789">
                                                                                </cc1:FilteredTextBoxExtender>
                                                                            </ItemTemplate>
                                                                            <HeaderStyle HorizontalAlign="Center" ForeColor="Red" />
                                                                            <ItemStyle HorizontalAlign="Left" />
                                                                            <FooterTemplate>
                                                                                W Cost*</FooterTemplate>
                                                                            <FooterStyle HorizontalAlign="Center" ForeColor="Red"/>
                                                                        </asp:TemplateField>
                                                                        <asp:TemplateField HeaderText="BA*">
                                                                            <ItemTemplate>
                                                                                <asp:TextBox ID="txtoffer" runat="server" TabIndex='<%# TabIndexOfoffer %>' Font-Size="11px"
                                                                                    Text='<%# Eval("OfferP","{0:f}") %>' Width="60px"></asp:TextBox>
                                                                                <cc1:FilteredTextBoxExtender ID="FilteredTextBoxExtender9" runat="server" TargetControlID="txtoffer"
                                                                                    ValidChars=".0123456789">
                                                                                </cc1:FilteredTextBoxExtender>
                                                                            </ItemTemplate>
                                                                            <HeaderStyle HorizontalAlign="Center" ForeColor="Red" />
                                                                            <ItemStyle HorizontalAlign="Left" />
                                                                            <FooterTemplate>
                                                                                DP*</FooterTemplate>
                                                                            <FooterStyle HorizontalAlign="Center" ForeColor="Red" />
                                                                        </asp:TemplateField>
                                                                        <asp:TemplateField HeaderText="Business*">
                                                                            <ItemTemplate>
                                                                                <asp:TextBox ID="txtME" runat="server" TabIndex='<%# TabIndexOfME %>' Font-Size="11px"
                                                                                    Text='<%# Eval("ME","{0:f}") %>' Width="60px"> </asp:TextBox>
                                                                                <cc1:FilteredTextBoxExtender ID="FilteredTextBoxExtender6" runat="server" TargetControlID="txtME"
                                                                                    ValidChars=".0123456789">
                                                                                </cc1:FilteredTextBoxExtender>
                                                                            </ItemTemplate>
                                                                            <HeaderStyle HorizontalAlign="Center" ForeColor="Red" />
                                                                            <ItemStyle HorizontalAlign="Left" />
                                                                            <FooterTemplate>
                                                                                Business*</FooterTemplate>
                                                                            <FooterStyle HorizontalAlign="Center" ForeColor="Red" />
                                                                        </asp:TemplateField>
                                                                        <asp:TemplateField HeaderText="Batch No.">
                                                                            <ItemTemplate>
                                                                                <asp:TextBox ID="txtbatchno" runat="server" TabIndex='<%# TabIndexOfBatchNO %>' Font-Size="11px"
                                                                                    Text='<%# Eval("BatchNo","{0:f}") %>' Width="60px"> </asp:TextBox>
                                                                            </ItemTemplate>
                                                                            <HeaderStyle HorizontalAlign="Center" ForeColor="Red" />
                                                                            <ItemStyle HorizontalAlign="Left" />
                                                                            <FooterTemplate>
                                                                                Batch No.</FooterTemplate>
                                                                            <FooterStyle HorizontalAlign="Center" ForeColor="Red" />
                                                                        </asp:TemplateField>
                                                                        <asp:TemplateField HeaderText="Mft. Date*">
                                                                            <ItemTemplate>
                                                                                <asp:TextBox ID="txtManuFTure" runat="server" TabIndex='<%# TabIndexOfManuFture %>'
                                                                                    Font-Size="11px" Text='<%# Eval("ManuFTD","{0:dd/MM/yyyy}") %>' Width="60px"> </asp:TextBox>
                                                                            </ItemTemplate>
                                                                            <HeaderStyle HorizontalAlign="Center" ForeColor="Red" />
                                                                            <ItemStyle HorizontalAlign="Left" />
                                                                            <FooterTemplate>
                                                                                Mft. Date*</FooterTemplate>
                                                                            <FooterStyle HorizontalAlign="Center" ForeColor="Red" />
                                                                        </asp:TemplateField>
                                                                        <asp:TemplateField HeaderText="Exp. Date*">
                                                                            <ItemTemplate>
                                                                                <asp:TextBox ID="txtExpDate" runat="server" TabIndex='<%# TabIndexOfExpDate %>' Font-Size="11px"
                                                                                    Text='<%# Eval("ExpiryDate","{0:dd/MM/yyyy}") %>' Width="60px"> </asp:TextBox>
                                                                            </ItemTemplate>
                                                                            <HeaderStyle HorizontalAlign="Center" ForeColor="Red" />
                                                                            <ItemStyle HorizontalAlign="Left" />
                                                                            <FooterTemplate>
                                                                                Exp. Date*</FooterTemplate>
                                                                            <FooterStyle HorizontalAlign="Center" ForeColor="Red" />
                                                                        </asp:TemplateField>
                                                                        <asp:TemplateField HeaderText="Quantity*">
                                                                            <ItemTemplate>
                                                                                <asp:TextBox ID="txtqty" runat="server" TabIndex='<%# TabIndexOfqty %>' Font-Size="11px"
                                                                                    AutoPostBack="true" Text='<%# Eval("Qty") %>' Width="60px" OnTextChanged="txtqty_TextChanged"></asp:TextBox>
                                                                                <cc1:FilteredTextBoxExtender ID="FilteredTextBoxExtender4" runat="server" TargetControlID="txtqty"
                                                                                    ValidChars="0123456789">
                                                                                </cc1:FilteredTextBoxExtender>
                                                                            </ItemTemplate>
                                                                            <HeaderStyle HorizontalAlign="Center" ForeColor="Red" />
                                                                            <ItemStyle HorizontalAlign="Left" />
                                                                            <FooterTemplate>
                                                                                Quantity*</FooterTemplate>
                                                                            <FooterStyle HorizontalAlign="Center" ForeColor="Red" />
                                                                        </asp:TemplateField>
                                                                        <asp:TemplateField HeaderText="Delete">
                                                                            <ItemTemplate>
                                                                                <asp:ImageButton ID="imgbtn" TabIndex='<%# TabIndexOfdelete %>' runat="server" Height="30"
                                                                                    ImageUrl="~/BOA/Images/Message_Error.png" OnClientClick="return confirm('Are you sure want to Remove this product?');"
                                                                                    CommandName="Delete" CommandArgument='<%# Eval("SNo")%>' />
                                                                            </ItemTemplate>
                                                                            <HeaderStyle HorizontalAlign="Center" />
                                                                            <ItemStyle HorizontalAlign="Center" />
                                                                        </asp:TemplateField>
                                                                    </Columns>
                                                                    <FooterStyle Wrap="False" Font-Names="Cambria" Font-Size="10px" BackColor="#CAEEF3"
                                                                        HorizontalAlign="Center" Height="25px" />
                                                                    <HeaderStyle Wrap="False" Font-Names="Cambria" Font-Size="10px" BackColor="#CAEEF3"
                                                                        Height="25px" />
                                                                    <PagerStyle HorizontalAlign="Right" />
                                                                    <RowStyle Font-Names="Cambria" Font-Size="10px" Height="20px" />
                                                                    <AlternatingRowStyle Font-Names="Cambria" Font-Size="10px" Height="20px" />
                                                                </asp:GridView>
                                                            </td>
                                                        </tr>
                                                        <tr>
                                                            <td>
                                                                <table width="98%">
                                                                    <tr>
                                                                        <td align="left">
                                                                        </td>
                                                                        <td align="right" style="height: 30px; padding-right: 10px;">
                                                                            <asp:ImageButton ID="ImageButton1" TabIndex="9" runat="server" Width="40px" Height="20px"
                                                                                ImageUrl="~/Images/More.png" OnClick="ImbAddnew_Click" />
                                                                        </td>
                                                                    </tr>
                                                                </table>
                                                            </td>
                                                        </tr>
                                                        <tr class="footer" style="display: none;">
                                                            <td>
                                                                <table width="100%">
                                                                    <tr>
                                                                        <td style="width: 100px">
                                                                        </td>
                                                                        <td style="width: 100px">
                                                                        </td>
                                                                        <td style="width: 100px">
                                                                        </td>
                                                                        <td style="width: 100px">
                                                                        </td>
                                                                        <td style="width: 100px">
                                                                        </td>
                                                                        <td style="width: 100px">
                                                                        </td>
                                                                        <td style="width: 100px">
                                                                            <span style="color: White;">Total :</span>
                                                                        </td>
                                                                        <td style="width: 100px">
                                                                            <asp:Label ID="lbltotalhandlingFooter" runat="server" ForeColor="White" Font-Bold="true">0</asp:Label>
                                                                        </td>
                                                                        <td style="width: 100px">
                                                                            <asp:Label ID="lblfootertotal" runat="server" ForeColor="White" Font-Bold="true">0</asp:Label>
                                                                        </td>
                                                                        <td style="width: 50px">
                                                                        </td>
                                                                    </tr>
                                                                </table>
                                                            </td>
                                                        </tr>
                                                        <tr>
                                                            <td align="center" style="height: 20px;">
                                                                <%--<asp:UpdateProgress ID="UpdateProgress1" runat="server" AssociatedUpdatePanelID="UpdatePanel1">
                                                                    <ProgressTemplate>
                                                                        <img src="../image/progress new.gif" />
                                                                    </ProgressTemplate>
                                                                </asp:UpdateProgress>--%>
                                                                <asp:Label ID="lblerror" runat="server" ForeColor="Red" EnableViewState="false"></asp:Label>
                                                            </td>
                                                        </tr>
                                                        <tr>
                                                            <td style="height: 30px;">
                                                                <table id="FIELDSET1" runat="server" style="width: 100%;">
                                                                    <tr>
                                                                        <td colspan="6" style="border-bottom: #389Bc5 1px solid; width: 1000px;">
                                                                            &nbsp; &nbsp;
                                                                        </td>
                                                                    </tr>
                                                                    <tr>
                                                                        <td colspan="6">
                                                                            Receive Challan Details :
                                                                        </td>
                                                                    </tr>
                                                                    <tr>
                                                                        <td colspan="6" align="right" style="width: 100%;">
                                                                            <table id="TB1" cellpadding="0" cellspacing="0" runat="server" style="width: 100%;
                                                                                font-family: Verdana; font-size: x-small; border-bottom: 1px solid">
                                                                                 <tr>
                                                                                    <td align="right" style="width: 80%; border-top: 1px solid #4DA7C4; height: 25px">
                                                                                        <strong>Total Supplier Cost (Rs.) </strong>
                                                                                    </td>
                                                                                    <td align="left" axis="left" style="width: 2%; border-top: 1px solid #4DA7C4;">
                                                                                        :
                                                                                    </td>
                                                                                    <td align="right" colspan="2" style="width: 18%; border-top: 1px solid #4DA7C4;">
                                                                                        <asp:Label ID="lblTotalvcost" runat="server" Text="0.00"></asp:Label>
                                                                                    </td>
                                                                                </tr>
                                                                               
                                                                                 <tr>
                                                                                    <td align="right" style="width: 80%;   height: 25px">
                                                                                        <strong>Total DP (Rs.)</strong>
                                                                                    </td>
                                                                                    <td align="left" axis="left" style="width: 2%; ">
                                                                                        :
                                                                                    </td>
                                                                                    <td align="right" colspan="2" style="width: 18%; ">
                                                                                        <asp:Label ID="lbltotalDP" runat="server" Text="0.00"></asp:Label>
                                                                                    </td>
                                                                                </tr>
                                                                                  <tr>
                                                                                    <td align="right" style="width: 80%;  height: 25px">
                                                                                        <strong>Total W Cost (Rs.)</strong>
                                                                                    </td>
                                                                                    <td align="left" axis="left" style="width: 2%;  ">
                                                                                        :
                                                                                    </td>
                                                                                    <td align="right" colspan="2" style="width: 18%;  ">
                                                                                        <asp:Label ID="lblSubT" runat="server" Text="0.00"></asp:Label>
                                                                                    </td>
                                                                                </tr>
                                                                                <tr style="display: none;">
                                                                                    <td align="right" style="width: 80%; height: 25px">
                                                                                        <asp:Label ID="lblDiscountmsg" runat="server" ForeColor="Red" EnableViewState="false"></asp:Label>
                                                                                        <strong>(-) Discount(%)</strong>
                                                                                    </td>
                                                                                    <td style="width: 2%;" axis="left" align="left">
                                                                                        :
                                                                                    </td>
                                                                                    <td align="left">
                                                                                        <asp:TextBox ID="txtdiscount" runat="server" TabIndex="10" MaxLength="2" Width="75px"
                                                                                            AutoPostBack="true" OnTextChanged="txtdiscount_TextChanged">0</asp:TextBox>
                                                                                        <cc1:FilteredTextBoxExtender ID="FilteredTextBoxExtender1" runat="server" TargetControlID="txtdiscount"
                                                                                            ValidChars="0123456789">
                                                                                        </cc1:FilteredTextBoxExtender>
                                                                                    </td>
                                                                                    <td align="right">
                                                                                        <asp:Label ID="lblDiscount" runat="server" Width="72px">0.00</asp:Label>
                                                                                    </td>
                                                                                </tr>
                                                                                <tr style="display: none;">
                                                                                    <td align="right" style="width: 80%; height: 25px;">
                                                                                        <strong>(+) Taxes</strong>
                                                                                    </td>
                                                                                    <td align="left" axis="left" style="width: 2%;">
                                                                                        :
                                                                                    </td>
                                                                                    <td align="left">
                                                                                        <asp:DropDownList ID="ddtax" runat="server" Width="120px" AutoPostBack="true" TabIndex="11"
                                                                                            OnSelectedIndexChanged="ddtax_SelectedIndexChanged">
                                                                                        </asp:DropDownList>
                                                                                    </td>
                                                                                    <td align="right">
                                                                                        <asp:Label ID="lblTax" runat="server" Text="0.00"></asp:Label>
                                                                                    </td>
                                                                                </tr>
                                                                                 <tr style="display: none;">
                                                                                    <td align="right" style="width: 80%; height: 25px">
                                                                                        <strong style="color: Blue;">Total Net&nbsp; </strong>
                                                                                    </td>
                                                                                    <td style="width: 2%;" axis="left" align="left">
                                                                                        :
                                                                                    </td>
                                                                                    <td align="right" colspan="2" style="width: 18%;">
                                                                                        <asp:Label ID="lbltotalnet" runat="server" Width="71px">0.00</asp:Label>
                                                                                    </td>
                                                                                </tr>
                                                                                <tr>
                                                                                    <td align="right" style="width: 80%; height: 25px">
                                                                                        <strong>Handling Charge&nbsp; </strong>
                                                                                    </td>
                                                                                    <td style="width: 2%;" axis="left" align="left">
                                                                                        :
                                                                                    </td>
                                                                                    <td align="right" colspan="2" style="width: 18%;">
                                                                                        <asp:TextBox ID="txthandling" runat="server" AutoPostBack="true"  Width="70px" 
                                                                                            ontextchanged="txthandling_TextChanged">0</asp:TextBox>
                                                                                        <cc1:FilteredTextBoxExtender ID="FilteredTextBoxExtender2" runat="server" TargetControlID="txthandling"
                                                                                            ValidChars="0123456789">
                                                                                        </cc1:FilteredTextBoxExtender>
                                                                                    </td>
                                                                                </tr>
                                                                                <tr style="display: none;">
                                                                                    <td align="right" style="width: 70%; height: 25px">
                                                                                        <strong>Price Adjustment&nbsp; </strong>
                                                                                    </td>
                                                                                    <td style="width: 2%;" axis="left" align="left">
                                                                                        :
                                                                                    </td>
                                                                                    <td align="left" style="width: 15%;">
                                                                                        <table width="100%;" style="background: #DDDDD7;">
                                                                                            <tr>
                                                                                                <td style="width: 50%;">
                                                                                                    <asp:TextBox ID="txtpriceadjust" TabIndex="12" runat="server" Width="75px">0</asp:TextBox>
                                                                                                    <cc1:FilteredTextBoxExtender ID="FilteredTextBoxExtender3" runat="server" TargetControlID="txtpriceadjust"
                                                                                                        ValidChars="0123456789">
                                                                                                    </cc1:FilteredTextBoxExtender>
                                                                                                </td>
                                                                                                <td style="width: 50%;">
                                                                                                    &nbsp;&nbsp;<asp:ImageButton ID="imageplus" runat="server" TabIndex="13" ImageUrl="~/images/closed.gif"
                                                                                                        OnClick="imageplus_Click" />
                                                                                                    &nbsp;
                                                                                                    <asp:ImageButton ID="imageminus" runat="server" TabIndex="14" ImageUrl="~/images/icon_minus.png"
                                                                                                        OnClick="imageminus_Click" />
                                                                                                </td>
                                                                                            </tr>
                                                                                        </table>
                                                                                    </td>
                                                                                    <td align="right">
                                                                                        <asp:Label ID="lbladjust" runat="server" Text="0.00"></asp:Label>
                                                                                    </td>
                                                                                </tr>
                                                                                <tr>
                                                                                    <td align="right" style="width: 80%; height: 25px">
                                                                                    </td>
                                                                                    <td style="width: 2%;" axis="left" align="left">
                                                                                    </td>
                                                                                    <td align="right" colspan="2">
                                                                                    </td>
                                                                                </tr>
                                                                                <tr>
                                                                                    <td align="right" style="width: 80%; height: 25px">
                                                                                        <strong>Grand Total</strong>
                                                                                    </td>
                                                                                    <td style="width: 2%;" axis="left" align="left">
                                                                                        :
                                                                                    </td>
                                                                                    <td align="right" colspan="2" style="width: 18%; color: Black">
                                                                                        <asp:Label ID="lblGT" runat="server" Width="71px">0.00</asp:Label>
                                                                                    </td>
                                                                                </tr>
                                                                            </table>
                                                                        </td>
                                                                    </tr>
                                                                    <tr style="background: #DDDDD7; border: 1px solid #DDDDD7; height: 25px; font-weight: bold;">
                                                                        <td colspan="6">
                                                                        </td>
                                                                    </tr>
                                                                    <tr>
                                                                        <td align="center" colspan="6">
                                                                            <table width="100%">
                                                                                <tr>
                                                                                    <td align="right" style="height: 5px" colspan="6">
                                                                                        &nbsp;
                                                                                    </td>
                                                                                </tr>
                                                                                <tr>
                                                                                    <td align="right" style="width: 100px; height: 32px">
                                                                                        <span style="color: Red;">*</span>Remark
                                                                                    </td>
                                                                                    <td style="width: 3px; height: 32px">
                                                                                        :
                                                                                    </td>
                                                                                    <td align="left" style="width: 100px; height: 32px">
                                                                                        <asp:TextBox ID="txtremark" runat="server" TabIndex="15" TextMode="MultiLine" Width="200px"
                                                                                            Height="80px"></asp:TextBox>
                                                                                    </td>
                                                                                    <td align="right" style="width: 150px; height: 32px">
                                                                                        <span style="color: Red;">*</span>Term &amp; Condition
                                                                                    </td>
                                                                                    <td style="width: 3px; height: 32px">
                                                                                        :
                                                                                    </td>
                                                                                    <td align="left" style="width: 100px; height: 32px">
                                                                                        <asp:TextBox ID="txtTerms" runat="server" TabIndex="16" TextMode="MultiLine" Width="200px"
                                                                                            Height="80px"></asp:TextBox>
                                                                                    </td>
                                                                                </tr>
                                                                            </table>
                                                                        </td>
                                                                    </tr>
                                                                    <tr>
                                                                        <td align="center" colspan="6">
                                                                            &nbsp;<asp:Label ID="lblMsg" runat="server" ForeColor="#C00000" EnableViewState="false"></asp:Label>
                                                                        </td>
                                                                    </tr>
                                                                    <tr>
                                                                        <td align="center" colspan="6">
                                                                            <asp:ValidationSummary ID="ValidationSummary1" runat="server" ShowMessageBox="True"
                                                                                ShowSummary="False" ValidationGroup="g1" />
                                                                        </td>
                                                                    </tr>
                                                                    <tr>
                                                                        <td align="center" colspan="6" style="height: 25px;">
                                                                            <asp:HiddenField ID="HiddenField1" runat="server" />
                                                                            
                                                                            <asp:ImageButton ID="btnsubmit" runat="server" style="width:100px!important;" ImageUrl="~/images/but_save.gif" Text="Submit" OnClick="btnsubmit_Click" TabIndex="10"></asp:ImageButton>
                                                                            &nbsp;
                                                                            <asp:ImageButton ID="btncancel1" runat="server" style="width:100px!important;" ImageURL="../images/but_cancel.GIF" OnClick="btncancel1_Click" TabIndex="18"></asp:ImageButton>
                                                                           <%-- <asp:Button ID="btnsubmit" runat="server" Text="Submit" CssClass="btn btn-success"
                                                                                OnClick="btnsubmit_Click" TabIndex="10" OnClientClick="return validate()" />
                                                                            <asp:Button ID="btncancel1" runat="server" Text="Reset" CssClass="btn btn-inverse"
                                                                                OnClick="btncancel1_Click" TabIndex="18" />--%>
                                                                        </td>
                                                                    </tr>
                                                                </table>
                                                            </td>
                                                        </tr>
                                                    </table>
                                                </td>
                                            </tr>
                                        </table>
                                    <%--</ContentTemplate>
                                </asp:UpdatePanel>--%>
                            </div>
                        </div>
                                    </div>
                                </div>
                            </div>
                            </div>
                        </div>
                    </div>
                </div>
          </div>
</asp:Content>

