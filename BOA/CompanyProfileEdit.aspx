<%@ Page Title="" Language="C#" MasterPageFile="~/BOA/AdminMaster.master" AutoEventWireup="true" EnableEventValidation="false" CodeFile="CompanyProfileEdit.aspx.cs" Inherits="BOA_CompanyProfileEdit" %>

<%@ Register Assembly="AjaxControlToolkit" Namespace="AjaxControlToolkit" TagPrefix="ajax" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="Server">
    <script>
        function GetCompanyDetails() {

            debugger;

            var errorText = '';
            var name = $("#<%=TextBox2.ClientID%>").val();
            var commob = $("#<%=txtmobilecode.ClientID%>").val();
            var comemil = $("#<%=txtcomemail.ClientID%>").val();
            var senderemil = $("#<%=txtsendemail.ClientID%>").val();
            var hostemail = $("#<%=txthostemail.ClientID%>").val();
            var comname = $("#<%=txtcomname.ClientID%>").val();
            var comcode = $("#<%=txtcomcode.ClientID%>").val();
            var sendpass = $("#<%=txtsendpass1.ClientID%>").val();
            var comaddess = $("#<%=TextBox7.ClientID%>").val();
            var phone = $("#<%=txtphone.ClientID%>").val();
            var country = $("#<%=ddlcountry.ClientID%>").val();

            if (name == "") {
                errorText += " * <strong>Required ,</strong> " + '<%=  MSG.Show("Valid_Name")%>' + "<br>";
            }
            if (commob == "") {
                errorText += " * " + '<%=  MSG.Show("Fill_ComMob")%>' + "<br>";
            }
            if (comemil == "") {
                errorText += " * " + '<%=  MSG.Show("Fill_ComEmail")%>' + "<br>";
           }
           if (senderemil == "") {
               errorText += " * " + '<%=  MSG.Show("Fill_ComSemail")%>' + "<br>";
           }
           if (hostemail == "") {
               errorText += " * " + '<%=  MSG.Show("Fill_ComEmailHost")%>' + "<br>";
           }
           if (comname == "") {
               errorText += " * " + '<%=  MSG.Show("Fill_ComName")%>' + "<br>";


           }
           if (comcode == "") {
               errorText += " * " + '<%=  MSG.Show("Fill_ComCode")%>' + "<br>";


           }
           if (sendpass == "") {
               errorText += " * " + '<%=  MSG.Show("Fill_ComSEmailPass")%>' + "<br>";


           }
           if (comaddess == "") {
               errorText += " * " + '<%=  MSG.Show("Fill_ComAddress")%>' + "<br>";


           }
           if (phone == "") {
               errorText += " *  " + '<%=  MSG.Show("Fill_ComPhone")%>' + "<br>";


           }
           if (errorText != '') {
               $('html, body').animate({ scrollTop: 0 }, '0.2');
               $('#errorDiv').html(' <button data-dismiss="alert"class="close">×</button>');
               $('#errorDiv').html(errorText);
               $('#errorDiv').addClass("alert alert-danger");
               $('#errorDiv').show();
               return false;
           }
           else {
               $('#errorDiv').hide();
               return true;
           }


           return true;
       }



    </script>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="Server">


    <div class="main-content">
         <div class="breadcrumbs">
    <ul>
      <li><a href="Default.aspx" title="">Dashboard</a></li>
        <li><a href="#" title="">Masters</a></li>
      <li><a href="#" title="">Company Settings</a></li>
    </ul>
  </div>
        <div class="heading-sec">
            <div class="row">
                <div class="col-md-4 column">
                    <div class="heading-profile">
                        <h2>Profile Edit</h2>
                        <span>Admin Profile Edit</span>
                    </div>
                </div>
                <div class="col-md-8 column hidden">
                    <div class="top-bar-chart">
                        <div class="quick-report">
                            <div class="quick-report-infos">
                                <p>Total Business</p>
                                <h3><%= Session["A_CurrencySymbol"]%><asp:Label ID="lblTotalAmount" runat="server" Text="XXXXX"></asp:Label></h3>
                            </div>
                            <span class="bar2">5,7,4,6,9,10,13,6,5,4,7,6,5,3</span>
                        </div>
                        <div class="quick-report">
                            <div class="quick-report-infos">
                                <p>Amount Distributed</p>
                                <h3><%= Session["A_CurrencySymbol"]%><asp:Label ID="lblAmountDistributed" runat="server" Text="XXXXX"></asp:Label></h3>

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
            <asp:ScriptManager ID="sc1" runat="server"></asp:ScriptManager>
            <!-- BEGIN PAGE -->
            <div id="main-content">
                <!-- BEGIN PAGE CONTAINER-->
                <div class="container-fluid">
                    <!-- BEGIN PAGE HEADER-->

                    <!-- END PAGE HEADER-->
                    <div id="errorDiv">
                    </div>
                    <div id="errorT" runat="server" visible="false">
                        <button data-dismiss="alert" class="close">
                            ×</button>
                        <asp:Label ID="lblshow" runat="server"></asp:Label>
                    </div>
                    <!-- Deposit In Account CONTENT -->



                    <div class="row">
                        <div class="col-md-12">
                            <div class="inbox-sec">
                                <div class="row">

                                    <div class="col-sm-12">
                                        <div class="inbox-lists">
                                            <div class="inbox-action mainheading">
                                                <h4>
                                                    <i class="icon-pencil"></i> Personal Details:</h4>
                                            </div>
                                            <div class="mesages-lists">

                                                <div id="searchDir" class="stepsForm sf-theme-red">
                                                    <div id="div_EvoucherDetails" class="ng-pristine ng-valid">
                                                        <div class="row">
                                                            <div class="col-sm-6">
                                                               <div class="controls">
                                                                    <label>
                                                                        User Name</label>
                                                                    <asp:TextBox ID="TextBox3" CssClass="" runat="server" data-placement="right"
                                                                        data-original-title="Enter First Name" ReadOnly="true"></asp:TextBox>
                                                                </div>
                                                            </div>
                                                            <div id="div1" class="col-sm-6">
                                                               <div class="controls">
                                                                    <label>
                                                                        Name.</label>
                                                                    <div class="controls input-icon">
                                                                        <!--Icon put within Textbox-->
                                                                        <asp:TextBox ID="TextBox2" CssClass="span10 tooltips" onkeyup="lnameValidate();"
                                                                            runat="server" data-placement="right" data-original-title="Enter Last Name"></asp:TextBox>
                                                                        <span id="span1" data-original-title="please write a valid Mobile No.">
                                                                            <!--Tooltip-->
                                                                            <i id="i1"></i>
                                                                            <!--Icon-->
                                                                    </div>
                                                                </div>
                                                            </div>
                                                            <div id="div1_address" class="col-sm-6">
                                                                <!--Border Color-->
                                                               <div class="controls">
                                                                    <label>
                                                                        Company Mobile</label>
                                                                    <div class="controls input-icon">
                                                                        <!--Icon put within Textbox-->
                                                                        <asp:TextBox ID="txtmobilecode" CssClass="mobile-phone91" Text="+63" runat="server"></asp:TextBox>
                                                                        <asp:TextBox ID="txtmobile" data-mask="9999999999" MaxLength="10" onkeyup="moValidate();" CssClass="mobile-phone10"
                                                                            runat="server" data-placement="right" data-original-title="Enter Mobile No"></asp:TextBox>
                                                                        <span id="span1_mo" data-original-title="please write a valid Mobile No.">
                                                                            <!--Tooltip-->
                                                                            <i id="i1_mo"></i>
                                                                            <!--Icon-->
                                                                    </div>
                                                                </div>
                                                            </div>

                                                            <div id="div_border_lname" class="col-sm-6">
                                                                <!--Border Color-->
                                                               <div class="controls">
                                                                    <label>
                                                                        Role</label>
                                                                    <div class="controls input-icon">
                                                                        <!--Icon put within Textbox-->
                                                                        <asp:TextBox ID="txtlname" CssClass="span10 tooltips" onkeyup="lnameValidate();"
                                                                            runat="server" data-placement="right" data-original-title="Enter Last Name" ReadOnly="true"></asp:TextBox>
                                                                        <span id="span_id_lname" data-original-title="please  Enter Role Name">
                                                                            <!--Tooltip-->
                                                                            <i id="icon_id_lname"></i>
                                                                            <!--Icon-->
                                                                    </div>
                                                                </div>
                                                            </div>
                                                            <div id="div2" class="col-sm-6">
                                                                <!--Border Color-->
                                                               <div class="controls">
                                                                    <label>
                                                                        Email</label>
                                                                    <div class="controls input-icon">
                                                                        <!--Icon put within Textbox-->
                                                                        <asp:TextBox ID="txtcomemail" CssClass="span10 tooltips" onkeyup="lnameValidate();"
                                                                            runat="server" data-placement="right" data-original-title="Enter Last Name"></asp:TextBox>
                                                                        <span id="span2" data-original-title="please write  Email.">
                                                                            <!--Tooltip-->
                                                                            <i id="i2"></i>
                                                                            <!--Icon-->
                                                                    </div>
                                                                </div>
                                                            </div>

                                                        </div>
                                                    </div>
                                                </div>
                                            </div>


                                        </div>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </div>



                    <!-- END Deposit In Account CONTENT -->



                    <div class="row">
                        <div class="col-md-12">
                            <div class="inbox-sec">
                                <div class="row">

                                    <div class="col-sm-12">
                                        <div class="inbox-lists">
                                            <div class="inbox-action mainheading">
                                                <h4><i class="icon-briefcase"></i> Company Details:</h4>
                                            </div>

                                            <div class="mesages-lists">

                                                <div id="searchDir" class="stepsForm sf-theme-red">

                                                    <div id="div3" class="ng-pristine ng-valid">
                                                        <div class="form-horizontal">
                                                            <div class="span6">
                                                                <div class="col-sm-6">
                                                                    <label>
                                                                        Sender Email</label>
                                                                 <div class="controls">
                                                                        <asp:TextBox ID="txtsendemail" CssClass="span10 tooltips" onkeyup="lnameValidate();"
                                                                            runat="server" data-placement="right" data-original-title="Enter Sender Email"></asp:TextBox>
                                                                 </div>
                                                                </div>
                                                                
                                                                <div class="col-sm-6">
                                                                    <label>
                                                                        Host Email</label>
                                                                   <div class="controls">
                                                                        <asp:TextBox ID="txthostemail" CssClass="span10 tooltips" onkeyup="lnameValidate();"
                                                                            runat="server" data-placement="right" data-original-title="Enter Host Email."></asp:TextBox>
                                                                  </div>
                                                                </div>
                                                            </div>
                                                            <div class="span6">
                                                                <div class="col-sm-6">
                                                                    <label>
                                                                        Company Name</label>
                                                                   <div class="controls">
                                                                        <asp:TextBox ID="txtcomname" CssClass="span10 tooltips" onkeyup="lnameValidate();"
                                                                            runat="server" data-placement="right" data-original-title="Enter Comapny Name"></asp:TextBox>
                                                                  </div>
                                                                </div>
                                                                <div class="col-sm-6">
                                                                    <label>
                                                                        Company Code</label>
                                                                   <div class="controls">
                                                                        <asp:TextBox ID="txtcomcode" CssClass="span10 tooltips" onkeyup="lnameValidate();"
                                                                            runat="server" data-placement="right" data-original-title="Enter Comapny Code"></asp:TextBox>
                                                                 </div>
                                                                </div>
                                                                <div class="col-sm-6">
                                                                    <label>
                                                                        Sender Password</label>
                                                                    <div class="controls">
                                                                        <asp:TextBox ID="txtsendpass1" CssClass="span10 tooltips" onkeyup="lnameValidate();"
                                                                            runat="server" data-placement="right" data-original-title="Enter Sender Password"></asp:TextBox>
                                                                  </div>
                                                                </div>
                                                                <div id="div1_pass" class="col-sm-6">
                                                                    <!--Border Color-->
                                                                    <label>
                                                                        Password</label>
                                                                  <div class="controls">
                                                                        <a onclick="link_changepassword();" role="button" data-toggle="modal" href="#myModal22"
                                                                            class="btn btn-link">Change Password</a>
                                                                    </div>
                                                                    
                                                                </div>
                                                            </div>
                                                            <br clear="all">
                                                        </div>
                                                    </div>


                                                </div>
                                            </div>

                                        </div>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </div>



                    <div class="row">
                        <div class="col-md-12">
                            <div class="inbox-sec">
                                <div class="row">

                                    <div class="col-sm-12">
                                        <div class="inbox-lists">
                                            <div class="inbox-action mainheading">
                                                <h4>
                                                    <i class="icon-globe"></i> Comany Address:</h4>
                                            </div>
                                            <div class="mesages-lists">

                                                <div id="searchDir" class="stepsForm sf-theme-red">
                                                    <div id="div_LoginDetails" class="ng-pristine ng-valid">
                                                        <div class="form-horizontal">
                                                            <div class="span6">
                                                                <div class="col-sm-6">
                                                                    <label>
                                                                        Company Address</label>
                                                                    <div class="controls">
                                                                        <asp:TextBox ID="TextBox7" CssClass="span10 tooltips" onkeyup="lnameValidate();"
                                                                            runat="server" data-placement="right" data-original-title="Enter Address"></asp:TextBox>
                                                                    </div>
                                                                </div>
                                                                <div class="col-sm-6">
                                                                    <label>
                                                                        Select Country</label>
                                                                    <div class="controls">
                                                                        <asp:DropDownList ID="ddlcountry" runat="server" CssClass="span10 tooltips" data-placement="right"
                                                                            data-original-title="Select Country">
                                                                        </asp:DropDownList>
                                                                        <ajax:CascadingDropDown ID="CascadingDropDown4" runat="server" TargetControlID="ddlcountry"
                                                                            PromptText="  Select Country  " Category="Country" LoadingText="Loading Country...."
                                                                            ServiceMethod="ddlcountryServices">
                                                                        </ajax:CascadingDropDown>
                                                                    </div>
                                                                </div>
                                                                <div class="col-sm-6">
                                                                    <label>
                                                                        Company Phone</label>
                                                                    <div class="controls">
                                                                        <asp:TextBox ID="txtphone" CssClass="span10 tooltips" MaxLength="10" onkeyup="lnameValidate();"
                                                                            runat="server" data-placement="right" data-original-title="Enter Comapny Phone."></asp:TextBox>
                                                                    </div>
                                                                </div>
                                                            </div>
                                                            <div class="span6">
                                                                <div class="col-sm-6">
                                                                    <label>
                                                                        Select State</label>
                                                                    <div class="controls">
                                                                        <asp:DropDownList ID="ddlstate" runat="server" CssClass="span10 tooltips" data-placement="right"
                                                                            data-original-title="Select Sate">
                                                                        </asp:DropDownList>
                                                                        <ajax:CascadingDropDown ID="CascadingDropDown1" runat="server" ParentControlID="ddlcountry"
                                                                            TargetControlID="ddlstate" PromptText="  Select State  " Category="State" LoadingText="Loading State...."
                                                                            ServiceMethod="ddlState2">
                                                                        </ajax:CascadingDropDown>
                                                                    </div>
                                                                </div>
                                                                <div class="col-sm-6">
                                                                    <label>
                                                                        Select City</label>
                                                                    <div class="controls">
                                                                        <asp:DropDownList ID="ddlcity" runat="server" CssClass="span10 tooltips" data-placement="right"
                                                                            data-original-title="Select City">
                                                                        </asp:DropDownList>
                                                                        <ajax:CascadingDropDown ID="CascadingDropDown2" runat="server"
                                                                            TargetControlID="ddlcity" ParentControlID="ddlstate" PromptText="  Select City  "
                                                                            Category="City" LoadingText="loading City...." ServiceMethod="ddlCity2">
                                                                        </ajax:CascadingDropDown>
                                                                    </div>
                                                                </div>
                                                            </div>
                                                            <br clear="all">
                                                        </div>
                                                        <div class="text-center textbuttondiv" style="text-align: center;">
                                                       
                                                           
                                                                <asp:Button ID="btSubmit" runat="server" OnClick="btSubmit_Click" class="btn btn-info info-d-w"
                                                                    Text="Update" OnClientClick="return GetCompanyDetails()" />
                                                                <%--<button class="btn btn-success" type="button" id="btSubmit" onserver  ><i class="icon-ok icon-white"></i>Update</button>--%>
                                                                <button class="btn btn-danger" runat="server" type="button" onclick="Cancel();" id="btCancel">
                                                                     Cancel</button>
                                                          
                                                        </div>
                                                    </div>
                                                </div>
                                            </div>
                                        </div>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </div>




                    <div id="InfoDiv">
                    </div>
                    <%--Password Changed Popup Begin--%>
                    <div id="myModal22" class="modal hide fade" tabindex="-1" role="dialog" aria-labelledby="myModalLabel2"
                        aria-hidden="true">
                               <div class="modal-dialog">
                        <div class="modal-content">
                        <div class="modal-header">
                            <button type="button" class="close" data-dismiss="modal" aria-hidden="true">
                                ×</button>
                            <h4 id="myModalLabel2">Change Password</h4>
                        </div>
                        <div class="modal-body">
                            <div id="ErrorDiv_Popup1">
                            </div>
                            <div class="form-horizontal">
                                <div id="div1_old1" class="col-sm-4">
                                    <!--Border Color-->
                                    <label>
                                        Previous Password.</label>
                                    <div class="controls input-icon">
                                        <!--Icon put within Textbox-->
                                        <asp:TextBox ID="txt_p_old1" onkeyup="checkoldpass();" TextMode="Password" CssClass="span6 tooltips"
                                            runat="server" data-placement="right" data-original-title="Enter Previous Password"></asp:TextBox>
                                        <span id="span1_old1" data-original-title="please write a valid Previous Password">
                                            <!--Tooltip-->
                                            <i id="i1_old1"></i>
                                            <!--Icon-->
                                        </span>
                                    </div>
                                </div>
                                <div id="div1_new1" class="col-sm-4">
                                    <!--Border Color-->
                                    <label>
                                        New Password</label>
                                    <div class="controls input-icon">
                                        <!--Icon put within Textbox-->
                                        <asp:TextBox ID="txt_p_new1" onkeyup="NewPassword1();" CssClass="span6 tooltips" TextMode="Password"
                                            runat="server" data-placement="right" data-original-title="Enter New Password"></asp:TextBox>
                                        <span id="span1_new1" data-original-title="please write a valid New Password">
                                            <!--Tooltip-->
                                            <i id="i1_new1"></i>
                                            <!--Icon-->
                                        </span>
                                    </div>
                                </div>
                                <div id="div1_repassword1" class="col-sm-4">
                                    <!--Border Color-->
                                    <label>
                                        Re-Password</label>
                                    <div class="controls input-icon">
                                        <!--Icon put within Textbox-->
                                        <asp:TextBox ID="txt_p_re1" onkeyup="RepasswordP1();" CssClass="span6 tooltips" TextMode="Password"
                                            runat="server" data-placement="right" data-original-title="Enter Re-Password"></asp:TextBox>
                                        <span id="span1_repassword1" data-original-title="please write a valid Re-Password">
                                            <!--Tooltip-->
                                            <i id="i1_repassword1"></i>
                                            <!--Icon-->
                                        </span>
                                    </div>
                                </div>
                                <asp:Label ID="Label4" runat="server" Font-Names="Verdana" Font-Size="9px" ForeColor="Blue"
                                    Font-Bold="True" Visible="false"></asp:Label>
                            </div>
                        </div>
                        <div class="modal-footer">
                            <button class="btn btn-success" type="button" id="PasswordSubmit" onclick="javascrip:changepassword1();"><i class="icon-ok icon-white"></i>Change Password</button>
                            <%--<asp:Button class="btn btn-success" ID="btnsubpass" runat="server" Text="update"
                            onclick="javascrip:changepassword1();" />--%>
                            <button class="btn btn-danger" data-dismiss="modal" runat="server" type="button"
                                id="Button2">
                                <i class="icon-ban-circle icon-white"></i>Cancel</button>
                        </div>
                    </div>
                                   </div>
                        </div>


                </div>
            </div>
        </div>
    </div>

</asp:Content>

