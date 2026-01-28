<%@ Page Title="" Language="C#" MasterPageFile="~/BOA/AdminMaster.master" AutoEventWireup="true"
    CodeFile="Combomaster.aspx.cs" Inherits="HO_Combotest" %>

<%@ Register Assembly="Moxiecode.TinyMCE" Namespace="Moxiecode.TinyMCE.Web" TagPrefix="tinymce" %>
<%@ Register TagPrefix="cc" Namespace="Winthusiasm.HtmlEditor" Assembly="Winthusiasm.HtmlEditor" %>
<%@ Register Assembly="AjaxControlToolkit" Namespace="AjaxControlToolkit" TagPrefix="cc1" %>
<%@ Register Assembly="System.Web, Version=4.0.0.0, Culture=neutral, PublicKeyToken=b03f5f7f11d50a3a"
    Namespace="System.Web.UI" TagPrefix="cc2" %>
<script runat="server">
</script>
<asp:Content ContentPlaceHolderID="head" runat="server" ID="cc">
    <script type="text/javascript">
        function validation() {
            var chkStatus1 = document.getElementById('<%=chekfree.ClientID%>');

            if (chkStatus1.checked) {

                //document.getElementById('<%=txtMRP.ClientID%>').value = "0.0";
                document.getElementById('<%=txtofferprice.ClientID%>').value = "0.0";

                document.getElementById('<%=txtme.ClientID%>').value = "0.0";

                document.getElementById('<%=txttotalsubscriptionprice.ClientID%>').value = "0.0";

            }
            else {
                //document.getElementById('<%=txtMRP.ClientID%>').value = document.getElementById('<%=txtMRPM.ClientID%>').value;
                document.getElementById('<%=txtofferprice.ClientID%>').value = document.getElementById('<%=txtofferpriceM.ClientID%>').value;
                document.getElementById('<%=txtme.ClientID%>').value = document.getElementById('<%=txtmeM.ClientID%>').value;
                document.getElementById('<%=txttotalsubscriptionprice.ClientID%>').value = document.getElementById('<%=txttotalsubscriptionpriceM.ClientID%>').value;

                document.getElementById("txttotalsubscriptionprice.ClientID").disabled = 'false';
                pretxttotalsubscriptionprice.disabled = false;
                var pretxtme = document.getElementById("txtme.ClientID");
                pretxtme.disabled = false;
                var pretxtofferprice = document.getElementById("txtofferprice.ClientID");
                pretxtofferprice.disabled = false;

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
    </style>
    <script language="javascript" type="text/javascript">
          function valid() {

      
              if (document.getElementById('<%=txtcomboname.ClientID%>').value == "")
          {
              alert("Please Enter Combo Name !!");
              document.getElementById('<%=txtcomboname.ClientID%>').focus();
              return false;
          }

           if(document.getElementById('<%=txtcombomrp.ClientID %>').value =="")
          {
             alert("Please Enter Combo MRP !!");
             document.getElementById('<%=txtcombomrp.ClientID %>').focus();
             return false;
          }
          
           if (document.getElementById('<%=txtcombome.ClientID%>').value == "")
          {
              alert("Please Enter Combo ME !!");
            document.getElementById('<%=txtcombome.ClientID%>').focus();
              return false;
          }
             if (document.getElementById('<%=txtcomboofferprice.ClientID%>').value == "")
          {
              alert("Please Enter Combo Discount !!");
            document.getElementById('<%=txtcomboofferprice.ClientID%>').focus();
              return false;
          }

          function IsNumeric(sText) {
              var ValidChars = "0123456789.";
              var IsNumber = true;
              var Char;
              for (i = 0; i < sText.length && IsNumber == true; i++) {
                  Char = sText.charAt(i);
                  if (ValidChars.indexOf(Char) == -1) {
                      IsNumber = false;
                  }
              }
              return IsNumber;
          }
    </script>
    <script language="javascript" type="text/javascript">
              function alphanumeric_only(e) {
                  var keycode;

                  if (window.event) keycode = window.event.keyCode;
                  else if (event) keycode = event.keyCode;

                  else if (e) keycode = e.which;
                  else return true; if ((keycode >= 45 && keycode <= 57) || (keycode >= 65 && keycode <= 90) || (keycode >= 97 && keycode <= 122) || (keycode == 32)) {
                      return true;

                  }

                  else {
                      return false;

                  }
                  return true;

              }
    </script>
</asp:Content>
<asp:Content ID="Content1" ContentPlaceHolderID="ContentPlaceHolder1" runat="Server">
    <asp:ScriptManager ID="sm1" runat="server"></asp:ScriptManager>
    
   <div class="main-content">
        <div class="breadcrumbs">
            <ul>
                <li><a href="Default.aspx" title="">Home</a></li>
                <li><a href="#" title="">Product Manager</a></li>
                <li><a href="#" title="">Manage Combo</a></li>
            </ul>
        </div>
        <div class="heading-sec">
            <div class="row">
                <div class="col-md-4 column">
                    <div class="heading-profile">
                        <h2>Manage Combo</h2>
                        <span>Manage your combo packages</span>
                    </div>
                </div>
                <div class="col-md-8 column hidden">
                    <div class="top-bar-chart">
                        <div class="quick-report">
                            <div class="quick-report-infos">
                                <p>Total Business</p>
                                <h3><%= Session["A_CurrencySymbol"]%>
                                    <asp:Label ID="lblTotalAmount" runat="server" Text="XXXXX"></asp:Label></h3>
                            </div>
                            <span class="bar2">5,7,4,6,9,10,13,6,5,4,7,6,5,3</span>
                        </div>
                        <div class="quick-report">
                            <div class="quick-report-infos">
                                <p>Amount Distributed</p>
                                <h3><%= Session["A_CurrencySymbol"]%>
                                    <asp:Label ID="lblAmountDistributed" runat="server" Text="XXXXX"></asp:Label></h3>

                            </div>
                            <span class="bar">2,3,7,4,6,9,5,4,3,4,6,4,2</span>
                        </div>
                    </div>
                    <!-- Top Bar Chart -->
                </div>
            </div>
        </div>
        <!-- Top Bar Chart -->


    <asp:UpdatePanel ID="UpdatePanel1" runat="server">
        <ContentTemplate>
            <div id="contentPane" class="content_pane_cont" align="center" style="font-size: 12px">
                <table id="tblgrid" runat="server" align="center" width="100%">
                    <tr>
                        <td align="left" colspan="3">
                            <asp:ImageButton ID="Button3" runat="server" CssClass="button" OnClick="Button3_Click"
                                Text="Create" ImageUrl="~/images/create.gif" />
                        </td>
                    </tr>
                    <tr>
                        <td align="center" style="height: 30px" colspan="3">
                            <asp:UpdateProgress ID="UpdateProgress1" AssociatedUpdatePanelID="UpdatePanel1" runat="server">
                                <ProgressTemplate>
                                    <img src="../image/progress new.gif" />
                                </ProgressTemplate>
                            </asp:UpdateProgress>
                        </td>
                    </tr>
                    <tr>
                        <td align="center" colspan="3">
                            <br />
                            <table id="productC" runat="server" visible="false" class="infoTable" style="width: 95%;
                                border: 1px solid #0099CC; box-shadow: inset 0px 0px 8px #90B6D8; border-radius: 10px;"
                                align="center">
                                <tr>
                                    <td style="border-bottom: #389Bc5 1px solid;" class="tableHeading" colspan="6">
                                        &nbsp; &nbsp; Add Product In Combo
                                    </td>
                                </tr>
                                <tr>
                                    <td align="center" colspan="6">
                                        <asp:Label ID="lblStatus" runat="server" EnableViewState="false" CssClass="lblStatus"
                                            Font-Size="10pt"></asp:Label>
                                    </td>
                                </tr>
                                <tr>
                                    <td colspan="6">
                                        <table style="width: 100%" cellspacing="0" cellpadding="0" align="center">
                                            <tr>
                                                <td colspan="6" style="height: 15px;">
                                                </td>
                                            </tr>
                                            <tr>
                                                <td align="right" style="width: 18%; height: 25px;">
                                                    Product Name<span style="color: Red">*</span>
                                                </td>
                                                <td align="center" style="width: 2%; height: 25px;">
                                                    :
                                                </td>
                                                <td align="left" style="height: 25px;">
                                                    <asp:TextBox ID="txtpname" runat="server" placeholder="Type Product Name" AutoPostBack="true"
                                                        Width="280px" Font-Size="10px" TabIndex="3" Style="text-transform: uppercase;"
                                                        OnTextChanged="txtskucode_TextChanged"></asp:TextBox>
                                                    <cc1:AutoCompleteExtender ServiceMethod="getproductList" MinimumPrefixLength="2"
                                                        CompletionInterval="100" EnableCaching="false" CompletionSetCount="10" TargetControlID="txtpname"
                                                        UseContextKey="true" ID="AutoCompleteExtender1" runat="server" FirstRowSelected="false"
                                                        CompletionListCssClass="completionList" CompletionListHighlightedItemCssClass="itemHighlighted"
                                                        CompletionListItemCssClass="listItem">
                                                    </cc1:AutoCompleteExtender>
                                                    <span id="error" style="color: Red; display: none">* Special Characters not allowed
                                                    </span>
                                                </td>
                                                <td align="right" style="width: 18%; height: 25px;">
                                                    Barcode<span style="color: Red">*</span>
                                                </td>
                                                <td align="center" style="width: 2%; height: 25px;">
                                                    :
                                                </td>
                                                <td align="left" style="width: 25%; height: 40px;">
                                                    <asp:TextBox ID="txtbarcode" placeholder="Scan BARCODE" runat="server" Width="150px"
                                                        AutoPostBack="true" Font-Size="10px" OnTextChanged="txtbarcode_TextChanged"></asp:TextBox>
                                                </td>
                                            </tr>
                                            <tr>
                                                <td align="right" style="width: 18%; height: 25px;">
                                                    SKU No.<span style="color: Red">*</span>
                                                </td>
                                                <td align="center" style="width: 2%; height: 25px;">
                                                    :
                                                </td>
                                                <td align="left" style="width: 25%; height: 25px;">
                                                    <asp:TextBox ID="txtskuno" placeholder="Type SKU No." AutoPostBack="true" runat="server"
                                                        Width="150px" Font-Size="10px" OnTextChanged="txtskuno_TextChanged" Style="height: 19px"></asp:TextBox>
                                                    <cc1:AutoCompleteExtender ServiceMethod="GetSKUNOList" MinimumPrefixLength="2" CompletionInterval="100"
                                                        EnableCaching="false" CompletionSetCount="10" TargetControlID="txtskuno" UseContextKey="true"
                                                        ID="AutoCompleteExtender2" runat="server" FirstRowSelected="false" CompletionListCssClass="completionList"
                                                        CompletionListHighlightedItemCssClass="itemHighlighted" CompletionListItemCssClass="listItem">
                                                    </cc1:AutoCompleteExtender>
                                                </td>
                                                <td align="right" style="width: 18%; height: 25px;">
                                                    As Free Product
                                                </td>
                                                <td align="center" style="width: 2%; height: 25px;">
                                                    :
                                                </td>
                                                <td align="left" style="width: 25%; height: 40px;">
                                                    <%--<input type="checkbox" name="chekfree" id="chekfree" />--%>
                                                    <asp:CheckBox ID="chekfree" runat="server" OnClick="return validation();" />
                                                </td>
                                            </tr>
                                            <tr>
                                                <td style="border-bottom: #389Bc5 1px solid; border-top: #389Bc5 1px solid;" class="tableHeading"
                                                    align="center" colspan="3">
                                                    Current Values
                                                </td>
                                                <td style="border-bottom: #389Bc5 1px solid; border-top: #389Bc5 1px solid;" class="tableHeading"
                                                    align="center" colspan="3">
                                                    Combo Values
                                                </td>
                                            </tr>
                                            <tr>
                                                <td align="right" style="width: 18%; height: 25px;">
                                                    MRP (Rs.)
                                                </td>
                                                <td align="center" style="width: 2%; height: 25px;">
                                                    :
                                                </td>
                                                <td align="left" style="width: 25%; height: 25px;">
                                                    <asp:TextBox ID="txtMRPM" runat="server" Enabled="false" Font-Size="10px" Text="0.00"
                                                        Width="150px"></asp:TextBox>
                                                </td>
                                                <td align="right" style="width: 18%; height: 25px;">
                                                    MRP (Rs.)<span style="color: Red">*</span>
                                                </td>
                                                <td align="center" style="width: 2%; height: 25px;">
                                                    :
                                                </td>
                                                <td align="left" style="width: 25%; height: 40px;">
                                                    <asp:TextBox ID="txtMRP" runat="server" Font-Size="10px" Enabled="false" Text="0.00"
                                                        Width="150px"></asp:TextBox>
                                                    <cc1:FilteredTextBoxExtender ID="FilteredTextBoxExtender6" runat="server" Enabled="True"
                                                        TargetControlID="txtMRP" ValidChars=".0123456789">
                                                    </cc1:FilteredTextBoxExtender>
                                                </td>
                                            </tr>
                                            <tr>
                                                <td align="right" style="width: 18%; height: 25px;">
                                                    Offer&nbsp; Price (Rs.)
                                                </td>
                                                <td align="center" style="width: 2%; height: 25px;">
                                                    :
                                                </td>
                                                <td align="left" style="width: 25%; height: 40px;">
                                                    <asp:TextBox ID="txtofferpriceM" Text="0" Enabled="false" runat="server" Font-Size="10px"
                                                        Width="150px"></asp:TextBox>
                                                </td>
                                                <td align="right" style="width: 18%; height: 25px;">
                                                    OP (Rs.)
                                                </td>
                                                <td align="center" style="width: 2%; height: 25px;">
                                                    :
                                                </td>
                                                <td align="left" style="width: 25%; height: 25px;">
                                                    <asp:TextBox ID="txtofferprice" Text="0.00" Enabled="true" runat="server" Font-Size="10px"
                                                        Width="150px"></asp:TextBox>
                                                    <cc1:FilteredTextBoxExtender ID="FilteredTextBoxExtender8" runat="server" TargetControlID="txtofferprice"
                                                        ValidChars=".0123456789" Enabled="True">
                                                    </cc1:FilteredTextBoxExtender>
                                                </td>
                                            </tr>
                                            <tr>
                                                <td align="right" style="width: 18%; height: 25px;">
                                                    Subscription Price (SP)&nbsp;(Rs.)
                                                </td>
                                                <td align="center" style="width: 2%; height: 25px;">
                                                    &nbsp;:
                                                </td>
                                                <td align="left" style="width: 25%; height: 40px;">
                                                    <asp:TextBox ID="txttotalsubscriptionpriceM" Text="0" Enabled="false" Font-Size="10px"
                                                        runat="server" Width="150px"></asp:TextBox>
                                                </td>
                                                <td align="right" style="width: 18%; height: 25px;">
                                                    SP&nbsp;(Rs.)
                                                </td>
                                                <td align="center" style="width: 2%; height: 25px;">
                                                    :&nbsp;
                                                </td>
                                                <td align="left" style="width: 25%; height: 25px;">
                                                    <asp:TextBox ID="txttotalsubscriptionprice" Text="0" Font-Size="10px" runat="server"
                                                        Width="150px"></asp:TextBox>
                                                    <cc1:FilteredTextBoxExtender ID="FilteredTextBoxExtender11" runat="server" TargetControlID="txttotalsubscriptionprice"
                                                        ValidChars=".0123456789" Enabled="True">
                                                    </cc1:FilteredTextBoxExtender>
                                                </td>
                                            </tr>
                                            <tr>
                                                <td align="right" style="width: 18%; height: 25px;">
                                                    ME (Rs.)
                                                </td>
                                                <td align="center" style="width: 2%; height: 25px;">
                                                    :
                                                </td>
                                                <td align="left" style="width: 25%; height: 40px;">
                                                    <asp:TextBox ID="txtmeM" Text="0.00" Enabled="false" runat="server" Font-Size="10px"
                                                        Width="150px"></asp:TextBox>
                                                    <cc1:FilteredTextBoxExtender ID="FilteredTextBoxExtender7" runat="server" TargetControlID="txtmeM"
                                                        ValidChars=".0123456789" Enabled="True">
                                                    </cc1:FilteredTextBoxExtender>
                                                </td>
                                                <td align="right" style="width: 18%; height: 25px;">
                                                    ME (Rs.)
                                                </td>
                                                <td align="center" style="width: 2%; height: 25px;">
                                                    :
                                                </td>
                                                <td align="left" style="width: 25%; height: 25px;">
                                                    <asp:TextBox ID="txtme" Text="0.00" Enabled="False" runat="server" Font-Size="10px"
                                                        Width="150px"></asp:TextBox>
                                                    <cc1:FilteredTextBoxExtender ID="FilteredTextBoxExtender5" runat="server" TargetControlID="txtme"
                                                        ValidChars=".0123456789" Enabled="True">
                                                    </cc1:FilteredTextBoxExtender>
                                                </td>
                                            </tr>
                                            <tr>
                                                <td align="right" style="width: 18%; height: 25px;">
                                                    PDP Commission (Rs.)
                                                </td>
                                                <td align="center" style="width: 2%; height: 25px;">
                                                    :
                                                </td>
                                                <td align="left" style="width: 25%; height: 40px;">
                                                    <asp:TextBox ID="txtpdpcommissionM" Text="0.00" Enabled="false" runat="server" Font-Size="10px"
                                                        Width="150px"></asp:TextBox>
                                                    <cc1:FilteredTextBoxExtender ID="FilteredTextBoxExtender10" runat="server" TargetControlID="txtpdpcommissionM"
                                                        ValidChars=".0123456789" Enabled="True">
                                                    </cc1:FilteredTextBoxExtender>
                                                </td>
                                                <td align="right" style="width: 18%; height: 25px;">
                                                    PDP Commission (Rs.)
                                                </td>
                                                <td align="center" style="width: 2%; height: 25px;">
                                                    :
                                                </td>
                                                <td align="left" style="width: 25%; height: 25px;">
                                                    <asp:TextBox ID="txtpdpcommissionMM" Text="0.00" Enabled="False" runat="server" Font-Size="10px"
                                                        Width="150px"></asp:TextBox>
                                                    <cc1:FilteredTextBoxExtender ID="FilteredTextBoxExtender12" runat="server" TargetControlID="txtpdpcommissionMM"
                                                        ValidChars=".0123456789" Enabled="True">
                                                    </cc1:FilteredTextBoxExtender>
                                                </td>
                                            </tr>
                                            <tr style="color: #000000">
                                                <td align="right" style="width: 18%; height: 25px;">
                                                    No.of Quantity (Pc.)
                                                </td>
                                                <td align="center" style="width: 2%; height: 25px;">
                                                    :
                                                </td>
                                                <td align="left" style="height: 24px">
                                                    <asp:TextBox ID="txtqty" runat="server" Font-Size="10px" Width="100px">1</asp:TextBox>
                                                    <cc1:FilteredTextBoxExtender ID="FilteredTextBoxExtender3" runat="server" TargetControlID="txtqty"
                                                        ValidChars="0123456789" Enabled="True">
                                                    </cc1:FilteredTextBoxExtender>
                                                </td>
                                                <td align="right" style="width: 18%; height: 25px;">
                                                </td>
                                                <td align="center" style="width: 2%; height: 25px;">
                                                    &nbsp;
                                                </td>
                                                <td align="left" style="height: 24px">
                                                    Note: ME(Marketing Expence)
                                                </td>
                                            </tr>
                                            <tr id="tr1" runat="server" style="color: #000000">
                                                <td align="center" colspan="6" style="width: 18%; height: 25px;">
                                                    <asp:ImageButton ID="ImageButton1" runat="server" CssClass="button" Text="ADD" ImageUrl="~/images/but_add.gif"
                                                        OnClick="ImageButton1_Click" />&nbsp;
                                                    <asp:ImageButton ID="ImageButton2" runat="server" CssClass="button" Text="Reset"
                                                        ImageUrl="~/images/but_reset.gif" OnClick="ImageButton2_Click" />
                                                </td>
                                            </tr>
                                            <tr id="trcart1" runat="server" visible="false">
                                                <td style="border-bottom: #389Bc5 1px solid; border-top: #389Bc5 1px solid;" class="tableHeading"
                                                    colspan="6">
                                                    &nbsp; &nbsp; Combo Products
                                                </td>
                                            </tr>
                                            <tr id="trcart" runat="server" style="border-top: #389Bc5 1px solid;" visible="false">
                                                <td align="center" colspan="6">
                                                    <table style="width: 100%">
                                                        <tr>
                                                            <td>
                                                                <asp:Repeater ID="Cart_Rep" runat="server" Visible="false" OnItemCommand="Cart_Rep_ItemCommand">
                                                                    <HeaderTemplate>
                                                                        <table class="display format">
                                                                            <thead>
                                                                                <tr>
                                                                                    <th width="5%">
                                                                                        #
                                                                                    </th>
                                                                                    <th class="hidden-480" width="10%">
                                                                                        SKU No.
                                                                                    </th>
                                                                                    <th class="hidden-480" width="20%">
                                                                                        Product Name
                                                                                    </th>
                                                                                    <th class="hidden-480" width="10%">
                                                                                        ME
                                                                                    </th>
                                                                                    <th class="hidden-480" width="10%">
                                                                                        MRP
                                                                                    </th>
                                                                                    <th class="hidden-480" width="10%">
                                                                                        OP
                                                                                    </th>
                                                                                    <th width="10%">
                                                                                        SP
                                                                                    </th>
                                                                                    <th class="hidden-480" width="10%">
                                                                                        Qty.
                                                                                    </th>
                                                                                    <th class="hidden-480" width="10%">
                                                                                        Amount
                                                                                    </th>
                                                                                    <th width="10%">
                                                                                        Remove
                                                                                    </th>
                                                                                </tr>
                                                                            </thead>
                                                                            <tbody>
                                                                    </HeaderTemplate>
                                                                    <ItemTemplate>
                                                                        <tr>
                                                                            <td>
                                                                                <%# Container.ItemIndex+1 %>
                                                                            </td>
                                                                            <td class="hidden-480">
                                                                                <asp:Label ID="lbl_Rep_ProductDesc" runat="server" Text='<%#Eval("pcode")  %>'></asp:Label>
                                                                                <asp:HiddenField ID="HiddenField1" runat="server" Value='<%#Eval("pid")%>' />
                                                                            </td>
                                                                            <td class="hidden-480">
                                                                                <asp:Label ID="Label2" runat="server" Text='<%#Eval("pname","{0:f}")  %>'></asp:Label>
                                                                            </td>
                                                                            <td class="hidden-480">
                                                                                <asp:Label ID="lblme" CssClass="span3 tooltips" Text='<%#Eval("expenserate","{0:f}")  %>'
                                                                                    runat="server"></asp:Label>
                                                                            </td>
                                                                            <td class="hidden-480">
                                                                                <asp:Label ID="lblmrp" runat="server" Text='<%#Eval("MRP","{0:f}")  %>'></asp:Label>
                                                                            </td>
                                                                            <td class="hidden-480">
                                                                                <asp:Label ID="lblofferprice" CssClass="span3 tooltips" Text='<%#Eval("offerprice","{0:f}")  %>'
                                                                                    runat="server"></asp:Label>
                                                                            </td>
                                                                            <td>
                                                                                <asp:Label ID="lbldiscountrs" runat="server" Text='<%#Eval("subscriptiondiscountrs","{0:f}")  %>'></asp:Label>
                                                                            </td>
                                                                            <td class="hidden-480">
                                                                                <asp:Label ID="lblqty" runat="server" Text='<%#Eval("QTY","{0:0}")  %>'></asp:Label>
                                                                            </td>
                                                                            <td class="hidden-480">
                                                                                <asp:Label ID="lblamount" runat="server" Text='<%#Eval("Amount","{0:f}")  %>'></asp:Label>
                                                                            </td>
                                                                            <td>
                                                                                <asp:LinkButton ID="lnkdelete" Text="Remove" runat="server" CommandArgument='<%# DataBinder.Eval(Container,"ItemIndex")%>'
                                                                                    CommandName="del"></asp:LinkButton>
                                                                            </td>
                                                                        </tr>
                                                                    </ItemTemplate>
                                                                    <FooterTemplate>
                                                                        </tbody> </table>
                                                                    </FooterTemplate>
                                                                </asp:Repeater>
                                                            </td>
                                                        </tr>
                                                        <tr class="footer">
                                                            <td>
                                                            </td>
                                                        </tr>
                                                    </table>
                                                </td>
                                            </tr>
                                            <tr>
                                                <td align="left" style="border-bottom: #389Bc5 1px solid; border-top: #389Bc5 1px solid;
                                                    width: 50%; height: 20px;" colspan="3">
                                                    &nbsp; &nbsp; <b>Selected products Value &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;No.
                                                        of Items&nbsp;&nbsp;:
                                                        <asp:Label ID="lblitem" runat="server">0</asp:Label>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;No.
                                                        Of Pieces&nbsp;&nbsp;:
                                                        <asp:Label ID="lblpiece" runat="server">0</asp:Label></b>
                                                </td>
                                                <td align="center" style="border-bottom: #389Bc5 1px solid; border-left: #389Bc5 1px solid;
                                                    border-top: #389Bc5 1px solid; width: 50%; height: 20px;" colspan="3">
                                                    &nbsp; &nbsp; <b>Define Combo Value</b>
                                                </td>
                                            </tr>
                                            <tr style="color: #000000">
                                                <td align="right" style="width: 18%; height: 25px;">
                                                    &nbsp;
                                                </td>
                                                <td align="center" style="width: 2%; height: 25px;">
                                                    &nbsp;
                                                </td>
                                                <td align="left" style="height: 24px">
                                                    &nbsp;
                                                </td>
                                                <td align="right" style="width: 18%; border-left: #389Bc5 1px solid; height: 25px;">
                                                    &nbsp;
                                                </td>
                                                <td align="center" style="width: 2%; height: 25px;">
                                                    &nbsp;
                                                </td>
                                                <td align="left" style="height: 24px">
                                                    &nbsp;
                                                </td>
                                            </tr>
                                            <tr style="color: #000000">
                                                <td align="right" style="width: 18%; height: 25px;">
                                                    MRP Worth (Rs.)
                                                </td>
                                                <td align="center" style="width: 2%; height: 25px;">
                                                    :
                                                </td>
                                                <td align="left" style="width: 25%; height: 25px;">
                                                    <asp:TextBox ID="txttotalMRP" Enabled="false" Text="0.00" Font-Size="10px" runat="server"></asp:TextBox>
                                                </td>
                                                <td align="right" style="width: 23%; border-left: #389Bc5 1px solid; height: 25px;">
                                                    Combo MRP (Rs.)<span style="color: Red">*</span>
                                                </td>
                                                <td align="center" style="width: 2%; height: 25px;">
                                                    :
                                                </td>
                                                <td align="left" style="width: 25%; height: 25px;">
                                                    <asp:TextBox ID="txtcombomrp" Text="0.00" runat="server" Enabled="false" Font-Size="10px"></asp:TextBox>
                                                    <cc1:FilteredTextBoxExtender ID="FilteredTextBoxExtender1" runat="server" TargetControlID="txtcombomrp"
                                                        ValidChars=".0123456789" Enabled="True">
                                                    </cc1:FilteredTextBoxExtender>
                                                </td>
                                            </tr>
                                            <tr style="color: #000000">
                                                <td align="right" style="width: 23%; height: 25px;">
                                                    Offer Price (OP) (Rs.)
                                                </td>
                                                <td align="center" style="width: 2%; height: 25px;">
                                                    :
                                                </td>
                                                <td align="left" style="width: 25%; height: 25px;">
                                                    <asp:TextBox ID="txttotalofferprice" runat="server" Enabled="false" Font-Size="10px"
                                                        Text="0.00"></asp:TextBox>
                                                </td>
                                                <td align="right" style="width: 23%; border-left: #389Bc5 1px solid; height: 25px;">
                                                    Offer Price (OP) (Rs.)<span style="color: Red">*</span>
                                                </td>
                                                <td align="center" style="width: 2%; height: 25px;">
                                                    :&nbsp;
                                                </td>
                                                <td align="left" style="width: 25%; height: 25px;">
                                                    <asp:TextBox ID="txtcomboofferprice" runat="server" Enabled="false" AutoPostBack="true"
                                                        Font-Size="10px" Text="0.00" OnTextChanged="txtcomboofferprice_TextChanged"></asp:TextBox>
                                                </td>
                                            </tr>
                                            <tr style="color: #000000">
                                                <td align="right" style="width: 23%; height: 25px;">
                                                    Subscription Price (SP) (Rs.)
                                                </td>
                                                <td align="center" style="width: 2%; height: 25px;">
                                                    :
                                                </td>
                                                <td align="left" style="width: 25%; height: 25px;">
                                                    <asp:TextBox ID="txttotaldiscount" Enabled="false" Text="0" Font-Size="10px" runat="server"></asp:TextBox>
                                                </td>
                                                <td align="right" style="width: 23%; border-left: #389Bc5 1px solid; height: 25px;">
                                                    Subscription Price (DP) (Rs.)<span style="color: Red">*</span>
                                                </td>
                                                <td align="center" style="width: 2%; height: 25px;">
                                                    :
                                                </td>
                                                <td align="left" style="width: 25%; height: 25px;">
                                                    <asp:TextBox ID="txtcombosubscription" Text="0.00" Font-Size="10px" Enabled="false"
                                                        runat="server"></asp:TextBox>
                                                    <cc1:FilteredTextBoxExtender ID="FilteredTextBoxExtender9" runat="server" TargetControlID="txtcombosubscription"
                                                        ValidChars=".0123456789" Enabled="True">
                                                    </cc1:FilteredTextBoxExtender>
                                                </td>
                                            </tr>
                                            <tr style="color: #000000">
                                                <td align="right" style="width: 23%; height: 25px;">
                                                    &nbsp;ME (Rs.)
                                                </td>
                                                <td align="center" style="width: 2%; height: 25px;">
                                                    :
                                                </td>
                                                <td align="left" style="width: 25%; height: 25px;">
                                                    <asp:TextBox ID="txttotalme" runat="server" Enabled="false" Font-Size="10px" Text="0.00"></asp:TextBox>
                                                </td>
                                                <td align="right" style="width: 23%; border-left: #389Bc5 1px solid; height: 25px;">
                                                    Combo ME (Rs.)<span style="color: Red">*</span>
                                                </td>
                                                <td align="center" style="width: 2%; height: 25px;">
                                                    :
                                                </td>
                                                <td align="left" style="width: 25%; height: 25px;">
                                                    <asp:TextBox ID="txtcombome" runat="server" Text="0.00" Font-Size="10px"></asp:TextBox>
                                                    <cc1:FilteredTextBoxExtender ID="FilteredTextBoxExtender2" runat="server" Enabled="True"
                                                        TargetControlID="txtcombome" ValidChars=".0123456789">
                                                    </cc1:FilteredTextBoxExtender>
                                                </td>
                                            </tr>
                                            <tr style="color: #000000">
                                                <td align="right" style="width: 23%; height: 25px;">
                                                    PDP Commission (Rs.)
                                                </td>
                                                <td align="center" style="width: 2%; height: 25px;">
                                                    :
                                                </td>
                                                <td align="left" style="width: 25%; height: 25px;">
                                                    <asp:TextBox ID="txtpdpcommisionMC" Enabled="false" Text="0.00" Font-Size="10px"
                                                        runat="server"></asp:TextBox>
                                                    <cc1:FilteredTextBoxExtender ID="FilteredTextBoxExtender13" runat="server" TargetControlID="txtpdpcommisionMC"
                                                        ValidChars=".0123456789" Enabled="True">
                                                    </cc1:FilteredTextBoxExtender>
                                                </td>
                                                <td align="right" style="width: 23%; border-left: #389Bc5 1px solid; height: 25px;">
                                                    PDP Commission (Rs.)<span style="color: Red">*</span>
                                                </td>
                                                <td align="center" style="width: 2%; height: 25px;">
                                                    :
                                                </td>
                                                <td align="left" style="width: 25%; height: 25px;">
                                                    <asp:TextBox ID="txtpdpcommisionC" AutoPostBack="true" Text="0.00" Font-Size="10px"
                                                        runat="server"></asp:TextBox>
                                                    <cc1:FilteredTextBoxExtender ID="FilteredTextBoxExtender4" runat="server" TargetControlID="txtpdpcommisionC"
                                                        ValidChars=".0123456789" Enabled="True">
                                                    </cc1:FilteredTextBoxExtender>
                                                </td>
                                            </tr>
                                            <tr style="color: #000000">
                                                <td align="right" style="width: 23%; height: 25px;">
                                                    &nbsp;
                                                </td>
                                                <td align="center" style="width: 2%; height: 25px;">
                                                    &nbsp;
                                                </td>
                                                <td align="left" style="width: 25%; height: 25px;">
                                                    &nbsp;
                                                </td>
                                                <td align="right" style="width: 23%; border-left: #389Bc5 1px solid; height: 25px;">
                                                    &nbsp;
                                                </td>
                                                <td align="center" style="width: 2%; height: 25px;">
                                                    &nbsp;
                                                </td>
                                                <td align="left" style="width: 25%; height: 25px;">
                                                    &nbsp;
                                                </td>
                                            </tr>
                                            <tr>
                                                <td style="border-bottom: #389Bc5 1px solid; border-top: #389Bc5 1px solid;" class="tableHeading"
                                                    colspan="6">
                                                    &nbsp; &nbsp; Create Combo Details
                                                </td>
                                            </tr>
                                            <tr style="color: #000000">
                                                <td align="right" style="width: 18%; height: 25px;">
                                                    &nbsp;
                                                </td>
                                                <td align="center" style="width: 2%; height: 25px;">
                                                    &nbsp;
                                                </td>
                                                <td align="left" style="height: 24px">
                                                    &nbsp;
                                                </td>
                                                <td align="right" style="width: 18%; height: 25px;">
                                                    &nbsp;
                                                </td>
                                                <td align="center" style="width: 2%; height: 25px;">
                                                    &nbsp;
                                                </td>
                                                <td align="left" style="height: 24px">
                                                    &nbsp;
                                                </td>
                                            </tr>
                                            <tr>
                                                <td align="right" style="width: 18%; height: 25px;">
                                                    Combo Name<span style="color: Red">*</span>
                                                </td>
                                                <td align="center" style="width: 2%; height: 25px;">
                                                    :
                                                </td>
                                                <td align="left" style="width: 25%; height: 25px;">
                                                    <asp:TextBox ID="txtcomboname" runat="server" Font-Size="10px" Width="200px"></asp:TextBox>
                                                    <span id="Span1" style="color: Red; display: none">* Special Characters not allowed
                                                    </span>
                                                    <script type="text/javascript">
                                                        var specialKeys = new Array();
                                                        specialKeys.push(8); //Backspace
                                                        specialKeys.push(9); //Tab
                                                        specialKeys.push(46); //Delete
                                                        specialKeys.push(36); //Home
                                                        specialKeys.push(35); //End
                                                        specialKeys.push(37); //Left
                                                        specialKeys.push(39); //Right
                                                        function IsAlphaNumeric(e) {
                                                            var keyCode = e.keyCode == 0 ? e.charCode : e.keyCode;
                                                            var ret = ((keyCode >= 48 && keyCode <= 57) || (keyCode >= 65 && keyCode <= 90) || (keyCode >= 97 && keyCode <= 122) || (specialKeys.indexOf(e.keyCode) != -1 && e.charCode != e.keyCode));
                                                            document.getElementById("Span1").style.display = ret ? "none" : "inline";
                                                            return ret;
                                                        }
                                                    </script>
                                                </td>
                                                <td align="right" style="width: 18%; height: 25px;">
                                                    Combo Image
                                                </td>
                                                <td align="center" style="width: 2%; height: 25px;">
                                                    :
                                                </td>
                                                <td align="left" style="width: 25%; height: 25px;">
                                                    <asp:FileUpload ID="fuimage" runat="server" />
                                                </td>
                                            </tr>
                                            <tr>
                                                <td align="right" style="width: 18%; height: 25px;">
                                                    Status<span style="color: Red">*</span>
                                                </td>
                                                <td align="center" style="width: 2%; height: 25px;">
                                                    :
                                                </td>
                                                <td align="left" style="width: 25%; height: 25px;">
                                                    <asp:RadioButtonList ID="rbdstatus" runat="server" RepeatDirection="Horizontal">
                                                        <asp:ListItem Value="1" Selected="True">Active</asp:ListItem>
                                                        <asp:ListItem Value="0">De-Active</asp:ListItem>
                                                    </asp:RadioButtonList>
                                                </td>
                                                <td align="right" style="width: 18%; height: 25px;">
                                                    Description<span style="color: Red">*</span>
                                                </td>
                                                <td align="center" style="width: 2%; height: 25px;">
                                                    :
                                                </td>
                                                <td align="left" style="width: 25%; height: 25px;">
                                                    <asp:TextBox ID="txtdescription" runat="server" Width="250px" Font-Size="10px" Height="80px"></asp:TextBox>
                                                </td>
                                            </tr>
                                            <tr>
                                                <td align="right" style="width: 18%; height: 25px;">
                                                </td>
                                                <td align="center" style="width: 2%; height: 25px;">
                                                </td>
                                                <td align="left" style="width: 25%; height: 25px;">
                                                </td>
                                                <td align="right" style="width: 18%; height: 25px;">
                                                </td>
                                                <td align="center" style="width: 2%; height: 25px;">
                                                </td>
                                                <td align="left" style="width: 25%; height: 25px;">
                                                </td>
                                            </tr>
                                            <tr>
                                                <td align="center" colspan="6">
                                                    <asp:Label ID="Label1" runat="server" EnableViewState="false" Font-Size="10px" CssClass="lblStatus"></asp:Label>
                                                </td>
                                            </tr>
                                            <tr id="tr3" runat="server" style="color: #000000">
                                                <td align="center" colspan="6" style="width: 18%; height: 25px;">
                                                    <asp:ImageButton ID="ImageButton3" runat="server" CssClass="button" Text="SUBMIT"
                                                        ImageUrl="~/images/but_save.gif" OnClick="ImageButton3_Click" />&nbsp;<asp:ImageButton
                                                            ID="ImageButton5" runat="server" CssClass="button" Text="SUBMIT" ImageUrl="~/images/but_update.gif"
                                                            OnClick="ImageButton5_Click" />&nbsp;
                                                    <asp:ImageButton ID="ImageButton4" runat="server" CssClass="button" Text="Reset"
                                                        ImageUrl="~/images/but_cancel.gif" OnClick="ImageButton4_Click" Style="height: 17px" />
                                                </td>
                                            </tr>
                                            <tr style="color: #000000">
                                                <td align="right" style="width: 18%; height: 25px;">
                                                    &nbsp;
                                                </td>
                                                <td align="center" style="width: 2%; height: 25px;">
                                                    &nbsp;
                                                </td>
                                                <td align="left" style="height: 24px">
                                                    &nbsp;
                                                </td>
                                                <td align="right" style="width: 18%; height: 25px;">
                                                    &nbsp;
                                                </td>
                                                <td align="center" style="width: 2%; height: 25px;">
                                                    &nbsp;
                                                </td>
                                                <td align="left" style="height: 24px">
                                                    &nbsp;
                                                </td>
                                            </tr>
                                        </table>
                                    </td>
                                </tr>
                            </table>
                        </td>
                    </tr>
                    <tr>
                        <td colspan="3">
                            <table id="tbl89" runat="server" cellpadding="0" cellspacing="0" style="width: 100%;">
                                <tr>
                                    <td>
                                        <asp:Repeater ID="StateGrid" runat="server" OnItemCommand="StateGrid_ItemCommand">
                                            <HeaderTemplate>
                                                <table id="tblDataTables" cellpadding="0" cellspacing="0" class="display format"
                                                    style="width: 100%;">
                                                    <thead>
                                                        <tr>
                                                            <th align="center" style="width: 50px">
                                                                S.No.
                                                            </th>
                                                            <th align="center" style="width: 100px">
                                                                SKU No.
                                                            </th>
                                                            <%--  <th align="center" style="width: 100px">
                                                                Combo Code
                                                            </th>--%>
                                                            <th align="center" style="width: 100px">
                                                                Combo Name
                                                            </th>
                                                            <th align="center" style="width: 100px">
                                                                MRP
                                                            </th>
                                                            <th align="center" style="width: 100px">
                                                                ME
                                                            </th>
                                                            <th align="center" style="width: 100px">
                                                                Description
                                                            </th>
                                                            <th align="center" style="width: 100px">
                                                                Status
                                                            </th>
                                                            <th align="center" style="width: 100px">
                                                                Option
                                                            </th>
                                                             <th align="center" style="width: 100px">
                                                                Update Image
                                                            </th>
                                                            <th align="center" style="width: 100px">
                                                                Make no.of piece
                                                            </th>
                                                        </tr>
                                                    </thead>
                                            </HeaderTemplate>
                                            <ItemTemplate>
                                                <tr class="<%= DataUtility.RepeaterCurrentRowCssClass %> input_noborder">
                                                    <td align="center" style="width: 80px; vertical-align: middle;">
                                                        <%# Container.ItemIndex + 1 %>
                                                    </td>
                                                    <td align="center" style="width: 80px; vertical-align: middle;">
                                                        <%# Eval("pcode")%>
                                                    </td>
                                                    <%-- <td align="center" style="width: 80px; vertical-align: middle;">
                                                        <%# Eval("code")%>
                                                    </td>--%>
                                                    <td align="left" style="width: 80px; vertical-align: middle;">
                                                        <%# Eval("name")%>
                                                    </td>
                                                    <td align="right" style="width: 80px; vertical-align: middle;">
                                                        <%# Eval("mrp","{0:f}")%>
                                                    </td>
                                                    <td align="right" style="width: 80px; vertical-align: middle;">
                                                        <%# Eval("expenserate", "{0:f}")%>
                                                    </td>
                                                    <td align="left" style="width: 80px; vertical-align: middle;">
                                                        <%# Eval("Description")%>
                                                    </td>
                                                    <td align="center" style="width: 80px; vertical-align: middle;">
                                                        <%# Eval("Pactive")%>
                                                    </td>
                                                    <td align="center" style="width: 80px; vertical-align: middle;">
                                                        <asp:LinkButton ID="DE1" runat="server" CommandArgument='<%# Eval("Coid") %>' CommandName="Deactivate"
                                                            Text="Deactivate" OnClientClick="return confirm('Are you sure you want to deactivate this record?');" />
                                                        <asp:LinkButton ID="A1" runat="server" CommandArgument='<%# Eval("Coid") %>' CommandName="Activate"
                                                            Text="Activate" OnClientClick="return confirm('Are you sure you want to Activate this record?');" />
                                                    </td>
                                                     <td align="center" style="width: 80px; vertical-align: middle;">
                                                        <a href="UpdateImageCombo.aspx?id=<%#Eval("coid") %>" rel="gb_page_center[600,300]"
                                                            title="Upload Combo Image">Upload Image </a>
                                                        <%-- <asp:ImageButton ID="Ed1" runat="server" CommandArgument='<%# Eval("Coid") %>' CommandName="Edit"
                                                            ImageUrl="../Images/edit_inline.gif" />--%>
                                                    </td>
                                                    <td align="center" style="width: 80px; vertical-align: middle;">
                                                        <a href="Makenoofpiece.aspx?id=<%#Eval("pid") %>" rel="gb_page_center[1000,800]"
                                                            title="Create Combo Piece">Add Piece </a>
                                                        <%-- <asp:ImageButton ID="Ed1" runat="server" CommandArgument='<%# Eval("Coid") %>' CommandName="Edit"
                                                            ImageUrl="../Images/edit_inline.gif" />--%>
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
                        </td>
                    </tr>
                </table>
            </div>
        </ContentTemplate>
        <Triggers>
            <asp:PostBackTrigger ControlID="ImageButton3" />
        </Triggers>
    </asp:UpdatePanel>
   </div>
</asp:Content>
