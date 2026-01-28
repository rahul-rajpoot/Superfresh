<%@ Page Title="" Language="C#" MasterPageFile="~/BOA/AdminMaster.master" AutoEventWireup="true" CodeFile="welcome.aspx.cs" Inherits="BOA_welcome" %>
<%@ Register Assembly="AjaxControlToolkit" Namespace="AjaxControlToolkit" TagPrefix="ajax" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="Server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="Server">
    <div class="main-content">
        <div class="breadcrumbs">
            <ul>
                <li><a href="Default.aspx" title="">Home</a></li>
                <li><a href="#" title="">Profile Manager</a></li>
                <li><a href="#" title="">Welcome Letter</a></li>
            </ul>
        </div>
        <div class="heading-sec">
            <div class="row">
                <div class="col-md-4 column">
                    <div class="heading-profile">
                        <h2>Manage Brand</h2>
                        <span>Manage your Brand</span>
                    </div>
                </div>
                <div class="col-md-8 column hidden">
                    <div class="top-bar-chart">
                        <div class="quick-report">
                            <div class="quick-report-infos">
                                <p>Total Business</p>
                                <h3>$21,561.21</h3>
                            </div>
                            <span class="bar2">5,7,4,6,9,10,13,6,5,4,7,6,5,3</span>
                        </div>
                        <div class="quick-report">
                            <div class="quick-report-infos">
                                <p>Amount Distributed</p>
                                <h3>17,561</h3>
                            </div>
                            <span class="bar">2,3,7,4,6,9,5,4,3,4,6,4,2</span>
                        </div>
                    </div>
                    <!-- Top Bar Chart -->
                </div>
            </div>
        </div>
        <!-- Top Bar Chart -->


        <!-- Panel Content -->

        <div class="panel-content ng-scope">
            <div id="main-content">
                <!-- BEGIN PAGE CONTAINER-->
                <div class="container-fluid">
                    <!-- BEGIN PAGE HEADER-->
                    <div class="row-fluid">
                        <div class="span12">
                            <!-- BEGIN THEME CUSTOMIZER
                 -->
                            <!-- END THEME CUSTOMIZER-->
                            <!-- BEGIN PAGE TITLE & BREADCRUMB-->
                            <h3 class="page-title">Welcome Leter <small>Registration details</small>
                            </h3>
                            <ul class="breadcrumb">
                                <li><a href="#"><i class="icon-home"></i></a><span class="divider">&nbsp;</span>
                                </li>
                                <li><a href="#">Welcome Leter</a><span class="divider-last">&nbsp;</span></li>
                            </ul>
                            <!-- END PAGE TITLE & BREADCRUMB-->
                        </div>
                    </div>
                    <!-- END PAGE HEADER-->
                    <!-- BEGIN PAGE CONTENT-->
                    <div class="row-fluid">
                        <div class="span12">
                            <div class="widget">
                                <div class="widget-title">
                                    <h4>
                                        <i class="icon-book"></i>Welcome Letter</h4>
                                    <span class="tools"><a href="javascript:;" class="icon-chevron-down"></a>
                                        <asp:HyperLink ID="hpPrint" runat="server" Text="Print" ImageUrl="~/images/print.png"
                                            Width="25px" Target="_blank"></asp:HyperLink>
                                    </span>
                                </div>
                                <div class="widget" id="printT">
                                    <div class="widget-body ">
                                        <div class="span11" style="margin-left: auto;">
                                            <div class="profile-pic text-left" style="float: left; width: 15%;">
                                                <%--<img src="images/logo.png"  width="400"  alt="logo" class="left" />--%>
                                            </div>
                                            <div style="width: 75%; float: left; text-align: center;">
                                                <p style="padding-left: 5%;">
                                                    <asp:Label ID="Label1" runat="server" Font-Bold="True" Style="font-weight: bold; background-color: #CE1432!important; color: #fff; padding: 2px 6px; font-size: 20px;">"Welcome Letter"</asp:Label>
                                                    <br />
                                                    <br />
                                                    <span id="com_name">
                                                        <asp:Label ID="lblname" runat="server" Font-Bold="True" Font-Size="25px"></asp:Label>
                                                    </span>


                                                </p>
                                            </div>
                                            <div class="profile-pic text-right" style="float: right; width: 10%;">
                                                <asp:Image ID="profile_long_Image" AlternateText="No Image Found" Width="180px" runat="server" />
                                            </div>
                                        </div>
                                        <br clear="all" />
                                        <h5>
                                            <asp:Label ID="lbl_headername" runat="server">
                                        Congratulations on becoming KJLife member. We look forward to a long and successful association.</asp:Label>
                                        </h5>
                                        <br>
                                        <h3>
                                            <small>Personal Details</small>
                                        </h3>
                                        <table class="table table-borderless" style="width: 100%; font-size: 14px;">
                                            <tbody>
                                                <tr>
                                                    <td class="span4">Name :
                                                    </td>
                                                    <td>
                                                        <asp:Label ID="lbl_fullname" runat="server"></asp:Label>
                                                    </td>
                                                </tr>
                                                <tr>
                                                    <td class="span4">Birthday :
                                                    </td>
                                                    <td>
                                                        <asp:Label ID="lbl_birthday" runat="server"></asp:Label>
                                                    </td>
                                                </tr>
                                                <tr>
                                                    <td class="span4">Gender :
                                                    </td>
                                                    <td>
                                                        <asp:Label ID="lbl_gender" runat="server"></asp:Label>
                                                    </td>
                                                </tr>
                                                <tr>
                                                    <td class="span4">Registration&nbsp; :
                                                    </td>
                                                    <td>
                                                        <asp:Label ID="lbl_regname" runat="server"></asp:Label>
                                                    </td>
                                                </tr>
                                                <tr>
                                                    <td class="span4">Email :
                                                    </td>
                                                    <td>
                                                        <asp:Label ID="lbl_email" runat="server"></asp:Label>
                                                    </td>
                                                </tr>
                                                <tr>
                                                    <td class="span4">Mobile :
                                                    </td>
                                                    <td>

                                                        <asp:Label ID="lbl_mobile" runat="server"></asp:Label>
                                                    </td>
                                                </tr>
                                                <tr>
                                                    <td class="span4">Username/Unique Id  :
                                                    </td>
                                                    <td>
                                                        <asp:Label ID="lbl_username" runat="server"></asp:Label>
                                                    </td>
                                                </tr>
                                                <tr style="display: none;">
                                                    <td class="span4">Nominee Name :
                                                    </td>
                                                    <td>
                                                        <asp:Label ID="lbl_nominne" runat="server"></asp:Label>
                                                    </td>
                                                </tr>
                                                <tr style="display: none;">
                                                    <td class="span4">Nominee Relation :
                                                    </td>
                                                    <td>
                                                        <asp:Label ID="lbl_nomRelation" runat="server"></asp:Label>
                                                        <asp:HiddenField ID="HF" Value="0" runat="server" />
                                                    </td>
                                                </tr>
                                                <tr>
                                                    <td class="span4">Address :
                                                    </td>
                                                    <td>
                                                        <asp:Label ID="lbl_address" runat="server"></asp:Label>
                                                    </td>
                                                </tr>

                                                <tr style="display: none;">
                                                    <td class="span4">State/Province :
                                                    </td>
                                                    <td>
                                                        <asp:Label ID="lbl_state" runat="server"></asp:Label>
                                                    </td>
                                                </tr>
                                                <tr style="display: none;">
                                                    <td class="span4">District :
                                                    </td>
                                                    <td>
                                                        <asp:Label ID="lbl_Dist" runat="server"></asp:Label>
                                                    </td>
                                                </tr>
                                                <tr>
                                                    <td class="span4">Country :
                                                    </td>
                                                    <td>
                                                        <asp:Label ID="lbl_country" runat="server"></asp:Label>
                                                    </td>
                                                </tr>
                                                <tr>
                                                    <td class="span4">Town :
                                                    </td>
                                                    <td>
                                                        <asp:Label ID="lbl_city" runat="server"></asp:Label>
                                                    </td>
                                                </tr>
                                                <tr style="display: none;">
                                                    <td class="span4">Landmark :
                                                    </td>
                                                    <td>
                                                        <asp:Label ID="landmark" runat="server"></asp:Label>
                                                    </td>
                                                </tr>
                                                <tr>
                                                    <td class="span4">Post Code :
                                                    </td>
                                                    <td>
                                                        <asp:Label ID="lbl_pincode" runat="server"></asp:Label>
                                                    </td>
                                                </tr>

                                            </tbody>
                                        </table>
                                        <hr />
                                        <br />
                                        <br />
                                        <br />
                                        <table class="table table-borderless" style="width: 100%">
                                            <tbody>

                                                <tr style="display: none">
                                                    <td colspan="2" style="text-align: center">Email:
                                                <asp:Label ID="lblEmail" runat="server" Text="Label"></asp:Label>
                                                    </td>
                                                </tr>
                                            </tbody>
                                        </table>
                                    </div>
                                </div>
                                <div id="myModal3" class="modal hide fade" tabindex="-1" role="dialog" aria-labelledby="myModalLabel2"
                                    aria-hidden="true">
                                    <div class="modal-header">
                                        <button type="button" class="close" data-dismiss="modal" aria-hidden="true">
                                            ×</button>
                                        <h4 id="H1">Change Profile Image</h4>
                                    </div>
                                    <div class="modal-body">
                                        <div id="ErrorDiv_Popup2">
                                        </div>
                                        <div class="form-horizontal">
                                            <div id="div1_repassword2" class="control-group">
                                                <!--Border Color-->
                                                <label class="control-label">
                                                    Select Image
                                                </label>
                                                <div class="controls input-icon">
                                                    <!--Icon put within Textbox-->
                                                    <%--      <asp:TextBox ID="txt_p_re2" onkeyup="RepasswordP2();" CssClass="span6 tooltips" TextMode="Password" runat="server"     data-placement="right"  data-original-title="Enter Re-Password"  ></asp:TextBox>--%>
                                                    <asp:FileUpload ID="FileUpload1" runat="server" />
                                                    <span id="span1_repassword2" data-original-title="please write a valid Re-Password">
                                                        <!--Tooltip-->
                                                        <i id="i1_repassword2"></i>
                                                        <!--Icon-->
                                                    </span>
                                                </div>
                                            </div>
                                        </div>
                                    </div>
                                    <div class="modal-footer">
                                        <asp:Label ID="lblMessage" runat="server" ForeColor="Red" EnableViewState="False"></asp:Label>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </div>
                    <!-- END PAGE CONTENT-->
                </div>
                <!-- END PAGE CONTAINER-->
            </div>
        </div>


    </div>








</asp:Content>

