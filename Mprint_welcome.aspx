<%@ Page Language="C#" AutoEventWireup="true" CodeFile="Mprint_welcome.aspx.cs" Inherits="Mprint_welcome" %>

<%@ Register Assembly="BarcodeWebControl" Namespace="BarcodeWebControl" TagPrefix="cc2" %>
<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title></title>
    <link href="assets/bootstrap/css/bootstrap.min.css" rel="stylesheet">
    <link href="assets/bootstrap/css/bootstrap-responsive.min.css" rel="stylesheet">
    <link href="assets/bootstrap/css/bootstrap-fileupload.css" rel="stylesheet">
    <link href="assets/font-awesome/css/font-awesome.css" rel="stylesheet">
    <link href="css/style.css" rel="stylesheet">
    <link href="css/style_responsive.css" rel="stylesheet">
  <%--  <link href="css/style_default.css" rel="stylesheet" id="style_color">--%>
</head>
<body onload="window.print();">
    <form id="form1" runat="server" style="background-color: White">
    <div class="row-fluid" style="background-color: White">
        <div class="span12">
            <div class="widget">
                <div class="widget" id="printT" style="border: 1px solid black">
                    <div class="widget-body ">
                        <div class="span11" style="margin-left: auto;">
                            <div style="width: 85%; float: left; text-align: center;">
                                <p style="padding-left: 5%;">
                                    <span id="com_name">
                                        <asp:Label ID="lblname" runat="server" Font-Bold="True" Font-Size="25px"></asp:Label>
                                    </span>
                                    <br />
                                    <br />
                                    <asp:Label ID="Label1" runat="server" Font-Bold="True" Font-Size="20px">"Welcome Letter"</asp:Label>
                                </p>
                            </div>
                            <div class="profile-pic text-right" style="float: right; width: 10%;">
                                <asp:Image ID="profile_long_Image" AlternateText="No Image Found" Width="180px" runat="server" />
                            </div>
                        </div>
                        <br clear="all" />
                        <h5>
                            <asp:Label ID="lbl_headername" runat="server">
                                        Congratulations on becoming Idea Reward Card customer. We look forward to a long and successful association.</asp:Label>
                        </h5>
                        <h3>
                            <small>Personal Details</small>
                        </h3>
                        <table class="table table-borderless" style="width: 100%; font-size: 14px;">
                            <tbody>
                                <tr>
                                    <td class="span3">
                                        Name :
                                    </td>
                                    <td class="span4">
                                        <asp:Label ID="lbl_fullname" runat="server"></asp:Label>
                                    </td>
                                    <td>
                                    </td>
                                    <td>
                                    </td>
                                </tr>
                              
                                <tr>
                                    <td class="span3">
                                        Registration&nbsp; :
                                    </td>
                                    <td>
                                        <asp:Label ID="lbl_regname" runat="server"></asp:Label>
                                    </td>
                                    <td rowspan="7" class="span4">
                                        <style>
                                            .my_card
                                            {
                                                text-align: center;
                                                width: 440px;
                                                height: 280px;
                                                background: url(BOM/img/idea-card.png);
                                                background-size: contain;
                                            }
                                            .card-image
                                            {
                                                float: right;
                                                margin-right: 20px;
                                                margin-top: 10px;
                                                border: 1px solid #000;
                                                border-radius: 50px;
                                                padding: 2px;
                                            }
                                            .card-image img
                                            {
                                                border-radius: 50px;
                                                width: 80px;
                                                height: 80px;
                                                border: 1px solid #000;
                                            }
                                            .card-name
                                            {
                                                margin-left: 15px;
                                                padding-top: 40px;
                                                float: left;
                                                font-weight: bolder;
                                                font-family: inherit;
                                            }
                                            .card-number
                                            {
                                                margin-left: 15px;
                                                padding-top: 3px;
                                                float: left;
                                                font-weight: bolder;
                                                font-family: inherit;
                                            }
                                            .card-bar-code
                                            {
                                                float: right;
                                                padding: 1px;
                                               
                                               
                                                margin-top: 60px;
                                                margin-right: 20px;
                                                width:170px;
                                                height:20px;
                                            }
                                            .card-bar-code img
                                            {
                                                width: 100px;
                                            }
                                        </style>
                                    </td>
                                    <td>
                                    </td>
                                </tr>
                                <tr>
                                    <td class="span3">
                                        Email :
                                    </td>
                                    <td>
                                        <asp:Label ID="lbl_email" runat="server"></asp:Label>
                                    </td>
                                    <td>
                                    </td>
                                </tr>
                                <tr>
                                    <td class="span3">
                                        Mobile :
                                    </td>
                                    <td>
                                        +91
                                        <asp:Label ID="lbl_mobile" runat="server"></asp:Label>
                                    </td>
                                    <td>
                                    </td>
                                </tr>
                                <tr>
                                    <td class="span3">
                                        Username :
                                    </td>
                                    <td>
                                        <asp:Label ID="lbl_username" runat="server"></asp:Label>
                                    </td>
                                    <td>
                                    </td>
                                </tr>
                                <tr style="display: none;">
                                    <td class="span3">
                                        Nominee Name :
                                    </td>
                                    <td>
                                        <asp:Label ID="lbl_nominne" runat="server"></asp:Label>
                                    </td>
                                    <td>
                                    </td>
                                </tr>
                                <tr style="display: none;">
                                    <td class="span3">
                                        Nominee Relation :
                                    </td>
                                    <td>
                                        <asp:Label ID="lbl_nomRelation" runat="server"></asp:Label>
                                        <asp:HiddenField ID="HF" Value="0" runat="server" />
                                    </td>
                                    <td>
                                    </td>
                                </tr>
                                <tr>
                                    <td class="span3">
                                        Address :
                                    </td>
                                    <td>
                                        <asp:Label ID="lbl_address" runat="server"></asp:Label>
                                    </td>
                                    <td>
                                    </td>
                                </tr>
                                <tr style="display: none;">
                                    <td class="span3">
                                        Landmark :
                                    </td>
                                    <td>
                                        <asp:Label ID="landmark" runat="server"></asp:Label>
                                    </td>
                                    <td>
                                    </td>
                                </tr>
                                <tr>
                                    <td class="span3">
                                        Country :
                                    </td>
                                    <td>
                                        <asp:Label ID="lbl_country" runat="server"></asp:Label>
                                    </td>
                                    <td>
                                    </td>
                                </tr>
                                <tr>
                                    <td class="span3">
                                        Town :
                                    </td>
                                    <td>
                                        <asp:Label ID="lbl_city" runat="server"></asp:Label>
                                    </td>
                                    <td>
                                    </td>
                                </tr>
                                <tr style="display: none;">
                                    <td class="span3">
                                        District :
                                    </td>
                                    <td>
                                        <asp:Label ID="lbl_Dist" runat="server"></asp:Label>
                                    </td>
                                    <td>
                                    </td>
                                </tr>
                                <tr style="display: none">
                                    <td class="span3">
                                        State/Province :
                                    </td>
                                    <td>
                                        <asp:Label ID="lbl_state" runat="server"></asp:Label>
                                    </td>
                                    <td>
                                    </td>
                                    <td>
                                    </td>
                                </tr>
                                <tr>
                                    <td class="span3">
                                        Post Code :
                                    </td>
                                    <td>
                                        <asp:Label ID="lbl_pincode" runat="server"></asp:Label>
                                    </td>
                                    <td>
                                    </td>
                                    <td>
                                    </td>
                                </tr>
                            </tbody>
                        </table>
                        <hr />
                        <br />
                        <table class="table table-borderless" style="width: 100%">
                            <tbody>
                                <%-- <tr>
                                        <td colspan="2" style="text-align: center">
                                            <strong>Corporate Office :</strong>
                                        </td>
                                    </tr>--%>
                                <tr>
                                    <td colspan="2" style="text-align: center">
                                        <%--      <asp:Label Visible="false" ID="lbladdress" runat="server"></asp:Label>,
                                            <asp:Label Visible="false" ID="lblstate" runat="server"></asp:Label>, Pin-
                                            <asp:Label Visible="false" ID="lblpincode" runat="server"></asp:Label>
                                            <br />
                                            Tel:
                                            <asp:Label Visible="false" ID="com_phone" runat="server" Text="Label"></asp:Label>,--%>
                                        Email:
                                        <asp:Label ID="lblEmail" runat="server" Text="Label"></asp:Label>
                                    </td>
                                </tr>
                            </tbody>
                        </table>
                    </div>
                </div>
            </div>
        </div>
    </div>
    </form>
</body>
</html>
