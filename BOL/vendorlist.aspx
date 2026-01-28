<%@ Page Title="" Language="C#" MasterPageFile="~/BOL/Locmaster.master" AutoEventWireup="true"
    CodeFile="vendorlist.aspx.cs" EnableEventValidation="false" Inherits="HO_vendorlist" %>

<asp:Content ID="Content1" ContentPlaceHolderID="ContentPlaceHolder1" runat="Server">
    <script language="javascript" type="text/jscript">

        function validate() {


            if (document.getElementById("ctl00_ContentPlaceHolder1_txtvendorcode").value == "") {

                alert("Enter the Vendor Code");
                return false;

            }

            if (document.getElementById("ctl00_ContentPlaceHolder1_txtvendorname").value == "") {

                alert("Enter the Vendor Name");
                return false;

            }

            if (document.getElementById("ctl00_ContentPlaceHolder1_ddlstate").selectedIndex == 0) {

                alert("Select the State");
                return false;

            }

            if (document.getElementById("ctl00_ContentPlaceHolder1_ddlcity").selectedIndex == 0) {

                alert("Select the City");
                return false;

            }

            if (document.getElementById("ctl00_ContentPlaceHolder1_txtaddress").value == "") {

                alert("Enter the Address");
                return false;

            }


            if (document.getElementById("ctl00_ContentPlaceHolder1_txtpincode").value == "") {

                alert("Enter the Pincode");
                return false;

            }

            if (document.getElementById("ctl00_ContentPlaceHolder1_txtmobile").value == "") {

                alert("Enter the Mobile");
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
                    Vendor List
                </div>
                <div class="content_pane_top_sep">
                </div>
            </div>
        </div>
    </div>
    <div class="content_pane_cont" id="contentPane" align="center">
        <asp:UpdatePanel ID="up1" runat="server">
            <ContentTemplate>
                <div style="width: 100%; padding-left: 10px; padding-top: 5px;" align="left">
                    <asp:Button ID="btCreate" runat="server" CssClass="button" OnClick="Button1_Click"
                        Text="Create" />
                </div>
                <div id="div1" runat="server" style="width: 70%; font-family: Verdana; font-size: 1.9 em;
                    margin-top: 20px; border: 1px solid #0099CC; box-shadow: inset 0px 0px 8px #90B6D8;
                    border-radius: 10px;" align="center">
                    <table style="width: 100%;">
                        <tr class="mclass">
                            <td colspan="7" align="left" style="height: 30px; padding-left: 5px; padding-bottom: 0px;
                                border-bottom: 1px solid #0099CC;">
                               <b> New Vendor</b>
                            </td>
                        </tr>
                        <tr>
                            <td style="width: 22%; height: 30px;" align="right">
                                Vendor Code <span style="color: Red">*</span>
                            </td>
                            <td style="width: 2%;" align="center">
                                :
                            </td>
                            <td style="width: 22%;" align="left">
                                <asp:TextBox ID="txtvendorcode" runat="server"></asp:TextBox>
                            </td>
                            <td style="width: 4%;">
                                <asp:UpdateProgress ID="UpdateProgress1" DisplayAfter="1" AssociatedUpdatePanelID="up1"
                                    runat="server">
                                    <ProgressTemplate>
                                        <asp:Image ID="img1" runat="server" ImageUrl="~/image/progress new.gif" />
                                    </ProgressTemplate>
                                </asp:UpdateProgress>
                            </td>
                            <td style="width: 22%;" align="right">
                                Vendor Name <span style="color: Red">*</span>
                            </td>
                            <td style="width: 2%;" align="center">
                                :
                            </td>
                            <td style="width: 22%;" align="left">
                                <asp:TextBox ID="txtvendorname" runat="server"></asp:TextBox>
                            </td>
                        </tr>
                        <tr>
                            <td style="height: 30px;" align="right">
                                State <span style="color: Red">*</span>
                            </td>
                            <td align="center">
                                :
                            </td>
                            <td align="left">
                                <asp:DropDownList ID="ddlstate" runat="server" AutoPostBack="true" Width="155px"
                                    OnSelectedIndexChanged="ddlstate_SelectedIndexChanged">
                                </asp:DropDownList>
                            </td>
                            <td>
                            </td>
                            <td align="right">
                                City <span style="color: Red">*</span>
                            </td>
                            <td align="center">
                                :
                            </td>
                            <td align="left">
                                <asp:DropDownList ID="ddlcity" runat="server" Width="155px">
                                    <asp:ListItem Text="--Select City--"></asp:ListItem>
                                </asp:DropDownList>
                            </td>
                        </tr>
                        <tr>
                            <td style="height: 30px;" align="right">
                                Address <span style="color: Red">*</span>
                            </td>
                            <td align="center">
                                :
                            </td>
                            <td align="left">
                                <asp:TextBox ID="txtaddress" runat="server" TextMode="MultiLine" Width="148px"></asp:TextBox>
                            </td>
                            <td>
                            </td>
                            <td align="right">
                                Pincode <span style="color: Red">*</span>
                            </td>
                            <td align="center">
                                :
                            </td>
                            <td align="left">
                                <asp:TextBox ID="txtpincode" MaxLength="6" runat="server"></asp:TextBox>
                            </td>
                        </tr>
                        <tr>
                            <td style="height: 30px;" align="right">
                                Mobile <span style="color: Red">*</span>
                            </td>
                            <td align="center">
                                :
                            </td>
                            <td align="left">
                                <asp:TextBox ID="txtmobile" runat="server" MaxLength="10"></asp:TextBox>
                            </td>
                            <td>
                            </td>
                            <td align="right">
                                Land Line Number
                            </td>
                            <td align="center">
                                :
                            </td>
                            <td align="left">
                                <asp:TextBox ID="txtlandlinenumber" runat="server"></asp:TextBox>
                            </td>
                        </tr>
                        <tr>
                            <td style="height: 30px;" align="right">
                                Fax
                            </td>
                            <td align="center">
                                :
                            </td>
                            <td align="left">
                                <asp:TextBox ID="txtfax" runat="server"></asp:TextBox>
                            </td>
                            <td>
                            </td>
                            <td align="right">
                                Status
                            </td>
                            <td align="center">
                                :
                            </td>
                            <td align="left">
                                <asp:RadioButtonList ID="rbstatuslist" runat="server" RepeatDirection="Horizontal">
                                    <asp:ListItem Text="Acitve" Selected="True" Value="1"></asp:ListItem>
                                    <asp:ListItem Text="DeActive" Value="0"></asp:ListItem>
                                </asp:RadioButtonList>
                            </td>
                        </tr>
                        <tr>
                            <td style="height: 30px" colspan="7" align="center">
                                <asp:Button ID="btnsubmit" CssClass="button" OnClientClick="return validate();" Text="Submit"
                                    runat="server" OnClick="btnsubmit_Click" />
                                &nbsp;
                                <asp:Button ID="btncancel" CssClass="button" Text="Cancel" runat="server" OnClick="btncancel_Click" />
                            </td>
                        </tr>
                        <tr>
                            <td style="height: 20px" colspan="7" align="center">
                                <asp:Label ID="lblmsg" ForeColor="Red" runat="server" EnableViewState="false"></asp:Label>
                            </td>
                        </tr>
                    </table>
                </div>
                <div id="div2" runat="server" style="width: 100%; padding-top: 11px;">
                    <asp:Repeater ID="repvendor" runat="server" OnItemCommand="repvendor_ItemCommand">
                        <HeaderTemplate>
                            <table style="width: 100%" cellpadding="0" cellspacing="0">
                                <tr class="header">
                                    <td style="width: 3%;" align="center">
                                        #
                                    </td>
                                    <td style="width: 10%" align="center">
                                        Vendor Code
                                    </td>
                                    <td style="width: 10%; padding-left: 5px;" align="left">
                                        Name
                                    </td>
                                    <td style="width: 10%; padding-left: 5px;" align="left">
                                        Address
                                    </td>
                                    <td style="width: 7%; padding-left: 5px;" align="left">
                                        City
                                    </td>
                                    <td style="width: 8%; padding-left: 5px;" align="left">
                                        State
                                    </td>
                                    <td style="width: 7%; padding-right: 5px;" align="right">
                                        Pincode
                                    </td>
                                    <td style="width: 8%; padding-right: 5px;" align="right">
                                        Mobile
                                    </td>
                                    <td style="width: 7%;" align="center">
                                        Password
                                    </td>
                                    <td style="width: 5%;" align="center">
                                        Status
                                    </td>
                                    <td style="width: 15%;" align="center">
                                        Option
                                    </td>
                                </tr>
                        </HeaderTemplate>
                        <ItemTemplate>
                            <tr class="odd">
                                <td style="width: 3%;" align="center">
                                    <%#Container.ItemIndex + 1 %>
                                </td>
                                <td style="width: 10%" align="center">
                                    <%#Eval("vcode") %>
                                </td>
                                <td style="width: 10%; padding-left: 5px;" align="left">
                                    <%#Eval("vname") %>
                                </td>
                                <td style="width: 10%; padding-left: 5px;" align="left">
                                    <%#Eval("vaddress") %>
                                </td>
                                <td style="width: 7%; padding-left: 5px;" align="left">
                                    <%#Eval("city") %>
                                </td>
                                <td style="width: 8%; padding-left: 5px;" align="left">
                                    <%#Eval("statename") %>
                                </td>
                                <td style="width: 7%; padding-right: 5px;" align="right">
                                    <%#Eval("vpincode") %>
                                </td>
                                <td style="width: 8%; padding-right: 5px;" align="right">
                                    <%#Eval("vmobile") %>
                                </td>
                                <td style="width: 7%;" align="center">
                                    <asp:Label ID="lblpassword" runat="server" Text="***" ToolTip='<%#Eval("vpassword") %>'></asp:Label>
                                </td>
                                <td style="width: 5%;" align="center">
                                    <%#Eval("status") %>
                                </td>
                                <td style="width: 15%;" align="center">
                                    <asp:LinkButton ID="lbedit" ForeColor="Blue" runat="server" CommandArgument='<%#Eval("vid") %>'
                                        CommandName="edit" Text="Edit"></asp:LinkButton>
                                    <asp:LinkButton ID="lbdelete" ForeColor="Blue" runat="server" CommandArgument='<%#Eval("vid") %>'
                                        CommandName="del" Text="Delete"></asp:LinkButton>
                                </td>
                            </tr>
                        </ItemTemplate>
                        <AlternatingItemTemplate>
                            <tr class="even">
                                <td style="width: 3%;" align="center">
                                    <%#Container.ItemIndex + 1 %>
                                </td>
                                <td style="width: 10%" align="center">
                                    <%#Eval("vcode") %>
                                </td>
                                <td style="width: 10%; padding-left: 5px;" align="left">
                                    <%#Eval("vname") %>
                                </td>
                                <td style="width: 10%; padding-left: 5px;" align="left">
                                    <%#Eval("vaddress") %>
                                </td>
                                <td style="width: 7%; padding-left: 5px;" align="left">
                                    <%#Eval("city") %>
                                </td>
                                <td style="width: 8%; padding-left: 5px;" align="left">
                                    <%#Eval("statename") %>
                                </td>
                                <td style="width: 7%; padding-right: 5px;" align="right">
                                    <%#Eval("vpincode") %>
                                </td>
                                <td style="width: 8%; padding-right: 5px;" align="right">
                                    <%#Eval("vmobile") %>
                                </td>
                                <td style="width: 7%;" align="center">
                                    <asp:Label ID="lblpassword" runat="server" Text="***" ToolTip='<%#Eval("vpassword") %>'></asp:Label>
                                </td>
                                <td style="width: 5%;" align="center">
                                    <%#Eval("status") %>
                                </td>
                                <td style="width: 15%;" align="center">
                                    <asp:LinkButton ID="lbedit" ForeColor="Blue" runat="server" CommandArgument='<%#Eval("vid") %>'
                                        CommandName="edit" Text="Edit"></asp:LinkButton>
                                    <asp:LinkButton ID="lbdelete" ForeColor="Blue" runat="server" CommandArgument='<%#Eval("vid") %>'
                                        CommandName="del" Text="Delete"></asp:LinkButton>
                                </td>
                            </tr>
                        </AlternatingItemTemplate>
                        <FooterTemplate>
                            </table>
                        </FooterTemplate>
                    </asp:Repeater>
                    <table align="center" id="tbl1" runat="server" cellpadding="0" cellspacing="0" border="0"
                        class="mainTable" width="100%">
                        <tr class="footer">
                            <td align="left">
                                Records Per Page:<asp:DropDownList ID="dropPage" runat="server" AutoPostBack="True"
                                    Font-Names="Times New Roman" Font-Size="X-Small" OnSelectedIndexChanged="dropPage_SelectedIndexChanged">
                                    <asp:ListItem Value="20">20</asp:ListItem>
                                    <asp:ListItem Selected="True" Value="50">50</asp:ListItem>
                                    <asp:ListItem Value="100">100</asp:ListItem>
                                </asp:DropDownList>
                            </td>
                            <td align="center">
                                <asp:ImageButton ID="imgFirst" runat="server" ImageUrl="../images/first.gif" OnClick="imgFirst_Click" />
                                <asp:ImageButton ID="imgPre" runat="server" ImageUrl="../images/previous.gif" OnClick="imgPre_Click"
                                    Style="height: 15px" />
                                <asp:Label ID="lblCount" runat="server"></asp:Label>
                                <asp:ImageButton ID="imgNext" runat="server" ImageUrl="../images/next.gif" OnClick="imgNext_Click" />
                                <asp:ImageButton ID="imgLast" runat="server" ImageUrl="../images/last.gif" OnClick="imgLast_Click"
                                    Style="height: 15px" />
                            </td>
                            <td>
                                <td align="right">
                                    Go To Page:<asp:DropDownList ID="dropPcount" runat="server" AutoPostBack="True" Font-Names="Times New Roman"
                                        Font-Size="X-Small" OnSelectedIndexChanged="dropPcount_SelectedIndexChanged">
                                        <asp:ListItem>1</asp:ListItem>
                                    </asp:DropDownList>
                                </td>
                            </td>
                        </tr>
                    </table>
                </div>
            </ContentTemplate>
        </asp:UpdatePanel>
    </div>
</asp:Content>
