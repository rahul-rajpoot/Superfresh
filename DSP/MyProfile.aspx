<%@ Page Title="" Language="C#" MasterPageFile="~/DSP/FRANCHdynamic.master" AutoEventWireup="true"
    CodeFile="MyProfile.aspx.cs" Inherits="BO_MyProfile" %>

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

        function toggleDropDownList(source) {
            if (!source.checked) {
                document.getElementById('<%= ddllbw.ClientID %>').selectedindex == 0;
            }
            document.getElementById('<%= ddllbw.ClientID %>').disabled = !source.checked;
        }

    </script>
    <div class="content_pane_cont" id="contentPane">
        <div class="content_pane_mid">
            <div class="content_pane_top_head">
            </div>
            <div class="content_pane_top_status">
                My Profile
            </div>
            <div class="content_pane_top_sep">
            </div>
        </div>
        <div class="div_form" style="max-height: 600px;">
            <table style="border: 1px solid #CAEEF3; width: 100%;" cellpadding="0" cellspacing="0">
                <tr>
                    <td style="padding-left: 15px; width: 90%" align="left">
                    </td>
                    <td align="center" style="width: 10%;">
                    </td>
                </tr>
                <tr>
                    <td colspan="2" align="center">
                        <asp:Label ID="lblMsg" runat="server" ForeColor="#C00000" EnableViewState="false"></asp:Label>
                    </td>
                </tr>
                <tr>
                    <td colspan="2" align="center">
                        <table id="FIELDSET1" runat="server" class="table" style="width: 77%; box-shadow: inset 0px 0px 0px #90B6D8;
                            border-radius: 10px;">
                            <tr>
                                <td colspan="6" style="border-bottom: #389Bc5 1px solid;" class="tableHeading">
                                    &nbsp; &nbsp;<strong> </strong><span style="color: rgb(2, 32, 56); font-family: Arial, sans-serif;
                                        font-size: 12px; font-style: normal; font-variant: normal; font-weight: bold;
                                        letter-spacing: normal; line-height: normal; orphans: auto; text-align: left;
                                        text-indent: 0px; text-transform: none; white-space: normal; widows: auto; word-spacing: 0px;
                                        -webkit-text-stroke-width: 0px; display: inline !important; float: none; background-color: rgb(255, 255, 255);">
                                        <asp:Label ID="manageHeading" runat="server"></asp:Label>
                                    </span>
                                </td>
                            </tr>
                            <tr>
                                <td colspan="6" style="width: 100%">
                                </td>
                            </tr>
                            <tr style="display: none;">
                                <td align="right" width="19%">
                                    Store Point Type<span style="color: red">*</span>
                                </td>
                                <td style="width: 1%; height: 32px" align="center">
                                    :
                                </td>
                                <td style="height: 32px" colspan="4" align="left" width="80%">
                                    <asp:RadioButtonList ID="radlogid" AutoPostBack="true" RepeatDirection="Horizontal"
                                        runat="server">
                                        <asp:ListItem Selected="True" Value="0">PDP-Branch</asp:ListItem>
                                         <asp:ListItem   Value="0">Branch</asp:ListItem>
                                        <asp:ListItem  Value="1">Franchisee</asp:ListItem>
                                         <asp:ListItem   Value="3">CNF</asp:ListItem>
                                          <asp:ListItem   Value="4">Stock Point</asp:ListItem>
                                        <asp:ListItem   Value="2">Warehouse</asp:ListItem>
                                    </asp:RadioButtonList>
                                </td>
                            </tr>
                            <tr>
                                <td colspan="6">
                                </td>
                            </tr>
                            <tr>
                                <td align="right" width="19%">
                                    <asp:Label ID="lbcode" runat="server" Font-Size="12px">D S P</asp:Label><span style="color: red">*</span>
                                </td>
                                <td style="width: 1%; height: 32px" align="center">
                                    :
                                </td>
                                <td align="left" style="height: 32px" width="30%">
                                    <asp:TextBox ID="txtBrCode" runat="server" Width="158px" MaxLength="15" placeholder=""
                                        onkeypress="return IsAlphaNumeric(event);" Font-Size="12px" ondrop="return false;"
                                        onpaste="return false;" TabIndex="3" Style="text-transform: uppercase;"></asp:TextBox>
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
                                    <asp:RequiredFieldValidator ID="RequiredFieldValidator1" runat="server" ControlToValidate="txtBrCode"
                                        Display="None" ErrorMessage="Enter Branch Code!!" SetFocusOnError="True" ValidationGroup="g1">*</asp:RequiredFieldValidator>
                                </td>
                                <td align="right" style="width: 19%; height: 32px">
                                    <%--Store Point Name--%><asp:Label ID="lblpointname" runat="server" Font-Size="12px">Name</asp:Label><span
                                        style="color: red">*</span>
                                </td>
                                <td style="height: 32px" align="center" width="1%">
                                    :
                                </td>
                                <td align="left" style="height: 32px" width="30%">
                                    <asp:TextBox ID="txtstoreName" runat="server" Width="158px" Font-Size="12px" Enabled="false" onkeyup="this.value=txtstoreName.value.toUpperCase();"></asp:TextBox>
                                    <asp:RequiredFieldValidator ID="RequiredFieldValidator2" runat="server" ControlToValidate="txtstoreName"
                                        Display="None" ErrorMessage="Enter Store Name!!" SetFocusOnError="True" ValidationGroup="g1">*</asp:RequiredFieldValidator>
                                </td>
                            </tr>
                            <tr>
                                <td align="right" width="19%">
                                    Contact Person<span style="color: red">*</span>
                                </td>
                                <td align="center" style="width: 1%">
                                    :
                                </td>
                                <td align="left" style="height: 32px" width="30%">
                                    <asp:TextBox ID="txtcontctperson" Font-Size="12px"  Enabled="false" onkeyup="this.value=txtcontctperson.value.toUpperCase();"
                                        runat="server" Width="158px"></asp:TextBox>
                                    <asp:RequiredFieldValidator ID="RequiredFieldValidator3" runat="server" ControlToValidate="txtcontctperson"
                                        Display="None" ErrorMessage="Enter Contact Person!!" SetFocusOnError="True" ValidationGroup="g1">*</asp:RequiredFieldValidator>
                                </td>
                                <td align="right" style="height: 32px; font-size: 12px;" width="19%">
                                    Address<span style="color: red">*</span>
                                </td>
                                <td style="height: 32px" align="center" width="1%">
                                    :
                                </td>
                                <td align="left" style="width: 30%; height: 32px">
                                    <asp:TextBox ID="txtAddress" runat="server" Height="45px" Width="158px" Font-Size="12px"
                                        TextMode="MultiLine"></asp:TextBox>
                                </td>
                            </tr>
                            <tr>
                                <td align="right" width="19%">
                                    Country<span style="color: red">*</span>
                                </td>
                                <td align="center" style="width: 1%">
                                    :
                                </td>
                                <td align="left" style="height: 32px" width="30%">
                                    <asp:DropDownList ID="ddlcountry" runat="server"  Enabled="false" Font-Size="12px" Width="158px" OnSelectedIndexChanged="ddlcountry_SelectedIndexChanged"
                                        AutoPostBack="true">
                                    </asp:DropDownList>
                                    <asp:RequiredFieldValidator ID="RequiredFieldValidator5" runat="server" ControlToValidate="ddlcountry"
                                        Display="Dynamic" ErrorMessage="Select Country !!" SetFocusOnError="True" ValidationGroup="g1"
                                        InitialValue="--Country--">*</asp:RequiredFieldValidator>
                                </td>
                                <td align="right" style="height: 32px; font-size: 12px;" width="19%">
                                    State<span style="color: red">*</span>
                                </td>
                                <td style="height: 32px" align="center" width="1%">
                                    :
                                </td>
                                <td align="left" style="height: 32px" width="30%">
                                    <asp:DropDownList ID="ddlstate" runat="server"  Enabled="false" Width="158px" AutoPostBack="true"
                                        Font-Size="12px" OnSelectedIndexChanged="ddlstate_SelectedIndexChanged">
                                    </asp:DropDownList>
                                    <asp:RequiredFieldValidator ID="RequiredFieldValidator8" runat="server" ControlToValidate="ddlstate"
                                        Display="Dynamic" ErrorMessage="Select State !!" SetFocusOnError="True" ValidationGroup="g1"
                                        InitialValue="--Select State--">*</asp:RequiredFieldValidator>
                                </td>
                            </tr>
                            <tr>
                                <td align="right" width="19%">
                                    District<span style="color: red">*</span>
                                </td>
                                <td align="center" style="width: 1%">
                                    :
                                </td>
                                <td align="left" style="height: 32px" width="30%">
                                    <asp:DropDownList ID="ddldistrict" runat="server"  Enabled="false" Width="158px" Font-Size="12px"
                                        AutoPostBack="true" OnSelectedIndexChanged="ddldistrict_SelectedIndexChanged">
                                    </asp:DropDownList>
                                    <asp:RequiredFieldValidator ID="RequiredFieldValidator4" runat="server" ControlToValidate="ddldistrict"
                                        Display="Dynamic" ErrorMessage="Select District !!" SetFocusOnError="True" ValidationGroup="g1"
                                        InitialValue="--District--">*</asp:RequiredFieldValidator>
                                </td>
                                <td align="right" style="height: 32px; font-size: 12px;" width="19%">
                                    City<span style="color: Red;">*</span>
                                </td>
                                <td style="height: 32px" align="center" width="1%">
                                    :
                                </td>
                                <td align="left" style="height: 32px" width="30%">
                                    <asp:DropDownList ID="ddlcity" runat="server" Width="158px"  Enabled="false" Font-Size="12px" AutoPostBack="true"
                                        OnSelectedIndexChanged="ddlcity_SelectedIndexChanged">
                                    </asp:DropDownList>
                                    <asp:RequiredFieldValidator ID="RequiredFieldValidator6" runat="server" ControlToValidate="ddlcity"
                                        Display="Dynamic" ErrorMessage="Select City !!" SetFocusOnError="True" ValidationGroup="g1"
                                        InitialValue="--City--">*</asp:RequiredFieldValidator>
                                </td>
                            </tr>
                            <tr>
                                <td align="right" width="19%">
                                    Pincode<span style="color: Red;">*</span>
                                </td>
                                <td align="center" style="width: 1%">
                                    :
                                </td>
                                <td align="left" style="height: 32px" width="30%">
                                    <asp:TextBox ID="txtbxpincode" ReadOnly="true"  Enabled="false" runat="server" Width="158px" Font-Size="12px"
                                        MaxLength="6" onpaste="return false" onkeypress="return isNumberKey(event)"></asp:TextBox>
                                </td>
                                <td align="right" style="height: 32px; font-size: 12px;" width="19%">
                                    Phone No.
                                </td>
                                <td align="center" width="1%">
                                    :
                                </td>
                                <td align="left" style="height: 32px" width="30%">
                                    <asp:TextBox ID="txtphone" runat="server" MaxLength="50" onpaste="return false" Font-Size="12px"
                                        Width="158px" onkeypress="return isNumberKey(event)"></asp:TextBox>
                                </td>
                            </tr>
                            <tr>
                                <td align="right" width="19%">
                                    Mobile No.<span style="color: red">*</span>
                                </td>
                                <td style="width: 1%; height: 32px" align="center">
                                    :
                                </td>
                                <td align="left" style="height: 32px" width="30%">
                                    <asp:TextBox ID="txtmobile" runat="server" MaxLength="50" onpaste="return false"
                                        Width="158px" Font-Size="12px" onkeypress="return isNumberKey(event)"></asp:TextBox>
                                </td>
                                <td align="right" style="height: 32px; font-size: 12px;" width="19%">
                                    Fax
                                </td>
                                <td align="center" width="1%">
                                    :
                                </td>
                                <td align="left" style="height: 32px" width="30%">
                                    <asp:TextBox ID="txtfax" runat="server" Width="158" Font-Size="12px" MaxLength="10"></asp:TextBox>
                                </td>
                            </tr>
                            <tr>
                                <td align="right" width="19%">
                                    Email ID
                                </td>
                                <td style="width: 1%; height: 32px" align="center">
                                    :
                                </td>
                                <td align="left" style="height: 32px" width="30%">
                                    <asp:TextBox ID="txtemail" runat="server" Width="158px" Font-Size="12px"></asp:TextBox>
                                </td>
                                <td align="right" style="height: 32px; font-size: 12px;" width="19%">
                                    Status
                                </td>
                                <td style="height: 32px" align="center" width="1%">
                                    :
                                </td>
                                <td align="left" style="height: 32px" width="30%">
                                    <asp:RadioButtonList ID="RadioButtonList1" runat="server" Enabled="false" RepeatDirection="Horizontal">
                                        <asp:ListItem Selected="True" Value="1">Active</asp:ListItem>
                                        <asp:ListItem Value="0">Deactive</asp:ListItem>
                                    </asp:RadioButtonList>
                                </td>
                            </tr>
                            <tr>
                                <td align="right" width="19%">
                                    TIN/GRN No.<span style="color: red">*</span>
                                </td>
                                <td style="width: 1%; height: 32px" align="center">
                                    :
                                </td>
                                <td align="left" style="height: 32px" width="30%">
                                    <asp:TextBox ID="txttinno" runat="server" Width="158px" onkeyup="this.value=txtAddress.value.toUpperCase();"></asp:TextBox>
                                    <asp:RequiredFieldValidator ID="RequiredFieldValidator7" runat="server" ControlToValidate="txttinno"
                                        Display="None" Font-Size="12px" ErrorMessage="Enter Tin No.!!" SetFocusOnError="True"
                                        ValidationGroup="g1">*</asp:RequiredFieldValidator>
                                </td>
                                <td align="right" style="height: 32px" width="19%">
                                </td>
                                <td style="height: 32px" align="center" width="1%">
                                </td>
                                <td align="left" style="height: 32px" width="30%">
                                </td>
                            </tr>
                            <tr id="trontinno" runat="server" visible="false">
                                <td align="right" width="19%">
                                    Local Basket
                                </td>
                                <td style="width: 1%; height: 32px" align="center">
                                    :
                                </td>
                                <td align="left" style="height: 32px" width="30%">
                                    <asp:CheckBox ID="chklbw" runat="server" Enabled="false" onclick="toggleDropDownList(this);" />
                                </td>
                                <td align="right" style="height: 32px; font-size: 12px;" width="19%">
                                    Local Basket Warehouse
                                </td>
                                <td style="height: 32px" align="center" width="1%">
                                    <span style="color: black">:</span>
                                </td>
                                <td align="left" style="height: 32px" width="30%">
                                    <asp:DropDownList ID="ddllbw" runat="server" Width="158" Enabled="false" Font-Size="12px">
                                    </asp:DropDownList>
                                </td>
                            </tr>
                            <tr>
                                <td align="center" colspan="6">
                                </td>
                            </tr>
                            <tr>
                                <td align="center" colspan="6">
                                    <asp:ImageButton ID="btUpdate" runat="server" CommandArgument='<%# Eval("brid") %>'
                                        CommandName="Update" ToolTip="Update City" ImageUrl="~/images/but_update.gif"
                                        OnClick="Button3_Click" ValidationGroup="g1" />
                                    <asp:ImageButton ID="Button4" runat="server" CommandArgument='<%# Eval("brid") %>'
                                        CommandName="Cancel" ToolTip="Cancel News" ImageUrl="~/images/but_cancel.gif"
                                        OnClick="Button4_Click" />
                                </td>
                            </tr>
                            <tr>
                                <td style="width: 19%">
                                </td>
                                <td style="width: 1%">
                                </td>
                                <td colspan="2" style="width: 49%">
                                    <asp:ValidationSummary ID="ValidationSummary1" runat="server" ShowMessageBox="True"
                                        ShowSummary="False" ValidationGroup="g1" />
                                </td>
                                <td style="width: 1%">
                                </td>
                                <td style="width: 30%">
                                </td>
                            </tr>
                        </table>
                    </td>
                </tr>
            </table>
        </div>
    </div>
</asp:Content>
