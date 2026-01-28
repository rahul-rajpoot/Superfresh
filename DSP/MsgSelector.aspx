<%@ Page Language="C#" MasterPageFile="~/DSP/FRANCHdynamic.master" AutoEventWireup="true" CodeFile="MsgSelector.aspx.cs" Inherits="TLC_Admin_MsgSelector" Title="Untitled Page" %>

<asp:Content ID="Content1" ContentPlaceHolderID="ContentPlaceHolder1" runat="Server">
    <div class="content_pane_top">
        <div class="content_pane_top_right">
            <div class="content_pane_mid">
                <div class="content_pane_top_head">
                </div>
                <div class="content_pane_top_status">
                    Compose New Message:
                </div>
                <div class="content_pane_top_sep">
                </div>
            </div>
        </div>
    </div>
    <script language="javascript" type="text/javascript">


        function checkwing() {
            if (document.getElementById("txtUserName").value == "") {
                alert("Enter Advisor's ID or User Name");
                document.getElementById("RadioButton3").checked = false;
                return false;
            }
            else {
                // var theForm = document.forms['form1'];
                document.forms['form1'].submit();
            }
        }

        function Toadmin() {
            if (user == "2") {
                document.forms['form1'].submit();
            }

        }
        function validatde() {

            if (document / getElementById("RadioButton2").checked) {
                document.forms['form1'].submit();
                return true;
            }

            if (document.getElementById("txtUserName").value == "") {
                alert("Enter Advisor's ID or User Name");
                return false;
            }
            if (document.getElementById("RadioButton3").checked) {
                if (document.getElementById("DropDownList1").selectedIndex == 0) {
                    alert("Select Wing");
                    return false;
                }
            }
            //***********
            if (user == "2") {
                if ((document.getElementById("RadioButton1").checked == false) && (document.getElementById("RadioButton2").checked == false) && (document.getElementById("RadioButton3").checked == false)) {

                    alert("Select Message Type");
                    return false;

                }
            }
            else {
                if ((document.getElementById("RadioButton1").checked == false) && (document.getElementById("RadioButton3").checked == false)) {

                    alert("Select Message Type");
                    return false;

                }
            }
        }
    </script>



    <script language="javascript" type="text/javascript">


        function validatee() {



            var ms = (document.getElementById("ctl00_ContentPlaceHolder1_RadioButton1"))

            var mm = (document.getElementById("ctl00_ContentPlaceHolder1_RadioButton4"))
            var mm1 = (document.getElementById("ctl00_ContentPlaceHolder1_RadioButton2"))


            if ((!ms.checked) && (!mm.checked) && (!mm1.checked))  {

                alert("Select One Option")
                ms.focus();

                return false;







            }
        }

     </script>
       

   












    <div class="content_pane_cont" id="contentPane">
        <table id="TABLE1" align="center" class="" style="width: 95%">
           
            <tr>
                <td align="center" style="padding-left: 230px; text-align: center; height: 8px;">
                    <br />
                    <table id="Table2"   class="table"
                        style="width: 90%; ">  
                        <tr>
                                <td align="left" colspan="8" style="height: 25%; padding-top: 10px;" >
                                &nbsp;<span style="font-size: 9pt; color: Black; height: 25px; font-family: Verdana"><strong></strong></span>
                            </td>
                            
                        </tr>
                        <tr>
                            <td colspan="4" style="height: 25px; text-align: left">
                                &nbsp;<asp:ImageButton ID="Button2" runat="server" CausesValidation="False" ImageUrl="~/images/but_inbox.gif"
                                    OnClick="Button2_Click1" Text="Inbox" Visible="False" />&nbsp;<asp:ImageButton ID="Button3"
                                        runat="server" CausesValidation="False" CssClass="button" OnClick="Button3_Click1" ImageUrl="~/images/but_sent.png"
                                        Text="Sent Mail" Visible="False" />
                            </td>
                            <td style="width: 102px; height: 25px">
                            </td>
                            <td style="width: 9px; height: 25px">
                            </td>
                            <td style="width: 9px; height: 25px">
                            </td>
                        </tr>
                        <tr>
                            <td colspan="4">
                                &nbsp;
                            </td>
                            <td style="width: 102px">
                            </td>
                            <td style="width: 9px">
                            </td>
                            <td style="width: 9px">
                            </td>
                        </tr>
                        <tr>
                            <td colspan="4" style="width: 191px; color: Black">
                                <asp:RadioButton ID="RadioButton1" runat="server" GroupName="g1" Text="To Individual"
                                    AutoPostBack="True" OnCheckedChanged="RadioButton1_CheckedChanged" />

                                   &nbsp;&nbsp; <asp:RadioButton ID="RadioButton2" runat="server" GroupName="g1" Text="Seller"
                                    AutoPostBack="True" oncheckedchanged="RadioButton2_CheckedChanged1" />
                            </td>
                            
                          
                            <td colspan = "4" style="padding-right: 100px; width: 192px; color: Black">
                                <asp:RadioButton ID="RadioButton4" runat="server" Width = "120px" GroupName="g1" Text="To All" AutoPostBack="True"
                                    OnCheckedChanged="RadioButton4_CheckedChanged1" />
                            </td>
                        </tr>
                        <tr>
                            <td style="width: 3%">
                                <br />
                            </td>
                            <td colspan="2" style="width: 20%">
                            </td>
                            <td style="width: 191px">
                            </td>
                            <td colspan="3">
                            </td>
                        </tr>
                        <tr>
                            <td style="width: 3%">
                            </td>
                            <td colspan="2" style="width: 20%">
                            </td>
                            <td style="width: 191px">
                            </td>
                            <td colspan="3">
                            </td>
                        </tr>
                        <br />
                        <tr id="tr1" runat="server">
                            <td style="width: 3%">
                            </td>
                            <td align="right" style="width: 29%">
                                <span style="font-size: small; font-family: Verdana; color: Black">User Name</span>
                            </td>
                            <td style="width: 1%; color: Black">
                                :
                            </td>
                            <td style="width: 191px; color: Black">
                                <asp:TextBox ID="txtUserName" runat="server"></asp:TextBox>
                                <asp:RequiredFieldValidator ID="RequiredFieldValidator1" runat="server" ControlToValidate="txtUserName"
                                    ErrorMessage="Enter User Name" SetFocusOnError="True">*</asp:RequiredFieldValidator>
                            </td>
                            <td style="width: 102px">
                            </td>
                            <td style="width: 9px">
                            </td>
                            <td style="width: 9px">
                            </td>
                        </tr>
                        <tr>
                            <td style="width: 3%">
                            </td>
                            <td colspan="2" style="width: 20%">
                            </td>
                            <td style="width: 191px">
                            </td>
                            <td colspan="3">
                            </td>
                        </tr>
                        <tr>
                            <td style="width: 3%; height: 27px">
                            </td>
                            <td colspan="2" style="width: 20%; height: 27px">
                            </td>
                            <td style="width: 191px; height: 27px; color: Black">
                                <asp:RadioButton ID="RadioButton3" runat="server" AutoPostBack="True" GroupName="g1"
                                    OnCheckedChanged="RadioButton3_CheckedChanged" onclick="javascript: return checkwing();"
                                    Text="To Side" Visible="False" />
                            </td>
                            <td style="width: 102px; height: 27px">
                                <asp:Label ID="Label1" runat="server" Font-Bold="True" ForeColor="Red" Text="Select Side"
                                    Visible="False"></asp:Label>
                            </td>
                            <td style="width: 9px; height: 27px; color: Black">
                                <asp:Label ID="Label2" runat="server" Text=":" Visible="False"></asp:Label>
                            </td>
                            <td style="height: 27px">
                                <asp:DropDownList ID="DropDownList1" runat="server" AppendDataBoundItems="True" Visible="False">
                                    <asp:ListItem Selected="True">--Select--</asp:ListItem>
                                    <asp:ListItem Value="L">Left</asp:ListItem>
                                    <asp:ListItem Value="R">Right</asp:ListItem>
                                </asp:DropDownList>
                            </td>
                        </tr>
                        <tr>
                            <td style="width: 3%; height: 23px">
                            </td>
                            <td style="width: 29%; height: 23px">
                            </td>
                            <td style="width: 1%; height: 23px">
                            </td>
                            <td style="width: 191px; height: 23px">
                                <asp:ImageButton ID="Button4" runat="server" ImageUrl="~/images/but_sent.png"
                                   OnClick="Button4_Click"
                                    OnClientClick="return validatee()"  Text="Sent"  />&nbsp;
                            </td>
                            <td style="width: 102px; height: 23px">
                            </td>
                            <td style="width: 9px; height: 23px">
                            </td>
                            <td style="width: 9px; height: 23px">
                            </td>
                        </tr>
                        <tr>
                            <td colspan="7" style="background-image: url(images/listViewBg2.gif)">
                                &nbsp;
                            </td>
                        </tr>
                        <tr>
                            <td colspan="7" style="background-image: url(images/listViewBg2.gif); text-align: center">
                                &nbsp;<asp:Label ID="lblMsg" EnableViewState="false" runat="server" ForeColor="Red"></asp:Label>
                            </td>
                        </tr>
                    </table>
                </td>
            </tr>
           
        </table>
    </div>
</asp:Content>
