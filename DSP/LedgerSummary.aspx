<%@ Page   Language="C#" MasterPageFile="~/DSP/FRANCHdynamic.master" AutoEventWireup="true"
    CodeFile="LedgerSummary.aspx.cs" Inherits="HO_LedgerSummary" %>

<%@ Register Assembly="AjaxControlToolkit" Namespace="AjaxControlToolkit" TagPrefix="cc1" %>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="Server">
    <script language="javascript" type="text/javascript">

        var str = window.opener.document.getElementById("printT").innerHTML;
        document.getElementById("d").innerHTML = str;
        document.getElementById("p").style.display = "none";
        if (document.getElementById("Button2") != null)
            document.getElementById("Button2").style.display = "none";
        var i = document.writeln('<center><img id="imgP" src="../../sftware/Images/print_f2.png" alt="Print" title="Print" onclick="javascript:return PriT();" /></center>');
        document.getElementById("tdButton").appendChild(i);

        function PriT() {
            document.getElementById("imgP").style.display = "none";
            window.print();
        }


    </script>
    <div class="content_pane_top">
        <div class="content_pane_top_right">
            <div class="content_pane_mid">
                <div class="content_pane_top_head">
                </div>
                <div class="content_pane_top_status">
                    Ledger Summary:
                </div>
                <div class="content_pane_top_sep">
                </div>
            </div>
        </div>
    </div>
    <div class="content_pane_cont" id="contentPane">
        <table style="width: 100%" id="TABLE2" runat="server">
            <tr>
                <td align="center" style="height: 90px; display:none;" >
                    <table width="80%" class="table_pdp" >
                        <tr>
                            <td height="30px" align="center" class="table_pdp" style="width: 15%;">
                                Filter :
                            </td>
                            <td height="30px" align="center" style="width: 33%;">
                                &nbsp;
                                <asp:DropDownList ID="ddlaccount" runat="server" Font-Size="10px" Width="160px" AutoPostBack="True"
                                    OnSelectedIndexChanged="ddlaccount_SelectedIndexChanged">
                                    <asp:ListItem>Account</asp:ListItem>
                                </asp:DropDownList>
                            </td>
                            <td height="30px" align="center" style="width: 34%;">
                                <span style="color: Red;"></span>
                                <asp:DropDownList ID="ddlaccountparty" Font-Size="10px" TabIndex="1" runat="server"
                                    Width="160px">
                                    <asp:ListItem>-- Party Name --</asp:ListItem>
                                </asp:DropDownList>
                            </td>
                            <td align="center" style="width: 33%;">
                                <asp:ImageButton ID="ImageButton1" runat="server" ImageUrl="~/images/but_submit.gif"
                                    Text="Save" OnClick="ImageButton1_Click" />&nbsp;
                                <asp:ImageButton ID="ImageButton2" runat="server" ImageUrl="~/images/but_reset.gif"
                                    OnClick="ImageButton2_Click" />
                                &nbsp;
                            </td>
                            <td>
                                &nbsp;
                            </td>
                        </tr>
                    </table>
                </td>
            </tr>
            <tr>
                <td align="center">
                    <asp:Label runat="server" ID="lblmsg" Visible="false" ForeColor="Red"></asp:Label>
                </td>
            </tr>
             <tr>
                <td align="center" style="width: 100%">
                    <asp:Label runat="server" ID="Label1" Visible="false" ForeColor="Red"></asp:Label>
                    <table id="printT" style="width: 70%; border: 1px solid black; box-shadow: inset 0px 0px 8px #90B6D8;
                        border-radius: 10px; text-align: left;" cellpadding="0" cellspacing="0">
                        <tr>
                            <td align="left" style=" font-weight: bold; padding-left: 50px; padding-top:15px;"  colspan="3">
                                <asp:Label ID="lblhead" runat="server"  ></asp:Label>
                            </td>
                        </tr>
                        <tr>
                            <td align="left" colspan="3">
                                <table id="tabdetails" runat="server"   width="100%" style="line-height:15px;">
                                    <tr>
                                        <td align="left" style="width: 100%; height: 5px; padding-left: 50px;" colspan="3">
                                            Code/Tin/GRN No. :
                                            <asp:Label ID="lblcodeTinGrn" runat="server" Text="Label"></asp:Label>
                                        </td>
                                    </tr>
                                    <tr id="Tr1" runat="server" visible="true">
                                        <td align="left" style="width: 100%; height: 5px; padding-left: 50px;" colspan="3">
                                            <asp:Label ID="lblcontactperson" runat="server"></asp:Label>
                                        </td>
                                    </tr>
                                    <tr>
                                        <td align="left" style="height: 27px; width: 40%; height: 5px; padding-left: 50px;"
                                            colspan="2">
                                            <asp:Label ID="lblpartyaddess" runat="server" Text="Label"></asp:Label>
                                        </td>
                                        <td align="left" style="width: 60%;">
                                        </td>
                                    </tr>
                                    <tr>
                                        <td align="left" style="padding-left: 50px; height: 5px;" colspan="3">
                                            <asp:Label ID="lblemail" runat="server" Text="Label"></asp:Label>
                                        </td>
                                    </tr>
                                    <tr id="trmobile" runat="server" visible="true">
                                        <td align="left" style="padding-left: 50px; height: 5px;" colspan="3">
                                            <asp:Label ID="lblmobile" runat="server" Text="Label"></asp:Label>
                                        </td>
                                    </tr>
                                </table>
                            </td>
                        </tr>
                        <%-- <tr>
                            <td align="left" colspan="4" style="font-size: 10px; width:100%;  font-weight: bold;
                                padding-left: 50px; border-top: 1px solid black; border-bottom: 1px solid black;">
                                C/F Balance:
                            </td>
                        </tr>--%>
                        <tr style="height: 25px;">
                            <td align="center" style="font-weight: bold; padding-left: 100px; border-right: 1px solid black;
                                border-bottom: 1px solid black; border-top: 1px solid black;" colspan="2">
                                Credit
                            </td>
                            <td align="center" style="border-top: 1px solid black; font-weight: bold; border-bottom: 1px solid black;">
                                Debit
                            </td>
                        </tr>
                        <tr>
                            <td align="left" style="width: 50%; line-height: 20px;" colspan="2">
                                <table width="100%" style="border-right: 1px solid black;" cellpadding="0" cellspacing="0">
                                    <tr>
                                        <td align="center" style="font-weight: bold; width: 80%;">
                                            Account
                                        </td>
                                        <td align="center" style="font-weight: bold; width: 20%;">
                                            Amount
                                        </td>
                                    </tr>
                                    <tr>
                                        <td align="right" style="height: 27px; width: 80%;">
                                            Security Deposit :
                                        </td>
                                        <td align="right" style="padding-right: 10px;">
                                            <asp:LinkButton runat="server" ID="lnkbtnsecDeposit" OnClick="lnkbtnsecDeposit_Click">0.00</asp:LinkButton>
                                        </td>
                                    </tr>
                                    <tr>
                                        <td align="right" style="height: 27px; width: 80%;">
                                            PI-Payment :
                                        </td>
                                        <td align="right" style="padding-right: 10px;">
                                            <asp:LinkButton runat="server" ID="lnkbtPtoMFA" OnClick="lnkbtPtoMFA_Click">0.00</asp:LinkButton>
                                        </td>
                                    </tr>                                   
                                    <tr>
                                        <td align="right" style="height: 27px; width: 80%;">
                                            Total :
                                        </td>
                                        <td align="right" style="padding-right: 10px;">
                                            <asp:LinkButton runat="server" ID="Linktotalcredit">0.00</asp:LinkButton>
                                        </td>
                                    </tr>
                                </table>
                            </td>
                            <td align="left" style="width: 50%; line-height: 20px;">
                                <table width="100%" cellpadding="0" cellspacing="0">
                                    <tr>
                                        <td align="center" style="font-weight: bold; width: 80%;">
                                            Account
                                        </td>
                                        <td align="center" style="font-weight: bold; width: 20%;">
                                            Amount
                                        </td>
                                    </tr>
                                    <tr>
                                        <td align="right" style="width: 80%;">
                                            WH-Purchase Invoice :
                                        </td>
                                        <td align="right" style="padding: 10px; width: 20%;">
                                            <asp:LinkButton runat="server" ID="lnkbtnWPInvoice" OnClick="lnkbtnWPInvoice_Click">0.00</asp:LinkButton>
                                        </td>
                                    </tr>
                                    <tr>
                                        <td align="right" style="height: 27px; width: 80%;">
                                            Total :
                                        </td>
                                        <td align="right" style="padding-right: 10px;">
                                            <asp:LinkButton runat="server" ID="Linktotaldebit">0.00</asp:LinkButton>
                                        </td>
                                    </tr>
                                </table>
                            </td>
                        </tr>
                        <tr>
                            <td align="left" colspan="3" style="font-weight: bold; border-bottom: 1px solid black;">
                            </td>
                        </tr>
                        <tr style="height: 25px;">
                            <td align="right" style="width: 49%;">
                                Ledger Balance
                            </td>
                            <td align="center" width="1%">
                                :
                            </td>
                            <td align="left" style="width: 50%;">
                                <asp:LinkButton runat="server" ID="lnkledgerbal" OnClick="lnkledgerbal_Click">0.00</asp:LinkButton>
                            </td>
                        </tr>
                        <tr style="height: 25px;">
                            <td align="right" style="width: 49%;">
                                Available Balance
                            </td>
                            <td align="center" width="1%">
                                :
                            </td>
                            <td align="left" style="width: 50%;">
                                <asp:LinkButton runat="server" ID="lnkavailablebal" OnClick="lnkavailablebal_Click">0.00</asp:LinkButton>
                            </td>
                        </tr>
                          <tr style="height: 25px;">
                            <td align="right" style="width: 49%;">
                                Delivery Comm.
                            </td>
                            <td align="center" width="1%">
                                :
                            </td>
                            <td align="left" style="width: 50%;">
                                <asp:LinkButton runat="server" ID="linkdeliveryComm"  >0.00</asp:LinkButton> 
                            </td>
                        </tr>
                        <tr style="height: 25px;">
                            <td align="right" style="width: 49%;">
                                <asp:Label runat="server" Text=" My Account" Font-Bold="true" ID="lblmyacc"></asp:Label>
                                => Customer Bill
                            </td>
                            <td align="center" width="1%">
                                :
                            </td>
                            <td align="left" style="width: 50%;">
                                <asp:LinkButton runat="server" ID="lnkmybill" Enabled="false" OnClick="lnkmybill_Click">0.00</asp:LinkButton>
                            </td>
                        </tr>
                        <tr style="height: 25px;">
                            <td align="right" colspan="3">
                            </td>
                        </tr>
                    </table>
                </td>
            </tr>
            <tr>
                <td align="center">
                    <asp:HyperLink ID="pintLink" runat="server" Visible="false" ImageUrl="~/images/but_print.gif" Target="_blank"></asp:HyperLink>
                </td>
            </tr>
        </table>
    </div>
</asp:Content>
