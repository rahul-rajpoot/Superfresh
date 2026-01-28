<%@ Page Language="C#" AutoEventWireup="true" CodeFile="editgeneraldetails.aspx.cs"
    Inherits="HO_editgeneraldetails" %>

<%@ Register TagPrefix="cc" Namespace="Winthusiasm.HtmlEditor" Assembly="Winthusiasm.HtmlEditor" %>
<%@ Register Assembly="AjaxControlToolkit" Namespace="AjaxControlToolkit" TagPrefix="cc1" %>
<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title></title>
    <style type="text/css">
        .style2
        {
            width: 1%;
            height: 31px;
        }
        .style3
        {
            width: 25%;
            height: 31px;
        }
        .style4
        {
            height: 31px;
        }
        .style5
        {
            height: 32px;
        }
        .style6
        {
            width: 18%;
        }
        .style7
        {
            height: 30px;
            width: 18%;
        }
        .style8
        {
            width: 18%;
            height: 31px;
        }
        .style9
        {
            width: 14%;
            height: 31px;
        }
        .style10
        {
            width: 14%;
        }
        .style11
        {
            height: 30px;
            width: 14%;
        }
        .style12
        {
            width: 26%;
            height: 31px;
        }
        .style13
        {
            height: 30px;
            width: 26%;
        }
    </style>
    <script type='text/javascript'>
        function redirect_to_parent() {
            parent.parent.window.location = "saveproduct.aspx";
            parent.parent.GB_hide();
        }
    </script>
</head>
<body onunload="redirect_to_parent();">
    <form id="form1" runat="server">
    <div>
        <asp:ScriptManager ID="scriptmanager1" runat="server">
        </asp:ScriptManager>
        <asp:UpdatePanel ID="up1" runat="server">
            <ContentTemplate>
                <table width="100%" align="center" style="height: 500px; font-size: small; font-family: Calibri;">
                    <tr>
                        <td colspan="6" align="center" style="height: 25px">
                            <asp:Label ID="lblmessage" runat="server" style="color: #FF0000" EnableViewState="false"></asp:Label>
                        </td>
                    </tr>
                    <tr>
                        <td align="right" class="style8">
                            Category
                        </td>
                        <td align="center" class="style2">
                            :
                        </td>
                        <td align="left" class="style3">
                            <asp:DropDownList ID="ddlcategory" Width="150px" runat="server" Enabled="false">
                            </asp:DropDownList>
                        </td>
                        <td align="right" class="style9">
                            Sub Category
                        </td>
                        <td align="center" class="style2">
                            :
                        </td>
                        <td align="left" class="style12">
                            <asp:DropDownList ID="ddlsubcategory" Width="160px" runat="server" Enabled="false">
                            </asp:DropDownList>
                        </td>
                    </tr>
                    <tr>
                        <td align="right" class="style8">
                            SKU No.
                        </td>
                        <td align="center" class="style4">
                            :
                        </td>
                        <td align="left" class="style4">
                            <asp:TextBox ID="txtproductcode" runat="server" MaxLength="15" Width="150px" Enabled="false"
                                onkeypress="return IsAlphaNumeric(event);" ondrop="return false;" onpaste="return false;"
                                TabIndex="3" Style="text-transform: uppercase;"></asp:TextBox>
                            <span id="error" style="color: Red; display: none">* Special Characters not allowed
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
                                    document.getElementById("error").style.display = ret ? "none" : "inline";
                                    return ret;
                                }
                            </script>
                        </td>
                        <td align="right" class="style9">
                            Product Name
                        </td>
                        <td align="center" class="style4">
                            :
                        </td>
                        <td align="left" class="style12">
                            <asp:TextBox ID="txtproductname" runat="server" Width="150px" TabIndex="2"></asp:TextBox>
                        </td>
                    </tr>
                    <tr>
                        <td align="right" class="style8">
                            Brand
                        </td>
                        <td align="center" class="style4">
                            :
                        </td>
                        <td align="left" class="style4">
                            <asp:DropDownList ID="ddlbrand" runat="server" Width="160px" TabIndex="3">
                                <asp:ListItem Text="--Select--"></asp:ListItem>
                            </asp:DropDownList>
                        </td>
                        <td align="right" class="style9">
                            Barcode
                        </td>
                        <td align="center" class="style4">
                            :
                        </td>
                        <td align="left" class="style12">
                            <asp:RadioButtonList ID="radioBARCODEtype" runat="server" AutoPostBack="true" RepeatDirection="Horizontal"
                                OnSelectedIndexChanged="radioBARCODEtype_SelectedIndexChanged">
                                <asp:ListItem Value="0" >Manufacturer</asp:ListItem>
                                <asp:ListItem Value="1">Own</asp:ListItem>
                            </asp:RadioButtonList>
                            <asp:TextBox ID="txtbarcode" runat="server" Font-Size="10px" Visible="false" Width="150px" placeholder="Enter BARCODE No."
                                MaxLength="13" onkeypress="return IsAlphaNumeric1(event);" 
                                Style="text-transform: uppercase;"></asp:TextBox>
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
                                function IsAlphaNumeric1(e) {
                                    var keyCode = e.keyCode == 0 ? e.charCode : e.keyCode;
                                    var ret = ((keyCode >= 48 && keyCode <= 57) || (keyCode >= 65 && keyCode <= 90) || (keyCode >= 97 && keyCode <= 122) || (specialKeys.indexOf(e.keyCode) != -1 && e.charCode != e.keyCode));
                                    document.getElementById("error").style.display = ret ? "none" : "inline";
                                    return ret;
                                }
                            </script>
                            <asp:Label ID="lblbarcode" runat="server" Visible="false" Font-Size="10px"></asp:Label>
                            <asp:Image ID="Image1" runat="server" />
                            <asp:Button ID="Button2" runat="server"  OnClick="Button2_Click" Text="Generate" />
                            <asp:HyperLink ID="hperlkprintbarcode" runat="server" Target="_blank" Visible="false">Print Barcode</asp:HyperLink>
                        </td>
                    </tr>
                    <tr>
                        <td align="right" class="style8">
                            Expiry Base
                        </td>
                        <td align="center" class="style4">
                            :
                        </td>
                        <td align="left" class="style4">
                            <asp:CheckBox ID="CheckExpirybase" runat="server" />
                        </td>
                        <td align="right" class="style9">
                            &nbsp;
                        </td>
                        <td align="center" class="style4">
                            &nbsp;
                        </td>
                        <td align="left" class="style12">
                            &nbsp;
                        </td>
                    </tr>
                    <tr>
                        <td align="left" colspan="6" style="" height="5px">
                            <strong style="background: #fff;">Warehouse&nbsp;&nbsp;</strong>
                            <hr style="margin-top: -7px;" />
                        </td>
                    </tr>
                    <tr>
                        <td colspan="6" height="2px">
                            &nbsp;
                        </td>
                    </tr>
                    <tr style="color: #000000;">
                        <td align="right" class="style8">
                            &nbsp;Max Quantity
                        </td>
                        <td align="center" class="style4">
                            :
                        </td>
                        <td align="left" class="style4">
                            <%--onblur="javascript:return calcAmountnew();--%>
                            <asp:TextBox ID="txtmax_qty" runat="server" ValidationGroup="g1" Width="150px" TabIndex="4">0</asp:TextBox>
                            <cc1:FilteredTextBoxExtender ID="FilteredTextBoxExtender8" runat="server" TargetControlID="txtmax_qty"
                                ValidChars="0123456789">
                            </cc1:FilteredTextBoxExtender>
                        </td>
                        <td align="right" style="color: #000000" class="style8">
                            Min Quantity
                        </td>
                        <td align="center" class="style4">
                            :
                        </td>
                        <td align="left" class="style4">
                            <asp:TextBox ID="txtmin_qty" runat="server" Width="150px" ValidationGroup="g1" EnableViewState="False"
                                TabIndex="5">0</asp:TextBox>
                            <cc1:FilteredTextBoxExtender ID="FilteredTextBoxExtender6" runat="server" TargetControlID="txtmin_qty"
                                ValidChars="0123456789">
                            </cc1:FilteredTextBoxExtender>
                        </td>
                    </tr>
                    <tr style="color: #000000;">
                        <td align="right" class="style8">
                            &nbsp;Average Quantity
                        </td>
                        <td align="center" class="style4">
                            :
                        </td>
                        <td align="left">
                            <%--onblur="javascript:return calcAmountnew();--%>
                            <asp:TextBox ID="txtavr_qty" runat="server" Width="150px" ValidationGroup="g1" EnableViewState="False"
                                TabIndex="6">0</asp:TextBox>
                            <cc1:FilteredTextBoxExtender ID="FilteredTextBoxExtender9" runat="server" TargetControlID="txtavr_qty"
                                ValidChars="0123456789">
                            </cc1:FilteredTextBoxExtender>
                        </td>
                        <td align="right" style="color: #000000" class="style10">
                            Re-Order Quantity
                        </td>
                        <td align="center" class="style4">
                            :
                        </td>
                        <td align="left">
                            <asp:TextBox ID="txtreo_qty" runat="server" Width="150px" ValidationGroup="g1" EnableViewState="False"
                                TabIndex="7">0</asp:TextBox>
                            <cc1:FilteredTextBoxExtender ID="FilteredTextBoxExtender7" runat="server" TargetControlID="txtreo_qty"
                                ValidChars="0123456789">
                            </cc1:FilteredTextBoxExtender>
                        </td>
                    </tr>
                    <tr>
                        <td colspan="6" height="5px">
                            &nbsp;
                        </td>
                    </tr>
                    <tr>
                        <td align="left" colspan="6" style="" height="5px">
                            <strong style="background: #fff;">PDP&nbsp;&nbsp;</strong>
                            <hr style="margin-top: -7px;" />
                        </td>
                    </tr>
                    <tr>
                        <td colspan="6" height="2px">
                            &nbsp;
                        </td>
                    </tr>
                    <tr style="color: #000000;">
                        <td align="right" class="style8">
                            &nbsp;Max Quantity
                        </td>
                        <td align="center" class="style4">
                            :
                        </td>
                        <td align="left" class="style3">
                            <asp:TextBox ID="txtpdpmaxqty" runat="server" ValidationGroup="g1" Width="150px"
                                TabIndex="8">0</asp:TextBox>
                            <cc1:FilteredTextBoxExtender ID="FilteredTextBoxExtender3" runat="server" TargetControlID="txtpdpmaxqty"
                                ValidChars="0123456789" Enabled="True">
                            </cc1:FilteredTextBoxExtender>
                        </td>
                        <td align="right" style="color: #000000">
                            Min Quantity
                        </td>
                        <td align="center" class="style4">
                            :
                        </td>
                        <td align="left" class="style12">
                            <asp:TextBox ID="txtpdpminqty" runat="server" Width="150px" ValidationGroup="g1"
                                EnableViewState="False" TabIndex="9">0</asp:TextBox>
                            <cc1:FilteredTextBoxExtender ID="FilteredTextBoxExtender5" runat="server" TargetControlID="txtpdpminqty"
                                ValidChars="0123456789" Enabled="True">
                            </cc1:FilteredTextBoxExtender>
                        </td>
                    </tr>
                    <tr style="color: #000000;">
                        <td align="right" class="style8">
                            &nbsp;Average Quantity
                        </td>
                        <td align="center" class="style4">
                            :
                        </td>
                        <td align="left" class="style3">
                            <asp:TextBox ID="txtpdpavgqty" runat="server" Width="150px" ValidationGroup="g1"
                                EnableViewState="False" TabIndex="10">0</asp:TextBox>
                            <cc1:FilteredTextBoxExtender ID="FilteredTextBoxExtender10" runat="server" TargetControlID="txtpdpavgqty"
                                ValidChars="0123456789" Enabled="True">
                            </cc1:FilteredTextBoxExtender>
                        </td>
                        <td align="right" style="color: #000000">
                            Re-Order Quantity
                        </td>
                        <td align="center" class="style4">
                            :
                        </td>
                        <td align="left" class="style12">
                            <asp:TextBox ID="txtpdpreordrqty" runat="server" Width="150px" ValidationGroup="g1"
                                EnableViewState="False" TabIndex="11">0</asp:TextBox>
                            <cc1:FilteredTextBoxExtender ID="FilteredTextBoxExtender11" runat="server" TargetControlID="txtpdpreordrqty"
                                ValidChars="0123456789" Enabled="True">
                            </cc1:FilteredTextBoxExtender>
                        </td>
                    </tr>
                    <tr>
                        <td colspan="6" height="5px">
                            &nbsp;<hr />
                        </td>
                    </tr>
                    <tr>
                        <td align="right" class="style8">
                            MRP
                        </td>
                        <td align="center" class="style4">
                            :
                        </td>
                        <td align="left" class="style4">
                            <asp:TextBox ID="txtmrp" Width="150px" runat="server" AutoPostBack="true" OnTextChanged="txtmrp_TextChanged"
                                TabIndex="12"></asp:TextBox>
                            Rs
                        </td>
                        <td align="right" class="style11">
                            ME
                        </td>
                        <td align="center" style="width: 2%; height: 30px;">
                            :
                        </td>
                        <td align="left" class="style13">
                            <asp:TextBox ID="txtBV" runat="server" AutoPostBack="true" onkeypress="return numbersonly(event)"
                                Width="150px" TabIndex="13">0</asp:TextBox>
                            Rs
                            <br />
                            Note: ME(Marketing Expense)
                        </td>
                    </tr>
                    <tr>
                        <td align="right" class="style7">
                            &nbsp;Offer Discount
                        </td>
                        <td align="center" style="width: 2%; height: 30px;">
                            :
                        </td>
                        <td align="left" style="width: 23%; height: 30px;">
                            <asp:TextBox ID="txtofferprice" Width="175px" runat="server" TabIndex="14">0.00</asp:TextBox>%
                            <cc1:FilteredTextBoxExtender ID="FilteredTextBoxExtender4" runat="server" TargetControlID="txtofferprice"
                                ValidChars=".0123456789" Enabled="True">
                            </cc1:FilteredTextBoxExtender>
                        </td>
                        <td align="right" class="style11">
                            &nbsp;Subscription Discount
                        </td>
                        <td align="center" style="width: 2%; height: 30px;">
                            :
                        </td>
                        <td align="left" class="style13">
                            <asp:TextBox ID="txtcompdiscount" runat="server" AutoPostBack="true" onkeypress="return numbersonly(event)"
                                Width="150px" TabIndex="15">0</asp:TextBox>
                            %
                        </td>
                    </tr>
                    <tr>
                        <td align="right" class="style7">
                            &nbsp;PDP Commission&nbsp;
                        </td>
                        <td align="center" style="width: 2%; height: 30px;">
                            :
                        </td>
                        <td align="left" style="width: 23%; height: 30px;">
                            <asp:TextBox ID="txtPDPCommission" runat="server" onkeypress="return numbersonly(event)"
                                Width="175px" TabIndex="16">0</asp:TextBox>%
                        </td>
                        <td align="right" class="style11">
                            &nbsp; Use As Combo
                        </td>
                        <td align="center" style="width: 2%; height: 30px;">
                            :
                        </td>
                        <td align="left" class="style13">
                            <asp:CheckBox ID="Chkcombo" runat="server" Checked="false" TabIndex="17" />
                        </td>
                    </tr>
                    <tr>
                        <td align="right" class="style7">
                            New Product
                        </td>
                        <td align="center" style="width: 2%; height: 30px;">
                            :
                        </td>
                        <td align="left" style="width: 23%; height: 30px;">
                            <asp:CheckBox ID="chknewprod" runat="server" TabIndex="18" />
                        </td>
                        <td align="right" class="style11">
                            Featured
                        </td>
                        <td align="center" style="width: 2%; height: 30px;">
                            :
                        </td>
                        <td align="left" class="style13">
                            <asp:CheckBox ID="chkfeatured" runat="server" TabIndex="19" />
                        </td>
                    </tr>
                    <tr>
                        <td align="right" class="style7">
                            Status
                        </td>
                        <td style="width: 2%; height: 30px;" align="center">
                            :
                        </td>
                        <td style="width: 23%; height: 30px;" align="left">
                            <asp:RadioButton ID="rbtactive" runat="server" GroupName="Group" Text="Active" TabIndex="20" />
                            <asp:RadioButton ID="rbtdeactive" runat="server" GroupName="Group" Text="Deactive"
                                TabIndex="21" />
                        </td>
                        <td align="right" class="style11">
                        </td>
                        <td style="width: 2%; height: 30px;" align="center">
                            &nbsp;
                        </td>
                        <td align="left" class="style13">
                        </td>
                    </tr>
                    <tr>
                        <td align="right" class="style6">
                            Short Description<br />
                            <span style="color: Red;">(max 100 characters)</span>
                        </td>
                        <td>
                            :
                        </td>
                        <td colspan="4">
                            <script>
                                function findTextboxLength() {
                                    textbox_val = document.getElementById("<%= txtdescription.ClientID %>").value;
                                    textbox_length = textbox_val.length;
                                    if (textbox_length > 100) {
                                        var text_span = document.getElementById("<%= text_span.ClientID %>");
                                        text_span.innerHTML = "<font color=Red> only 100 characters are allowed.</font>";

                                    }
                                    else {


                                        char = 100 - textbox_length;
                                        msg = char + " characters are allowed.";
                                        var text_span = document.getElementById("<%= text_span.ClientID %>");
                                        text_span.innerHTML = "<font color=Green>" + msg + "</font>";
                                    }
                                }
                            </script>
                            <asp:TextBox ID="txtdescription" runat="server" TextMode="MultiLine" onkeypress="return this.value.length<=100"
                                Width="90%" onKeyUp="findTextboxLength()" MaxLength="100" TabIndex="22"></asp:TextBox><br />
                            <asp:Label ID="text_span" runat="server"></asp:Label>
                        </td>
                    </tr>
                    <tr>
                        <td colspan="6" align="left">
                            &nbsp;
                        </td>
                    </tr>
                    <%--<tr>
                        <td align="right">
                            Detail Description
                        </td>
                        <td>
                            :
                        </td>
                        <td colspan="4">
                            <cc:HtmlEditor ID="elm1" runat="server" Height="200px" Width="600px" BorderStyle="none" />
                        </td>
                    </tr>--%>
                    <%--<tr>
                        <td style="width: 25%; height: 30px;" align="right">
                            New Product
                        </td>
                        <td style="width: 2%; height: 30px;" align="center">
                            :
                        </td>
                        <td style="width: 23%; height: 30px;" align="left">
                            <asp:CheckBox ID="chknewprod" runat="server" />
                        </td>
                        <td style="width: 25%; height: 30px;" align="right">
                            Featured
                        </td>
                        <td style="width: 2%; height: 30px;" align="center">
                            :
                        </td>
                        <td style="width: 23%; height: 30px;" align="left">
                            <asp:CheckBox ID="chkfeatured" runat="server" />
                        </td>
                    </tr>--%>
                    <tr>
                        <td align="center" colspan="6" class="style5">
                            <asp:Label ID="lblmsg" runat="server" ForeColor="Blue"></asp:Label>
                            <asp:HiddenField ID="HiddenField1" runat="server" />
                        </td>
                    </tr>
                    <tr>
                        <td align="center" colspan="6" class="style5">
                            <%--   <asp:Button ID="btnsubmit" runat="server" Text="Update" 
                        onclick="btnsubmit_Click" />--%>
                            <asp:ImageButton ID="btnpdate" runat="server" ImageUrl="~/images/but_update.gif"
                                Text="Update" ToolTip="Update" OnClick="btnpdate_Click" TabIndex="23" />
                        </td>
                    </tr>
                </table>
            </ContentTemplate>
        </asp:UpdatePanel>
        <center>
            <asp:UpdateProgress ID="UpdateProgress2" runat="server" AssociatedUpdatePanelID="up1">
                <ProgressTemplate>
                    &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;<img
                        src="../image/progress new.gif" />
                </ProgressTemplate>
            </asp:UpdateProgress>
        </center>
    </div>
    </form>
</body>
</html>
