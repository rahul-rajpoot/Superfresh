<%@ Page Title="" Language="C#" MasterPageFile="~/CNF/CNFdynamic.master" AutoEventWireup="true" CodeFile="manageFranchisee.aspx.cs" Inherits="CNF_manageFranchisee" %>

<asp:Content ID="Content1" ContentPlaceHolderID="ContentPlaceHolder1" runat="Server">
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
						{ "sType": 'string-case', "aTargets": [10] }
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
    <script type="text/javascript">
     function isNumberKey(evt) {
            var charCode = (evt.which) ? evt.which : event.keyCode
            if (charCode > 31 && (charCode < 44 || charCode > 57)) {
                alert("Please Enter Only Numeric Value:");
                return false;
            }

            return true;
        }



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

        //____________________________________________

        function checkallvalid() {
            if (document.getElementById("ctl00_txtfranchiseename_ContentPlaceHolder1").value = "") {
                alert("Please enter franchisee name!");
                document.getElementById("<%=txtfranchiseename.ClientID %>").focus();
                return false;            
            }
            if (document.getElementById("<%=txtfranchiseecode.ClientID %>").value = "") {
                alert("Please enter franchisee code!");
                document.getElementById("<%=txtfranchiseecode.ClientID %>").focus();
                return false;
            }
            if (document.getElementById("<%=txtcontactperson.ClientID %>").value = "") {
                alert("Please enter contact person!");
                document.getElementById("<%=txtcontactperson.ClientID %>").focus();
                return false;
            }
            if (document.getElementById("<%=txtaddress.ClientID %>").value = "") {
                alert("Please enter address!");
                document.getElementById("<%=txtaddress.ClientID %>").focus();
                return false;
            }
            if (document.getElementById("<%=ddlcountry.ClientID %>").value = "0") {
                alert("Please select country!");
                document.getElementById("<%=txtaddress.ClientID %>").focus();
                return false;
            }
            if (document.getElementById("<%=ddlstate.ClientID %>").value = "0") {
                alert("Please select state!");
                document.getElementById("<%=ddlstate.ClientID %>").focus();
                return false;
            }
            if (document.getElementById("<%=ddldistrict.ClientID %>").value = "0") {
                alert("Please select district!");
                document.getElementById("<%=ddldistrict.ClientID %>").focus();
                return false;
            }
            if (document.getElementById("<%=ddlcity.ClientID %>").value = "0") {
                alert("Please select city!");
                document.getElementById("<%=ddlcity.ClientID %>").focus();
                return false;
            }

            if (document.getElementById("<%=txtbxpincode.ClientID %>").value = ""||document.getElementById("<%=txtbxpincode.ClientID %>").value = "0") {
                alert("Please enter pin code!");
                document.getElementById("<%=txtbxpincode.ClientID %>").focus();
                return false;
            }
            if (document.getElementById("<%=txtmobile.ClientID %>").value = "0") {
                alert("Please enter mobile no.!");
                document.getElementById("<%=txtmobile.ClientID %>").focus();
                return false;
            }
          
        }


    </script>
    <div class="content_pane_top">
        <div class="content_pane_top_right">
            <div class="content_pane_mid">
                <div class="content_pane_top_head">
                </div>
                <div class="content_pane_top_status">
                    Manage Franchisee
                </div>
                <div class="content_pane_top_sep">
                </div>
            </div>
        </div>
    </div>
    <div class="content_pane_cont" id="contentPane">
        <div class="div_form">
            <%# Eval("contactperson")%>
            <table width="100%">
                <tr>
                    <td style="padding:20px 0 0 30px;">
                        <asp:ImageButton ID="btCreate" runat="server" CommandArgument='<%# Eval("brid") %>' CommandName="Create" ToolTip="Add New Record" OnClick="Button1_Click" ImageUrl="~/images/create.gif" Style="height: 17px" />
                    </td>
                </tr>
                <tr>
                    <td align="center" style="padding: 10px 0 0 0;">
                        <table id="FIELDSET1" runat="server" visible="false" class="table" style="width: 77%; box-shadow: inset 0px 0px 0px #90B6D8; border-radius: 10px;">
                            <tr>
                                <td colspan="6" style="border-bottom: #389Bc5 1px solid; font-family: Arial, sans-serif;" class="tableHeading">
                                    Create Franchisee
                                </td>
                            </tr>
                            <tr>
                                <td colspan="6" style="width: 100%">
                                </td>
                            </tr>
                            <tr>
                                <td align="right" width="19%">
                                    Franchisee<span style="color: red">*</span>
                                </td>
                                <td style="width: 1%; height: 32px" align="center">
                                    :
                                </td>
                                <td align="left" style="height: 32px" width="30%">
                                    <span id="error" style="color: Red; display: none">* Special Characters not allowed </span>
                                    <asp:TextBox ID="txtfranchiseename" runat="server" Width="158px" Font-Size="12px" Style="text-transform: capitalize;"></asp:TextBox>
                                    <asp:HiddenField ID="Hf_brid" runat="server" Value="0" />
                                </td>
                                <td align="right" style="width: 19%; height: 32px">
                                    Franchisee Code<span style="color: red">*</span>
                                </td>
                                <td style="height: 32px" align="center" width="1%">
                                    :
                                </td>
                                <td align="left" style="height: 32px" width="30%">
                                    <asp:TextBox ID="txtfranchiseecode" runat="server" Width="158px" Font-Size="12px" onkeypress="return IsAlphaNumeric(event);" Style="text-transform: uppercase;"></asp:TextBox>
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
                                    <asp:TextBox ID="txtcontactperson" Font-Size="12px" Style="text-transform: capitalize;" runat="server" Width="158px"></asp:TextBox>
                                </td>
                                <td align="right" style="height: 32px; font-size: 12px;" width="19%">
                                    Address<span style="color: red">*</span>
                                </td>
                                <td style="height: 32px" align="center" width="1%">
                                    :
                                </td>
                                <td align="left" style="width: 30%; height: 32px">
                                    <asp:TextBox ID="txtaddress" onkeyup="this.value=txtAddress.value.toUpperCase();" runat="server" Height="45px" Width="158px" Font-Size="12px" TextMode="MultiLine"></asp:TextBox>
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
                                    <asp:DropDownList ID="ddlcountry" runat="server" Font-Size="12px" Width="158px" AutoPostBack="true" OnSelectedIndexChanged="ddlcountry_SelectedIndexChanged">
                                    </asp:DropDownList>
                                </td>
                                <td align="right" style="height: 32px; font-size: 12px;" width="19%">
                                    State<span style="color: red">*</span>
                                </td>
                                <td style="height: 32px" align="center" width="1%">
                                    :
                                </td>
                                <td align="left" style="height: 32px" width="30%">
                                    <asp:DropDownList ID="ddlstate" runat="server" Width="158px" AutoPostBack="true" Font-Size="12px" OnSelectedIndexChanged="ddlstate_SelectedIndexChanged">
                                    </asp:DropDownList>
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
                                    <asp:DropDownList ID="ddldistrict" runat="server" Width="158px" Font-Size="12px" AutoPostBack="true" OnSelectedIndexChanged="ddldistrict_SelectedIndexChanged">
                                    </asp:DropDownList>
                                </td>
                                <td align="right" style="height: 32px; font-size: 12px;" width="19%">
                                    City<span style="color: Red;">*</span>
                                </td>
                                <td style="height: 32px" align="center" width="1%">
                                    :
                                </td>
                                <td align="left" style="height: 32px" width="30%">
                                    <asp:DropDownList ID="ddlcity" runat="server" Width="158px" Font-Size="12px" AutoPostBack="true" OnSelectedIndexChanged="ddlcity_SelectedIndexChanged">
                                    </asp:DropDownList>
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
                                    <asp:TextBox ID="txtbxpincode" ReadOnly="true" runat="server" Width="158px" Font-Size="12px" MaxLength="6" onpaste="return false" onkeypress="return isNumberKey(event)"></asp:TextBox>
                                </td>
                                <td align="right" style="height: 32px; font-size: 12px;" width="19%">
                                    Phone No.
                                </td>
                                <td align="center" width="1%">
                                    :
                                </td>
                                <td align="left" style="height: 32px" width="30%">
                                    <asp:TextBox ID="txtphone" runat="server" MaxLength="50" onpaste="return false" Font-Size="12px" Width="158px" onkeypress="return isNumberKey(event)"></asp:TextBox>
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
                                    <asp:TextBox ID="txtmobile" runat="server" MaxLength="50" onpaste="return false" Width="158px" Font-Size="12px" onkeypress="return isNumberKey(event)"></asp:TextBox>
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
                                    <asp:RadioButtonList ID="RadioButtonList1" runat="server" RepeatDirection="Horizontal">
                                        <asp:ListItem Selected="True" Value="1">Active</asp:ListItem>
                                        <asp:ListItem Value="0">Deactive</asp:ListItem>
                                    </asp:RadioButtonList>
                                </td>
                            </tr>
                            <tr>
                                <td align="right" width="19%">
                                    TIN/GRN No.
                                </td>
                                <td style="width: 1%; height: 32px" align="center">
                                    :
                                </td>
                                <td align="left" style="height: 32px" width="30%">
                                    <asp:TextBox ID="txttinno" runat="server" Width="158px" onkeyup="this.value=txtAddress.value.toUpperCase();"></asp:TextBox>
                                </td>
                                <td align="right" style="height: 32px; font-size: 12px;" width="19%">
                                    Credit Value
                                </td>
                                <td style="height: 32px" align="center" width="1%">
                                    :
                                </td>
                                <td align="left" style="height: 32px" width="30%">
                                    <asp:TextBox ID="txtcreditvalue" runat="server" Width="158px" onkeypress="return isNumberKey(event)" Text="0"></asp:TextBox>
                                </td>
                            </tr>
                            <tr id="Trcommission" runat="server" visible="false">
                                <td align="right" width="19%">
                                    Delivery Comm.<span style="color: red">*</span>
                                </td>
                                <td style="width: 1%; height: 32px" align="center">
                                    :
                                </td>
                                <td align="left" style="height: 32px" width="30%">
                                    <asp:TextBox ID="txtcommission" runat="server" Width="158px" onkeypress="return isNumberKey(event)" Text="0"></asp:TextBox>%
                                </td>
                                <td align="right" style="height: 32px; font-size: 12px;" width="19%">
                                    &nbsp;
                                </td>
                                <td style="height: 32px" align="center" width="1%">
                                    &nbsp;
                                </td>
                                <td align="left" style="height: 32px" width="30%">
                                    &nbsp;
                                </td>
                            </tr>
                           
                            <tr>
                                <td align="center" colspan="6">
                                    <asp:ImageButton ID="btUpdate" runat="server" CommandArgument='<%# Eval("brid") %>' CommandName="Update" ToolTip="Update City" ImageUrl="~/images/but_update.gif" OnClick="Button3_Click" Visible="false" />
                                    <asp:ImageButton ID="btSave" runat="server" CommandArgument='<%# Eval("brid") %>' CommandName="Save" ToolTip="Save News" ImageUrl="~/images/but_save.gif" OnClick="btSave_Click" OnClientClick="return checkallvalid()" />
                                    <asp:ImageButton ID="Button4" runat="server" CommandArgument='<%# Eval("brid") %>' CommandName="Cancel" ToolTip="Cancel News" ImageUrl="~/images/but_cancel.gif" OnClick="Button4_Click" />
                                </td>
                            </tr>
                            <tr>
                                <td style="width: 19%">
                                </td>
                                <td style="width: 1%">
                                </td>
                                <td colspan="2" style="width: 49%">
                                    &nbsp;
                                </td>
                                <td style="width: 1%">
                                </td>
                                <td style="width: 30%">
                                </td>
                            </tr>
                        </table>
                    </td>
                </tr>
                <tr>
                    <td align="center">
                        <asp:Label ID="lblsmsg" runat="server" EnableViewState="False" ForeColor="Red"></asp:Label>
                    </td>
                </tr>
                <tr>
                    <td>
                        &nbsp;
                    </td>
                </tr>
                <tr>
                    <td align="center">
                        <asp:Repeater ID="StateGrid" runat="server" OnItemCommand="StateGrid_ItemCommand">
                            <HeaderTemplate>
                                <table id="tblDataTables" cellpadding="0" cellspacing="0" class="display format" style="width: 100%;">
                                    <thead>
                                        <tr>
                                            <th align="center" style="width: 4%">
                                                #
                                            </th>
                                            <th align="left" style="padding-left: 7px; width: 19%">
                                                Store Code
                                            </th>
                                            <th align="left" style="padding-left: 7px; width: 11%">
                                                Store Name
                                            </th>
                                            <th align="right" style="padding-right: 7px; width: 14%">
                                                Store Type
                                            </th>
                                            <th align="left" style="padding-left: 7px; width: 8%">
                                                Contact Person
                                            </th>
                                            <th align="left" style="padding-left: 7px; width: 10%">
                                                TIN/GRN No.
                                            </th>
                                            <th align="left" style="padding-left: 7px; width: 10%">
                                                Address
                                            </th>
                                            <th align="right" style="padding-right: 7px; width: 10%">
                                                Mobile
                                            </th>
                                            <th align="right" style="padding-left: 0px; width: 5%">
                                                Credit Value
                                            </th>
                                            <th align="right" style="padding-left: 0px; width: 5%">
                                                Status
                                            </th>
                                            <th align="right" style="padding-left: 0px; width: 5%">
                                                Edit
                                            </th>
                                        </tr>
                                    </thead>
                            </HeaderTemplate>
                            <ItemTemplate>
                                <tr class="<%= DataUtility.RepeaterCurrentRowCssClass %> input_noborder">
                                    <td style="width: 70px;">
                                        <%# Container.ItemIndex + 1 %>
                                    </td>
                                    <td style="width: 89px; word-break: break-word;">
                                        <asp:Label ID="lblBrCode" runat="server" Text='<%# Eval("BrCode")%>'></asp:Label>
                                    </td>
                                    <td style="width: 80px; word-break: break-word;">
                                        <asp:Label ID="Lblbrname" runat="server" Text='<%# Eval("BrName")%>'></asp:Label>
                                    </td>
                                    <td style="width: 100px; word-break: break-word;">
                                        <asp:Label ID="lblFranchisee" runat="server" Text='<%# Eval("Franchisee")%>'></asp:Label>
                                    </td>
                                    <td style="width: 100px; word-break: break-word;">
                                        <asp:Label ID="Lblcntctprson" runat="server" Text='<%# Eval("contactperson")%>'></asp:Label>
                                    </td>
                                    <td style="width: 20px; word-break: break-word;">
                                        <asp:Label ID="lbltinno" runat="server" Text='<%# Eval("TIN")%>'></asp:Label>
                                    </td>
                                    <td style="width: 160px; word-break: break-word;">
                                        <asp:Label ID="Lbladdress" runat="server" Text='<%# Eval("braddress")%>'></asp:Label>
                                    </td>
                                    <td style="width: 200px; word-break: break-word;">
                                        <asp:Label ID="lblmobile" runat="server" Text='<%# Eval("mobileNo")%>'></asp:Label>
                                    </td>
                                    <td style="width: 180px; word-break: break-word;">
                                        <asp:Label ID="lblcreval" runat="server" Text='<%# Eval("Creditvalue","{0:f}")%>'></asp:Label>
                                    </td>
                                    <td style="width: 180px; word-break: break-word;">
                                        <asp:Label ID="Lblisactive" runat="server" Text='<%# Eval("bractive")%>'></asp:Label>
                                    </td>
                                    <td style="width: 40px; word-break: break-word;">
                                        <asp:ImageButton ID="Ed1" runat="server" CommandArgument='<%# Eval("brid") %>' CommandName="Edit" ImageUrl="../Images/edit_inline.gif" />
                                    </td>
                                </tr>
                            </ItemTemplate>
                            <FooterTemplate>
                                </tbody> </table>
                            </FooterTemplate>
                        </asp:Repeater>
                        <asp:GridView ID="GridView1" runat="server" Visible="false" AutoGenerateColumns="False" ForeColor="#333333" HorizontalAlign="Center" Width="100%" PagerStyle-HorizontalAlign="Center" PagerStyle-CssClass="repEven" ShowFooter="true">
                            <RowStyle CssClass="griditem" />
                            <Columns>
                                <asp:TemplateField HeaderText="S.No.">
                                    <ItemTemplate>
                                        <%# Container.DataItemIndex+1 %>
                                    </ItemTemplate>
                                </asp:TemplateField>
                                <asp:TemplateField HeaderText="Store Point Code">
                                    <ItemTemplate>
                                        <%# Eval("BrCode")%>
                                    </ItemTemplate>
                                    <ItemStyle HorizontalAlign="Center" />
                                </asp:TemplateField>
                                <asp:TemplateField HeaderText="TIN/GRN No.">
                                    <ItemTemplate>
                                        <%# Eval("TIN")%>
                                    </ItemTemplate>
                                    <ItemStyle HorizontalAlign="Center" />
                                </asp:TemplateField>
                                <asp:TemplateField HeaderText="Store Point Name">
                                    <ItemTemplate>
                                        <%# Eval("BrName")%>
                                    </ItemTemplate>
                                    <ItemStyle HorizontalAlign="Center" />
                                </asp:TemplateField>
                                <asp:TemplateField HeaderText="Contact Person">
                                    <ItemTemplate>
                                        <%# Eval("contactperson")%>
                                    </ItemTemplate>
                                    <ItemStyle HorizontalAlign="Center" />
                                </asp:TemplateField>
                                <asp:TemplateField HeaderText="Store Point Type">
                                    <ItemTemplate>
                                        <%# Eval("Franchisee")%>
                                    </ItemTemplate>
                                    <ItemStyle HorizontalAlign="Right" />
                                </asp:TemplateField>
                                <asp:TemplateField HeaderText="Address">
                                    <ItemTemplate>
                                        <%# Eval("braddress")%>
                                    </ItemTemplate>
                                    <HeaderStyle HorizontalAlign="center"></HeaderStyle>
                                    <ItemStyle HorizontalAlign="center"></ItemStyle>
                                </asp:TemplateField>
                                <asp:TemplateField HeaderText="Mobile">
                                    <ItemTemplate>
                                        <%# Eval("mobileNo")%>
                                    </ItemTemplate>
                                    <ItemStyle HorizontalAlign="Right" />
                                </asp:TemplateField>
                                <asp:TemplateField HeaderText="Fax">
                                    <ItemTemplate>
                                        <%# Eval("fax")%>
                                    </ItemTemplate>
                                    <ItemStyle HorizontalAlign="Right" />
                                </asp:TemplateField>
                                <asp:TemplateField HeaderText="Email">
                                    <ItemTemplate>
                                        <%# Eval("emailid")%>
                                    </ItemTemplate>
                                    <ItemStyle HorizontalAlign="Right" />
                                </asp:TemplateField>
                            </Columns>
                            <FooterStyle CssClass="repEven" />
                            <HeaderStyle CssClass="repHeader" Wrap="False" />
                            <RowStyle CssClass="repOdd" />
                            <AlternatingRowStyle CssClass="repEven" />
                        </asp:GridView>
                    </td>
                </tr>
                <tr>
                    <td>
                        &nbsp;
                    </td>
                </tr>
            </table>
            <%# Eval("Franchisee")%>
        </div>
    </div>
</asp:Content>
