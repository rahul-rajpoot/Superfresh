<%@ Page Title="" Language="C#" MasterPageFile="~/dynamic.master" AutoEventWireup="true"
    CodeFile="Vendormaster.aspx.cs" Inherits="sftware_Admin_Vendormaster" %>

<%@ Register Assembly="Moxiecode.TinyMCE" Namespace="Moxiecode.TinyMCE.Web" TagPrefix="tinymce" %>
<%@ Register TagPrefix="cc" Namespace="Winthusiasm.HtmlEditor" Assembly="Winthusiasm.HtmlEditor" %>
<%@ Register Assembly="AjaxControlToolkit" Namespace="AjaxControlToolkit" TagPrefix="cc1" %>
<%@ Register Assembly="System.Web, Version=4.0.0.0, Culture=neutral, PublicKeyToken=b03f5f7f11d50a3a"
    Namespace="System.Web.UI" TagPrefix="cc2" %>
<asp:Content ID="Content1" ContentPlaceHolderID="ContentPlaceHolder1" runat="Server">
    <script language="javascript" type="text/javascript">
        function isNumberKey(evt) {
            var charCode = (evt.which) ? evt.which : event.keyCode
            if (charCode > 31 && (charCode < 44 || charCode > 57)) {
                alert("Please Enter Only Numeric Value:");
                return false;
            }

            return true;
        }

    </script>
    <script language="javascript" type="text/javascript">
        function valid() {
            if (document.getElementById("ctl00_ContentPlaceHolder1_txtvendorname").value == "") {
                alert("Please Enter Vendor Name !!");
                document.getElementById("ctl00_ContentPlaceHolder1_txtvendorname").focus();
                return false;
            }
            if (document.getElementById('<%=txtcperson.ClientID%>').value == "") {
                alert("Please Enter Person Name !!");
                document.getElementById('<%=txtcperson.ClientID%>').focus();
                return false;
            }

            if (document.getElementById('<%=txtoffaddress.ClientID%>').value == "") {
                alert("Please Enter Office Address !!");
                document.getElementById('<%=txtoffaddress.ClientID%>').focus();
                return false;
            }


            if (document.getElementById("ctl00_ContentPlaceHolder1_ddlcountry").selectedIndex == 0) {
                alert("Please Select Country Name !!");
                document.getElementById("ctl00_ContentPlaceHolder1_ddlcountry").focus();
                return false;
            }
            if (document.getElementById("ctl00_ContentPlaceHolder1_ddlstate").selectedIndex == 0) {
                alert("Please Select State Name !!");
                document.getElementById("ctl00_ContentPlaceHolder1_ddlstate").focus();
                return false;
            }
            if (document.getElementById("ctl00_ContentPlaceHolder1_ddldistrict").selectedIndex == 0) {
                alert("Please Select District Name !!");
                document.getElementById("ctl00_ContentPlaceHolder1_ddldistrict").focus();
                return false;
            }
            if (document.getElementById("ctl00_ContentPlaceHolder1_ddlcity").selectedIndex == 0) {
                alert("Please Select City Name !!");
                document.getElementById("ctl00_ContentPlaceHolder1_ddlcity").focus();
                return false;
            }
            if (document.getElementById('<%=txtpincode.ClientID%>').value == "") {
                alert("Please Enter Pincode !!");
                document.getElementById('<%=txtpincode.ClientID%>').focus();
                return false;
            }
            if (document.getElementById('<%=txtmobile.ClientID%>').value == "") {
                alert("Please Enter Mobile No. !!");
                document.getElementById('<%=txtmobile.ClientID%>').focus();
                return false;
            }

            if (document.getElementById('<%=txtCAddress.ClientID%>').value == "") {
                alert("Please Enter Address !!");
                document.getElementById('<%=txtCAddress.ClientID%>').focus();
                return false;
            }
            if (document.getElementById("ctl00_ContentPlaceHolder1_ddlCCountry").selectedIndex == 0) {
                alert("Please Select Country Name !!");
                document.getElementById("ctl00_ContentPlaceHolder1_ddlCCountry").focus();
                return false;
            }
            if (document.getElementById("ctl00_ContentPlaceHolder1_ddlCState").selectedIndex == 0) {
                alert("Please Select State Name !!");
                document.getElementById("ctl00_ContentPlaceHolder1_ddlCState").focus();
                return false;
            }
            if (document.getElementById("ctl00_ContentPlaceHolder1_ddlcdistrict").selectedIndex == 0) {
                alert("Please Select District Name !!");
                document.getElementById("ctl00_ContentPlaceHolder1_ddlcdistrict").focus();
                return false;
            }
            if (document.getElementById("ctl00_ContentPlaceHolder1_ddlCCity").selectedIndex == 0) {
                alert("Please Select City Name !!");
                document.getElementById("ctl00_ContentPlaceHolder1_ddlCCity").focus();
                return false;
            }
            if (document.getElementById('<%=txtCpincode.ClientID%>').value == "") {
                alert("Please Enter Pincode !!");
                document.getElementById('<%=txtCpincode.ClientID%>').focus();
                return false;
            }
            if (document.getElementById('<%=txtCmobile.ClientID%>').value == "") {
                alert("Please Enter MObile No. !!");
                document.getElementById('<%=txtCmobile.ClientID%>').focus();
                return false;
            }
            if (document.getElementById('<%=txttin.ClientID%>').value == "") {
                alert("Please Enter Tin No. !!");
                document.getElementById('<%=txttin.ClientID%>').focus();
                return false;
            }

            return true;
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
						{ "sType": 'string-case', "aTargets": [13] }
					],
                "aoColumns": [
                                { "bSortable": false},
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
                    Vendor Master :
                </div>
                <div class="content_pane_top_sep">
                </div>
            </div>
        </div>
    </div>
    <asp:UpdatePanel ID="up1" runat="server">
        <ContentTemplate>
            <div class="content_pane_cont" id="contentPane" align="center">
                <%--<asp:UpdatePanel ID="UpdatePanel1" runat="server">
            <ContentTemplate>--%>
                <table id="tblgrid" runat="server" align="center" width="100%">
                    <tr>
                        <td align="center" colspan="3" style="height: 14px">
                            <asp:UpdateProgress ID="UpdateProgress2" runat="server" AssociatedUpdatePanelID="up1"
                                DisplayAfter="0">
                                <ProgressTemplate>
                                    <img src="../image/progress new.gif" />
                                </ProgressTemplate>
                            </asp:UpdateProgress>
                        </td>
                    </tr>
                    <tr>
                        <td align="left" colspan="3">
                            <asp:ImageButton ID="tbcreate" runat="server" CssClass="button" OnClick="Button1_Click"
                                Text="Create" ImageUrl="~/images/create.gif" />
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
                                        &nbsp; &nbsp; Vendor Details :
                                    </td>
                                </tr>
                                <tr>
                                    <td colspan="6" align="center">
                                        <asp:Label ID="lblStatus" runat="server" ViewStateMode="Disabled" CssClass="lblStatus"
                                            Visible="false" Font-Size="12pt" ForeColor="Red"></asp:Label>
                                        <asp:Label ID="lblMsg" runat="server" Font-Size="11pt" EnableViewState="false" Font-Names="Times New Roman"
                                            ForeColor="Red"></asp:Label>
                                    </td>
                                </tr>
                                <tr>
                                    <td colspan="6">
                                        <table style="width: 100%">
                                            <tr>
                                                <td align="right" style="width: 23%; height: 25px; color: #000000; padding-top: 5px">
                                                    Vendor Name<span style="color: red">*</span>
                                                </td>
                                                <td style="width: 1%; height: 25px; padding-top: 5px">
                                                    :
                                                </td>
                                                <td style="width: 26%; height: 25%; padding-top: 5px" align="left">
                                                    <asp:TextBox ID="txtvendorname" runat="server" ValidationGroup="g1" TabIndex="1"
                                                        Width="200px"></asp:TextBox>
                                                </td>
                                                <td style="width: 19%; color: #000000; height: 25px; padding-top: 5px" align="right">
                                                    Contact Person<span style="color: red">*</span>
                                                </td>
                                                <td style="width: 1%; height: 25px; padding-top: 5px">
                                                    :
                                                </td>
                                                <td style="width: 30%; height: 25%;" align="left">
                                                    <asp:TextBox ID="txtcperson" runat="server" ValidationGroup="g1" TabIndex="2" Width="200px"></asp:TextBox>
                                                </td>
                                            </tr>
                                            <tr>
                                                <td style="color: #000000; height: 25px;" align="right">
                                                    Office Address<span style="color: red">*</span>
                                                </td>
                                                <td style="height: 25px;">
                                                    <span style="font-size: 9pt">:</span>
                                                </td>
                                                <td style="height: 25px;" align="left">
                                                    <asp:TextBox ID="txtoffaddress" runat="server" Width="200px" Height="70px" TabIndex="3"
                                                        ValidationGroup="g1" TextMode="MultiLine">
                                                    </asp:TextBox>
                                                </td>
                                                <td style="width: 19%; color: #000000; height: 25px; padding-top: 5px" align="right">
                                                    Website
                                                </td>
                                                <td style="width: 1%; height: 25px; padding-top: 5px">
                                                    :
                                                </td>
                                                <td style="width: 30%; height: 25%;" align="left">
                                                    <asp:TextBox ID="txtwebsite" runat="server" ValidationGroup="g1" TabIndex="4" Width="200px"></asp:TextBox>
                                                </td>
                                            </tr>
                                            <tr>
                                                <td align="right" style="width: 23%; height: 25px; color: #000000; padding-top: 5px">
                                                    E-Mail Id
                                                </td>
                                                <td style="width: 1%; height: 25px; padding-top: 5px">
                                                    :
                                                </td>
                                                <td style="width: 26%; height: 25%; padding-top: 5px" align="left">
                                                    <asp:TextBox ID="txtemail" runat="server" ValidationGroup="g1" TabIndex="5" Width="200px"></asp:TextBox>
                                                </td>
                                                <td style="color: #000000; height: 25px;" align="right">
                                                </td>
                                                <td style="height: 25px;" align="left">
                                                </td>
                                                <td style="font-size: 6pt; height: 25px;" align="left">
                                                </td>
                                            </tr>
                                            <tr>
                                                <td align="right" style="color: #000000; height: 25px;">
                                                    Country<span style="color: red">*</span>
                                                </td>
                                                <td style="height: 25px;">
                                                    :
                                                </td>
                                                <td align="left" style="height: 25px;">
                                                    <asp:DropDownList ID="ddlcountry" runat="server" Width="200px" TabIndex="6" AutoPostBack="True"
                                                        OnSelectedIndexChanged="ddlcountry_SelectedIndexChanged">
                                                        <asp:ListItem Value="0">-- Select Country --</asp:ListItem>
                                                    </asp:DropDownList>
                                                </td>
                                                <td align="right" style="color: #000000; height: 25px;">
                                                    State<span style="color: red">*</span>
                                                </td>
                                                <td align="left" style="height: 25px;">
                                                    :
                                                </td>
                                                <td align="left" style="font-size: 6pt; height: 25px;">
                                                    <asp:DropDownList ID="ddlstate" runat="server" AutoPostBack="True" TabIndex="7" OnSelectedIndexChanged="ddlstate_SelectedIndexChanged"
                                                        Width="200px">
                                                        <asp:ListItem Value="0">-- Select State --</asp:ListItem>
                                                    </asp:DropDownList>
                                                </td>
                                            </tr>
                                            <tr>
                                                <td align="right" style="color: #000000; height: 25px;">
                                                    District<span style="color: red">*</span>
                                                </td>
                                                <td style="height: 25px;">
                                                    :
                                                </td>
                                                <td align="left" style="height: 25px;">
                                                    <asp:DropDownList ID="ddldistrict" runat="server" AutoPostBack="True" OnSelectedIndexChanged="ddldistrict_SelectedIndexChanged"
                                                        TabIndex="7" Width="200px">
                                                        <asp:ListItem Value="0">-- Select District --</asp:ListItem>
                                                    </asp:DropDownList>
                                                </td>
                                                <td align="right" style="color: #000000; height: 25px;">
                                                    City<span style="color: red">*</span>
                                                </td>
                                                <td align="left" style="height: 25px;">
                                                    :
                                                </td>
                                                <td align="left" style="font-size: 6pt; height: 25px;">
                                                    <asp:DropDownList ID="ddlcity" runat="server" AutoPostBack="True" OnSelectedIndexChanged="ddlcity_SelectedIndexChanged"
                                                        TabIndex="8" Width="200px">
                                                    </asp:DropDownList>
                                                </td>
                                            </tr>
                                            <tr>
                                                <td align="right" style="width: 23%; height: 25px; color: #000000; padding-top: 5px">
                                                    Pin Code<span style="color: red">*</span>
                                                </td>
                                                <td style="width: 1%; height: 25px; padding-top: 5px">
                                                    :
                                                </td>
                                                <td style="width: 26%; height: 25%; padding-top: 5px" align="left">
                                                    <asp:TextBox ID="txtpincode" runat="server" ValidationGroup="g1" ReadOnly="true"
                                                        Width="200px" TabIndex="9" MaxLength="6" onkeypress="return isNumberKey(event)"></asp:TextBox>
                                                </td>
                                                <td style="width: 19%; color: #000000; height: 25px; padding-top: 5px" align="right">
                                                    Mobile<span style="color: red">*</span>
                                                </td>
                                                <td style="width: 1%; height: 25px; padding-top: 5px">
                                                    :
                                                </td>
                                                <td style="width: 30%; height: 25%;" align="left">
                                                    <asp:TextBox ID="txtmobile" runat="server" ValidationGroup="g1" Width="200px" MaxLength="10"
                                                        TabIndex="10" onkeypress="return isNumberKey(event)"></asp:TextBox>
                                                </td>
                                            </tr>
                                            <tr>
                                                <td align="right" style="width: 23%; height: 25px; color: #000000; padding-top: 5px">
                                                    Phone No.
                                                </td>
                                                <td style="width: 1%; height: 25px; padding-top: 5px">
                                                    :
                                                </td>
                                                <td style="width: 26%; height: 25%; padding-top: 5px" align="left">
                                                    <asp:TextBox ID="txtphoneno" runat="server" ValidationGroup="g1" Width="200px" TabIndex="11"
                                                        onkeypress="return isNumberKey(event)"></asp:TextBox>
                                                </td>
                                                <td style="width: 19%; color: #000000; height: 25px; padding-top: 5px" align="right">
                                                    Fax No.
                                                </td>
                                                <td style="width: 1%; height: 25px; padding-top: 5px">
                                                    :
                                                </td>
                                                <td style="width: 30%; height: 25%;" align="left">
                                                    <asp:TextBox ID="txtfaxno" runat="server" ValidationGroup="g1" Width="200px" MaxLength="10"
                                                        TabIndex="12" onkeypress="return isNumberKey(event)"></asp:TextBox>
                                                </td>
                                            </tr>
                                            <tr>
                                                <td colspan="6">
                                                </td>
                                            </tr>
                                            <tr>
                                                <td style="border-bottom: #0099CC 1px solid; padding-bottom: 7px;" colspan="6">
                                                    <hr style="border-top: #0099CC 1px solid;" />
                                                    &nbsp;<span style="font-weight: bold; padding-left: 40px;"> Company Details : </span>
                                                </td>
                                            </tr>
                                            <tr>
                                                <td colspan="6">
                                                </td>
                                            </tr>
                                            <tr>
                                                <td style="color: #000000; height: 25px;" align="right">
                                                    Address<span style="color: red">*</span>
                                                </td>
                                                <td style="height: 25px;">
                                                    <span style="font-size: 9pt">:</span>
                                                </td>
                                                <td style="height: 25px;" align="left">
                                                    <asp:TextBox ID="txtCAddress" runat="server" Width="200px" Height="70px" TabIndex="13"
                                                        ValidationGroup="g1" TextMode="MultiLine">
                                                    </asp:TextBox>
                                                </td>
                                                <td style="color: #000000; height: 25px;" align="right">
                                                    Country<span style="color: red">*</span>
                                                </td>
                                                <td style="height: 25px;" align="left">
                                                    &nbsp;:
                                                </td>
                                                <td style="font-size: 6pt; height: 25px;" align="left">
                                                    <asp:DropDownList ID="ddlCCountry" runat="server" Width="200px" TabIndex="14" AutoPostBack="True"
                                                        OnSelectedIndexChanged="ddlCCountry_SelectedIndexChanged">
                                                        <asp:ListItem Value="0">-- Select Country --</asp:ListItem>
                                                    </asp:DropDownList>
                                                </td>
                                            </tr>
                                            <tr>
                                                <td style="color: #000000; height: 25px;" align="right">
                                                    State<span style="color: red">*</span>
                                                </td>
                                                <td style="height: 25px;">
                                                    :
                                                </td>
                                                <td style="height: 25px;" align="left">
                                                    <asp:DropDownList ID="ddlCState" runat="server" AutoPostBack="True" TabIndex="15"
                                                        Width="200px" OnSelectedIndexChanged="ddlCState_SelectedIndexChanged1">
                                                        <asp:ListItem Value="0">-- Select State --</asp:ListItem>
                                                    </asp:DropDownList>
                                                </td>
                                                <td style="color: #000000; height: 25px;" align="right">
                                                    District<span style="color: red">*</span>
                                                </td>
                                                <td style="height: 25px;" align="left">
                                                    :
                                                </td>
                                                <td style="font-size: 6pt; height: 25px;" align="left">
                                                    <asp:DropDownList ID="ddlcdistrict" runat="server" OnSelectedIndexChanged="ddlcdistrict_SelectedIndexChanged"
                                                        AutoPostBack="True" TabIndex="16" Width="200px">
                                                        <asp:ListItem Value="0">-- Select District --</asp:ListItem>
                                                    </asp:DropDownList>
                                                </td>
                                            </tr>
                                            <tr>
                                                <td align="right" style="width: 23%; height: 25px; color: #000000; padding-top: 5px">
                                                    City<span style="color: red">*</span>
                                                </td>
                                                <td style="width: 1%; height: 25px; padding-top: 5px">
                                                    :
                                                </td>
                                                <td style="width: 26%; height: 25%; padding-top: 5px" align="left">
                                                    <asp:DropDownList ID="ddlCCity" runat="server" AutoPostBack="True" OnSelectedIndexChanged="ddlCCity_SelectedIndexChanged"
                                                        TabIndex="16" Width="200px">
                                                        <asp:ListItem Value="0">-- Select City --</asp:ListItem>
                                                    </asp:DropDownList>
                                                </td>
                                                <td style="width: 19%; color: #000000; height: 25px; padding-top: 5px" align="right">
                                                    Pincode<span style="color: red">*</span>
                                                </td>
                                                <td style="width: 1%; height: 25px; padding-top: 5px">
                                                    :
                                                </td>
                                                <td style="width: 30%; height: 25%;" align="left">
                                                    <asp:TextBox ID="txtCpincode" runat="server" ValidationGroup="g1" ReadOnly="true"
                                                        Width="200px" MaxLength="6" TabIndex="17" onkeypress="return isNumberKey(event)"></asp:TextBox>
                                                </td>
                                            </tr>
                                            <tr>
                                                <td align="right" style="width: 23%; height: 25px; color: #000000; padding-top: 5px">
                                                    Mobile No.<span style="color: Red">*</span>
                                                </td>
                                                <td style="width: 1%; height: 25px; padding-top: 5px">
                                                    :
                                                </td>
                                                <td style="width: 26%; height: 25%; padding-top: 5px" align="left">
                                                    <asp:TextBox ID="txtCmobile" runat="server" ValidationGroup="g1" Width="200px" MaxLength="10"
                                                        TabIndex="18" onkeypress="return isNumberKey(event)"></asp:TextBox>
                                                </td>
                                                <td style="width: 19%; color: #000000; height: 25px; padding-top: 5px" align="right">
                                                    Phone No.
                                                </td>
                                                <td style="width: 1%; height: 25px; padding-top: 5px">
                                                    :
                                                </td>
                                                <td style="width: 30%; height: 25%;" align="left">
                                                    <asp:TextBox ID="txtCPhone" runat="server" ValidationGroup="g1" Width="200px" TabIndex="19"
                                                        onkeypress="return isNumberKey(event)"></asp:TextBox>
                                                </td>
                                            </tr>
                                            <tr style="color: #000000">
                                                <td align="right" style="height: 24px">
                                                    TIN/GRN No.<span style="color: Red">*</span>
                                                </td>
                                                <td style="height: 24px">
                                                    :
                                                </td>
                                                <td align="left" style="height: 24px">
                                                    <asp:TextBox ID="txttin" runat="server" ValidationGroup="g1" Width="200px" TabIndex="13"
                                                        onkeypress="return enter (event)"></asp:TextBox>
                                                </td>
                                                <td align="right" style="height: 24px">
                                                    Status
                                                </td>
                                                <td align="left" style="height: 24px">
                                                    :
                                                </td>
                                                <td align="left" style="height: 24px">
                                                    <asp:RadioButtonList ID="rdblist" runat="server" TabIndex="20" RepeatDirection="Horizontal">
                                                        <asp:ListItem Value="1" Selected="True">Active</asp:ListItem>
                                                        <asp:ListItem Value="0">Deactive</asp:ListItem>
                                                    </asp:RadioButtonList>
                                                </td>
                                            </tr>
                                            <tr style="color: #000000">
                                                <td align="right" colspan="6">
                                                    <hr style="border-top: 1px solid #0099CC;" />
                                                    &nbsp;
                                                </td>
                                            </tr>
                                        </table>
                                    </td>
                                </tr>
                                <tr style="color: #000000">
                                    <td align="center" colspan="6">
                                        <asp:UpdateProgress ID="UpdateProgress1" runat="server" AssociatedUpdatePanelID="up1"
                                            DisplayAfter="0">
                                            <ProgressTemplate>
                                                <img src="../image/progress new.gif" />
                                            </ProgressTemplate>
                                        </asp:UpdateProgress>
                                    </td>
                                </tr>
                                <tr>
                                    <td style="text-align: center" align="center" colspan="6">
                                        <asp:HiddenField ID="HiddenField2" runat="server"></asp:HiddenField>
                                        &nbsp; &nbsp;
                                        <asp:ImageButton ID="btUpdate" runat="server" CssClass="button" ImageUrl="~/images/but_update.gif"
                                            OnClientClick="return valid();" OnClick="btnUpdate_Click" Text="Update" ValidationGroup="g1"
                                            Style="height: 17px" />
                                        &nbsp; &nbsp;
                                        <asp:ImageButton ID="btSave" runat="server" CssClass="button" ImageUrl="~/images/but_save.gif"
                                            OnClientClick="return valid();" OnClick="btSave_Click" Text="Save" ValidationGroup="g1"
                                            TabIndex="21" Style="height: 17px" />
                                        &nbsp;
                                        <asp:ImageButton ID="Button4" runat="server" CausesValidation="False" CssClass="button"
                                            ImageUrl="~/images/but_cancel.gif" OnClick="btnCancel_Click" TabIndex="22" Text="Cancel"
                                            Style="height: 17px" />
                                        &nbsp;&nbsp;<br />
                                        <asp:HiddenField ID="HiddenField1" runat="server"></asp:HiddenField>
                                        <asp:HiddenField ID="hdDP" runat="server"></asp:HiddenField>
                                    </td>
                                </tr>
                                <tr>
                                    <td style="width: 28%; text-align: center" align="center" colspan="6">
                                        <asp:ValidationSummary ID="ValidationSummary1" runat="server" ValidationGroup="g1"
                                            ShowSummary="False" ShowMessageBox="True"></asp:ValidationSummary>
                                        &nbsp; &nbsp; &nbsp; &nbsp;&nbsp; &nbsp;&nbsp;
                                        <asp:HiddenField ID="hdPUC" runat="server"></asp:HiddenField>
                                    </td>
                                </tr>
                            </table>
                        </td>
                    </tr>
                    <tr>
                        <td colspan="3">
                            <table id="tbl89" runat="server">
                                <tr>
                                    <td align="right">
                                        <asp:ImageButton ID="ImageButton1" runat="server" CausesValidation="False" TabIndex="23"
                                            ImageUrl="../Images/Excel-32-d.gif" OnClick="ImageButton1_Click" ToolTip="Export To Excel" />
                                    </td>
                                </tr>
                                <tr>
                                    <td>
                                        <asp:Repeater ID="StateGrid" runat="server" OnItemCommand="StateGrid_ItemCommand">
                                            <HeaderTemplate>
                                                <table id="tblDataTables" cellpadding="0" cellspacing="0" class="display format"
                                                    style="width: 100%;">
                                                    <thead>
                                                        <tr class="repHeader">
                                                            <th style="width: 20px">
                                                                S. No.
                                                            </th>
                                                            <th align="left" style="width: 100px">
                                                                TIN/GRN No.
                                                            </th>
                                                            <th align="left" style="width: 100px">
                                                                Vendor Name
                                                            </th>
                                                            <th align="left" style="width: 100px">
                                                                Contact Person
                                                            </th>
                                                            <th align="left" style="width: 150px">
                                                                Office Address
                                                            </th>
                                                            <th align="left" style="width: 100px">
                                                               Created By
                                                            </th>
                                                            <th align="left" style="width: 150px">
                                                                Office State
                                                            </th>
                                                            <th align="left" style="width: 100px">
                                                                Office City
                                                            </th>
                                                            <th align="center" style="width: 100px">
                                                                Office Pin Code
                                                            </th>
                                                            <th align="center" style="width: 100px">
                                                                Ofice Mobile No.
                                                            </th>
                                                            <th align="left" style="width: 100px">
                                                                Office Email Id
                                                            </th>
                                                            <th align="center" style="width: 80px">
                                                                Status
                                                            </th>
                                                            <th align="center" style="width: 60px">
                                                                Edit
                                                            </th>
                                                            <th align="center" style="width: 130px">
                                                                More Details
                                                            </th>
                                                        </tr>
                                                    </thead>
                                            </HeaderTemplate>
                                            <ItemTemplate>
                                                <tr class="repOdd">
                                                    <td style="width: 20px; vertical-align: middle;">
                                                        <asp:Label ID="Sno" runat="server" Text='<%# Getno()%>'></asp:Label>
                                                    </td>
                                                    <td align="left" style="width: 100px; vertical-align: middle;">
                                                        <%# Eval("vTIN")%>
                                                    </td>
                                                    <td align="left" style="width: 100px; vertical-align: middle;">
                                                        <%# Eval("vName")%>
                                                    </td>
                                                    <td align="left" style="width: 100px; vertical-align: middle;">
                                                        <%# Eval("contactperson")%>
                                                    </td>
                                                    <td align="left" style="width: 100px; vertical-align: middle;">
                                                        <%# Eval("oaddress")%>
                                                    </td>
                                                    <td align="left" style="width: 100px; vertical-align: middle;">
                                                        <%# Eval("CreatedName")%>
                                                    </td>
                                                    <td align="left" style="width: 100px; vertical-align: middle;">
                                                        <%# Eval("ostatename")%>
                                                    </td>
                                                    <td align="left" style="width: 100px; vertical-align: middle;">
                                                        <%# Eval("ocityname")%>
                                                    </td>
                                                    <td align="center" style="width: 100px; vertical-align: middle;">
                                                        <%# Eval("opincode")%>
                                                    </td>
                                                    <td align="center" style="width: 100px; vertical-align: middle;">
                                                        <%# Eval("oMobile")%>
                                                    </td>
                                                    <td align="left" style="width: 100px; vertical-align: middle;">
                                                        <%# Eval("oemail")%>
                                                    </td>
                                                    <td align="center" style="width: 80px; vertical-align: middle;">
                                                        <%# Eval("VActive")%>
                                                    </td>
                                                    <td align="center" style="width: 60px; vertical-align: middle;">
                                                        <asp:ImageButton ID="Ed1" runat="server" CommandArgument='<%# Eval("VID") %>' CommandName="Edit"
                                                            ImageUrl="../Images/edit_inline.gif" />
                                                    </td>
                                                    <td align="center" style="width: 130px; vertical-align: middle;">
                                                        <a href="VendormasterRelated.aspx?id=<%#Eval("vid") %>" rel="gb_page_center[1000,850]"
                                                            title="Show Vendor Details">More Details</a>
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
                                    <td>
                                        <asp:GridView ID="GridView1" runat="server" Visible="false" AutoGenerateColumns="false"
                                            Height="133px" UseAccessibleHeader="False" Width="855px">
                                            <Columns>
                                                <asp:TemplateField HeaderText="S.No.">
                                                    <ItemTemplate>
                                                        <asp:Label ID="lblsno" runat="server" Text="<%# Getno() %>"></asp:Label>
                                                    </ItemTemplate>
                                                </asp:TemplateField>
                                                <asp:TemplateField HeaderText="TIN/GRN No.">
                                                    <ItemTemplate>
                                                        <asp:Label ID="lblVName" runat="server" Text='<%# Eval("vName") %>'></asp:Label>
                                                    </ItemTemplate>
                                                </asp:TemplateField>
                                                <asp:TemplateField HeaderText="Vendor Name">
                                                    <ItemTemplate>
                                                        <asp:Label ID="lblVName" runat="server" Text='<%# Eval("vName") %>'></asp:Label>
                                                    </ItemTemplate>
                                                </asp:TemplateField>
                                                <asp:TemplateField HeaderText="Contact Person">
                                                    <ItemTemplate>
                                                        <asp:Label ID="lblCPerson" runat="server" Text='<%# Eval("contactperson") %>'></asp:Label>
                                                    </ItemTemplate>
                                                </asp:TemplateField>
                                                <asp:TemplateField HeaderText="Office Address">
                                                    <ItemTemplate>
                                                        <asp:Label ID="lblOfficeAdd" runat="server" Text='<%# Eval("oaddress") %>'></asp:Label>
                                                    </ItemTemplate>
                                                </asp:TemplateField>
                                                <asp:TemplateField HeaderText="Office Country">
                                                    <ItemTemplate>
                                                        <asp:Label ID="lblCountry" runat="server" Text='<%#Eval("ocountryname")%>'></asp:Label>
                                                    </ItemTemplate>
                                                </asp:TemplateField>
                                                <asp:TemplateField HeaderText="Office State">
                                                    <ItemTemplate>
                                                        <asp:Label ID="lblState" runat="server" Text='<%#Eval("ostatename")%>'></asp:Label>
                                                    </ItemTemplate>
                                                </asp:TemplateField>
                                                <asp:TemplateField HeaderText="OFfice City">
                                                    <ItemTemplate>
                                                        <asp:Label ID="lblcity" runat="server" Text='<%#Eval("ocityname")%>'></asp:Label>
                                                    </ItemTemplate>
                                                </asp:TemplateField>
                                                <asp:TemplateField HeaderText="Office Pin Code">
                                                    <ItemTemplate>
                                                        <asp:Label ID="lblpincode" runat="server" Text='<%#Eval("opincode")%>'></asp:Label>
                                                    </ItemTemplate>
                                                </asp:TemplateField>
                                                <asp:TemplateField HeaderText="Office Mobile">
                                                    <ItemTemplate>
                                                        <asp:Label ID="lblMobile" runat="server" Text='<%#Eval("oMobile")%>'></asp:Label>
                                                    </ItemTemplate>
                                                </asp:TemplateField>
                                                <asp:TemplateField HeaderText="Office Phone No.">
                                                    <ItemTemplate>
                                                        <asp:Label ID="lblPhone" runat="server" Text='<%#Eval("ophone")%>'></asp:Label>
                                                    </ItemTemplate>
                                                </asp:TemplateField>
                                                <asp:TemplateField HeaderText="Office Fax No.">
                                                    <ItemTemplate>
                                                        <asp:Label ID="lblFax" runat="server" Text='<%#Eval("ofax")%>'></asp:Label>
                                                    </ItemTemplate>
                                                </asp:TemplateField>
                                                <asp:TemplateField HeaderText="Office Email Id">
                                                    <ItemTemplate>
                                                        <asp:Label ID="lblEmailId" runat="server" Text='<%#Eval("oemail")%>'></asp:Label>
                                                    </ItemTemplate>
                                                </asp:TemplateField>
                                                <asp:TemplateField HeaderText="Website">
                                                    <ItemTemplate>
                                                        <asp:Label ID="lblWebsite" runat="server" Text='<%#Eval("website")%>'></asp:Label>
                                                    </ItemTemplate>
                                                </asp:TemplateField>
                                                <asp:TemplateField HeaderText="Company Address">
                                                    <ItemTemplate>
                                                        <asp:Label ID="lblCAddress" runat="server" Text='<%#Eval("caddress")%>'></asp:Label>
                                                    </ItemTemplate>
                                                </asp:TemplateField>
                                                <asp:TemplateField HeaderText="Company Country">
                                                    <ItemTemplate>
                                                        <asp:Label ID="lblCCountry" runat="server" Text='<%#Eval("ccountryname")%>'></asp:Label>
                                                    </ItemTemplate>
                                                </asp:TemplateField>
                                                <asp:TemplateField HeaderText="Company State">
                                                    <ItemTemplate>
                                                        <asp:Label ID="lblCState" runat="server" Text='<%#Eval("cstatename")%>'></asp:Label>
                                                    </ItemTemplate>
                                                </asp:TemplateField>
                                                <asp:TemplateField HeaderText="Company City">
                                                    <ItemTemplate>
                                                        <asp:Label ID="lblCCity" runat="server" Text='<%#Eval("ccityname")%>'></asp:Label>
                                                    </ItemTemplate>
                                                </asp:TemplateField>
                                                <asp:TemplateField HeaderText="Company Pin Code">
                                                    <ItemTemplate>
                                                        <asp:Label ID="lblCPincode" runat="server" Text='<%#Eval("cpincode")%>'></asp:Label>
                                                    </ItemTemplate>
                                                </asp:TemplateField>
                                                <asp:TemplateField HeaderText="Company Mobile No.">
                                                    <ItemTemplate>
                                                        <asp:Label ID="lblCMobile" runat="server" Text='<%#Eval("cmobile")%>'></asp:Label>
                                                    </ItemTemplate>
                                                </asp:TemplateField>
                                                <asp:TemplateField HeaderText="Company Phone No.">
                                                    <ItemTemplate>
                                                        <asp:Label ID="lblCPhone" runat="server" Text='<%#Eval("cphone")%>'></asp:Label>
                                                    </ItemTemplate>
                                                </asp:TemplateField>
                                                <asp:TemplateField HeaderText="Status">
                                                    <ItemTemplate>
                                                        <asp:Label ID="lblStatus" runat="server" Text='<%#Eval("Vactive")%>'></asp:Label>
                                                    </ItemTemplate>
                                                </asp:TemplateField>
                                            </Columns>
                                        </asp:GridView>
                                    </td>
                                </tr>
                            </table>
                        </td>
                    </tr>
                </table>
            </div>
        </ContentTemplate>
    </asp:UpdatePanel>
</asp:Content>
