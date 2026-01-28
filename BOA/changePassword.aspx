<%@ Page Title="" Language="C#" MasterPageFile="~/BOA/AdminMaster.master" AutoEventWireup="true" CodeFile="changePassword.aspx.cs" Inherits="BOA_changePassword" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
    <script>
        var loginid = null;
        jQuery(document).ready(function () {
            // initiate layout and plugins
            App.init();
            loginid = 

            });
        </script>
    <script>
          function checkoldPassword() {
            var old_password = $("#<%=txt_p_old.ClientID%>").val();
              
            $.ajax({
                type: "POST",
                url: "getData.asmx/CheckOldPasswordAdmin",
                data: "{ loginid:'" + '<%= Session["username"] %>' + "',oldpassword:'" + old_password + "'}",
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                success: checkoldPasswordSuccess,
                error: function (xhr, status, error) {

                }

            });
            }

          function checkoldPasswordSuccess(Resultold) {
            var jsonData = Resultold.d;
            switch (Resultold.d) {
                case "true":
                    $('#div1_old').removeClass().addClass("alert alert-success");                    
                    break;
                case "false":
                    $('#div1_old').removeClass().addClass("alert alert-danger");                    
                    break;
            }

        }

          function NewPassword() {

            pass = $("#<%=txt_p_new.ClientID%>").val();
            if (pass == "") {
                $('#div1_new').removeClass().addClass("alert alert-danger");                    
                return false;
            }
            if (pass.length <= 3) {
                $('#div1_new').removeClass().addClass("alert alert-danger");                    
                return false;
            }
            else {
                $('#div1_new').removeClass().addClass("alert alert-success");                    
                return false;
            }
            }  

          function RepasswordP() {
            repa = $("#<%=txt_p_re.ClientID%>").val();
            pass = $("#<%=txt_p_new.ClientID%>").val();
            if (pass != repa) {
                $('#div1_renew').removeClass().addClass("alert alert-danger");     
                return false;
            }
            if (repa.length <= 3) {
                $('#div1_renew').removeClass().addClass("alert alert-danger");     
                return false;
            }
            else {
                $('#div1_renew').removeClass().addClass("alert alert-success");     
                return false;
            }
        }
  
        function changepassword() {
            
            if ($("#<%=txt_p_old.ClientID%>").val() == "") {
                $('#ErrorDiv_Popup').html("<button data-dismiss='alert' class='close'>×</button>Required, Enter Prevoius Password. !!");
                $('#ErrorDiv_Popup').removeClass().addClass("alert alert-danger");
                return false;    
            }
            if ($("#<%=txt_p_new.ClientID%>").val() == "") {
                $('#ErrorDiv_Popup').html("<button data-dismiss='alert' class='close'>×</button>Required, Enter New Password. !!");
                $('#ErrorDiv_Popup').removeClass().addClass("alert alert-danger");
                
                return false;
                }
                if ($("#<%=txt_p_re.ClientID%>").val() == "") {
                    $('#ErrorDiv_Popup').html("<button data-dismiss='alert' class='close'>×</button>Required, Enter New Password again. !!");
                    $('#ErrorDiv_Popup').removeClass().addClass("alert alert-danger");
                    return false;
                }
                    updatePassword($("#<%=txt_p_old.ClientID%>").val(), $("#<%=txt_p_new.ClientID%>").val());
                //}
            }
        function updatePassword(oldpassword, newPassword) {
            $.ajax({
                type: "POST",
                url: "getData.asmx/UpdatePasswordAdmin",
                data: "{loginid:'" + '<%= Session["username"] %>' + "',oldpassword:'" + oldpassword + "' ,newpassword:'" + newPassword + "'}",
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                success: updatepasswordSuccess,
                error: function (xhr, status, error) {
                    $('#ErrorDiv_Popup').html("<button data-dismiss='alert' class='close'>×</button>Error, Some technical error !!");
                    $('#ErrorDiv_Popup').removeClass().addClass("alert alert-danger");
            
                }
            });
        }
        function updatepasswordSuccess(ResultUpdatePassword) {
            var jsonData = ResultUpdatePassword.d;
            $('#ErrorDiv_Popup').html("<button data-dismiss='alert' class='close'>×</button>Success, Password Changed. !!");
            $('#ErrorDiv_Popup').removeClass().addClass("alert alert-success");
            alert(ResultUpdatePassword.d);
            switch (ResultUpdatePassword.d) {
                case "false":
                    $('#ErrorDiv_Popup').html("<button data-dismiss='alert' class='close'>×</button> Failed, Password Not Changed. !!");
                    $('#ErrorDiv_Popup').removeClass().addClass("alert alert-danger");
                    $('#ErrorDiv_Popup').show();
                    break;
                case "true":
                    
                    $('#ErrorDiv_Popup').html("<button data-dismiss='alert' class='close'>×</button> Congratulations, <strong>" + loginid + "</strong> Your Password Successfully Changed. !!");
                    $('#ErrorDiv_Popup').removeClass().addClass("alert alert-success");                    
                    document.getElementById("PasswordSubmit").disabled = true;
                    break;
            }
        }


        </script>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">
<div class="main-content">

        <div class="breadcrumbs">
            <ul>
                <li><a href="Default.aspx" title="">Home</a></li>
                <li><a href="#" title="">Master Settings</a></li>
                <li><a href="#" title="">Change Password</a></li>
            </ul>                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                          
        </div>

        <div class="heading-sec">
            <div class="row">
                <div class="col-md-4 column">
                    <div class="heading-profile">
                        <h2>Change Password</h2>
                        <span>Chage your password</span>
                    </div>
                </div>
                <div class="col-md-8 column hidden">
                    <div class="top-bar-chart">
                        <div class="quick-report">
                            <div class="quick-report-infos">
                                <p>Total Business</p>
                                <h3><%= Session["A_CurrencySymbol"]%>
                                    <asp:Label ID="lblTotalAmount" runat="server" Text="XXXXX"></asp:Label></h3>

                            </div>
                            <span class="bar2">5,7,4,6,9,10,13,6,5,4,7,6,5,3</span>
                        </div>
                        <div class="quick-report">
                            <div class="quick-report-infos">
                                <p>Amount Distributed</p>
                                <h3><%= Session["A_CurrencySymbol"]%>
                                    <asp:Label ID="lblAmountDistributed" runat="server" Text="XXXXX"></asp:Label></h3>
                            </div>
                            <span class="bar">2,3,7,4,6,9,5,4,3,4,6,4,2</span>
                        </div>
                    </div>
                    <!-- Top Bar Chart -->
                </div>
            </div>
        </div>
                                    
        <div class="panel-content ng-scope">
            <div id="main-content">

                <div class="row">
                    <div class="col-md-12">
                        <div class="inbox-sec">
                                 <div class="row">
                                        <div class="col-sm-12">
                                            <div class="inbox-lists">
                                                <div class="inbox-action mainheading">
                                                    <h4><i class="icon-money"></i>Change Password</h4>
                                                    <span class="tools">
                                                        <a href="javascript:;" class="icon-chevron-up"></a>
                                                    </span>
                                                </div>

                                                <div class="mesages-lists">

                                                    <div id="ErrorDiv_Popup"></div>
                    	                                <div id="searchDir" class="stepsForm sf-theme-red">                                                        
                                                            <div class="ng-pristine ng-valid">
                                                                <div class="row">
                                                                  <div class="col-md-12" id="div1_old">
                                                                        <label class=" ">Previous Password</label>
                                                                        <div class="sf_columns input-icon">
                                                                           <asp:TextBox ID="txt_p_old" onkeyup="checkoldPassword();" TextMode="Password" CssClass="form-control"  runat="server" data-placement="right" data-original-title="Enter Previous Password"></asp:TextBox>
                                                                        </div>
                                                                    </div>
                                                                
                                                                <div class="col-md-12" id="div1_new">
                                                                    <label class="control-label">New Password</label>
                                                                    <div class="sf_columns input-icon">
                                                                        <asp:TextBox ID="txt_p_new" onkeyup="NewPassword();" CssClass="form-control" TextMode="Password" runat="server" data-placement="right" data-original-title="Enter New Password"></asp:TextBox>
                                
                                                                    </div>
                                                                </div>
                                                            <div  class="col-md-12" id="div1_renew">
                                                                <label class="control-label">Re-Password</label>
                                                                    <div class="sf_columns input-icon">
                                                                         <asp:TextBox ID="txt_p_re" onkeyup="RepasswordP();" CssClass="form-control" TextMode="Password"
                                                                            runat="server" data-placement="right" data-original-title="Enter Re-Password"></asp:TextBox>
                                                                        </div>
                                                                </div>
                                                            </div>
                                                            </div>
                                                            <div class="row">
                                                                <button class="btn btn-success" type="button" id="PasswordSubmit" onclick="javascrip:changepassword();">
                                                                    <i class="icon-ok icon-white"></i>Change Password</button>
                                                                    <button class="btn btn-danger" data-dismiss="modal" runat="server" type="button" id="Button2">
                                                                        <i class="icon-ban-circle icon-white"></i>Cancel</button>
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
    
</asp:Content>

