<%@ Page Language="C#" AutoEventWireup="true" CodeFile="Login.aspx.cs" Inherits="Login" %>

<!DOCTYPE html>
<!--
Author: MKS
-->
<!--[if IE 8]> <html lang="en" class="ie8"> <![endif]-->
<!--[if IE 9]> <html lang="en" class="ie9"> <![endif]-->
<!--[if !IE]><!-->
<html lang="en">
<!--<![endif]-->
<!-- BEGIN HEAD -->
<head>
    <title>The Healthius Lifesciences</title>
    <meta content="width=device-width, initial-scale=1.0" name="viewport" />
    <meta content="" name="description" />
    <meta content="" name="author" />
    <link href="../assets/bootstrap/css/bootstrap.min.css" rel="stylesheet" />
    <link href="../assets/font-awesome/css/font-awesome.css" rel="stylesheet" />
    <link href="../css/style.css" rel="stylesheet" />
    <link href="../css/style_responsive.css" rel="stylesheet" />
    <link href="../css/style_default.css" rel="stylesheet" id="style_color" />
    <script>
        jQuery(document).ready(function () {

            alert("As you can see, the link no longer took you to jquery.com");
            $("a").click(function (event) {
                alert("As you can see, the link no longer took you to jquery.com");
                event.preventDefault();
            });
        });

        function forgetpassword() {

            var Emailid = document.getElementById("input-email").value;
            if (Emailid.length <= 0) {

                $('#forge-errorDiv').removeClass().addClass("alert alert-error");
                $('#forge-errorDiv').html("<button data-dismiss='alert' class='close'>×</button><strong>Required </strong>, " + '<%=  MSG.Show("Required_emailid") %>' + "");
                return false;
            }
            var letters = /^\w+([\.-]?\w+)*@\w+([\.-]?\w+)*(\.\w{2,3})+$/;

            if (Emailid.match(letters)) {
                var username = $('#username').val();
                var emailid = $('#input-email').val();

                SenEmail(emailid, emailid);
                return true;
            }
            else {
                $('#forge-errorDiv').removeClass().addClass("alert alert-error");
                $('#forge-errorDiv').html("<button data-dismiss='alert' class='close'>×</button><strong>Wrong </strong>, Please Enter Valid EmailID. !!");
                return false;
            }
            $('#forge-errorDiv').hide();


        }

        //________________________  Send Mail ____________

        function SenEmail(username, email) {

            $.ajax({
                type: "POST",
                url: "getData.asmx/GetPassword",
                data: "{ loginid:'" + username + "' , emailid:'" + email + "'}",
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                success: BindEvoucherStatus,
                error: function (xhr, status, error) {
                    $('html, body').animate({ scrollTop: 0 }, '0.2');
                    $('#errorDiv').html("<button data-dismiss='alert' class='close'>×</button>Sorry, Wrong Distributor ID. or User Name !!");
                    $('#errorDiv').addClass("alert alert-error");
                    $('#errorDiv').show();
                }

            });
        }
        function BindEvoucherStatus(Result) {
            FillData(Result);
        }
        function FillData(Result) {
            var jsonData = Result.d;

            switch (Result.d) {
                case "0":

                    $('#forge-errorDiv').removeClass().addClass("alert alert-error");
                    $('#forge-errorDiv').html("<button data-dismiss='alert' class='close'>×</button>Sorry, Wrong Distributor ID. or User Name !!");
                    $('#forge-errorDiv').show();
                    return false;
                    break;
                case "1":

                    $('#forge-errorDiv').html("<button data-dismiss='alert' class='close'>×</button> A new password has been sent to your e-mail address.");
                    $('#forge-errorDiv').removeClass().addClass("alert alert-success");
                    $('#forge-errorDiv').show();
                    return false;
                    break;
                case "2":
                    $('#forge-errorDiv').removeClass().addClass("alert alert-success");
                    $('#forge-errorDiv').html("<button data-dismiss='alert' class='close'>×</button> A new password has been sent to your e-mail address.");
                    $('#forge-errorDiv').show();
                    return false;
                    break;
                case "3":

                    $('#forge-errorDiv').html("<button data-dismiss='alert' class='close'>×</button>  EmailID Not Exists");
                    $('#forge-errorDiv').removeClass().addClass("alert alert-error");
                    $('#forge-errorDiv').show();
                    return false;
                    break;
            }



        }

    </script>
    <script type="text/javascript">
        function doClick(buttonName, e) {
            //the purpose of this function is to allow the enter key to 
            //point to the correct button to click.
            var key;

            if (window.event)
                key = window.event.keyCode;     //IE
            else
                key = e.which;     //firefox

            if (key == 13) {
                //Get the button the user wants to have clicked
                var btn = document.getElementById(buttonName);
                if (btn != null) { //If we find the button click it
                    btn.click();
                    event.keyCode = 0
                }
            }
        }
    </script>
</head>
<!-- END HEAD -->
<!-- BEGIN BODY -->
<body id="login-body">
    <div class="login-header">
        <div style="position: absolute; margin-left: 30px; margin-top: 15px;">
            <a href="../SP/Login.aspx">
                <button class="btn btn-danger">
                    <i class="icon-user"></i>&nbsp;Stock-Point Login</button>
            </a>
        </div>
        <!-- BEGIN LOGO -->
        <div id="logo" class="center">
            <a href="../index.html" id="A1" class="center">
                <img src="../img/LOGO.PNG" height="40" alt="logo" class="center" /></a>
        </div>
        <!-- END LOGO -->
    </div>
    <br />
    <br />
    <div id="forge-errorDiv">
    </div>
    <div id="errorDiv" runat="server" style="display: none" class="alert alert-error">
        <button data-dismiss="alert" class="close">
            ×</button>
        <asp:Label ID="lblErrorText" runat="server" EnableViewState="false"></asp:Label>
    </div>
    <!-- BEGIN LOGIN -->
    <div id="login">
        <!-- BEGIN LOGIN FORM -->
        <form id="loginform" runat="server" class="form-vertical no-padding no-margin">
        <div class="lock">
            <i class="icon-lock"></i>
        </div>
        <div class="control-wrap">
            <h4>
                Stock-Point Login</h4>
            <div class="control-group">
                <div class="controls">
                    <div class="input-prepend">
                        <span class="add-on"><i class="icon-user"></i></span>
                        <input id="username" runat="server" name="username" type="text" placeholder="Username"
                            autofocus="true" tabindex="1" />
                    </div>
                </div>
            </div>
            <div class="control-group">
                <div class="controls">
                    <div class="input-prepend">
                        <span class="add-on"><i class="icon-key"></i></span>
                        <input id="password" name="password" runat="server" type="password" tabindex="2" />
                    </div>
                    <div class="mtop10">
                        <div class="block-hint pull-left small">
                            <input type="checkbox" id="chkRememberMe" runat="server">
                            Remember Me
                        </div>
                        <div class="block-hint pull-right">
                            <a href="javascript:;" class="" id="forget-password">Forgot Password?</a>
                        </div>
                    </div>
                    <div class="clearfix space5">
                    </div>
                </div>
            </div>
        </div>
        <input type="button" id="login_btn" class="btn btn-block login-btn" value="Login"
            runat="server" onserverclick="btn_ServerClick" tabindex="3" />
        </form>
        <!-- END LOGIN FORM -->
        <!-- BEGIN FORGOT PASSWORD FORM -->
        <form id="forgotform" class="form-vertical no-padding no-margin hide" action="#">
        <p class="center">
            Enter your e-mail address below to reset your password.</p>
        <div class="control-group">
            <div class="controls">
                <div class="input-prepend">
                    <span class="add-on"><i class="icon-user"></i></span>
                    <input id="input-email" type="text" placeholder="Email" />
                </div>
            </div>
            <div class="space20">
            </div>
        </div>
        <input type="button" class="btn btn-block login-btn" onclick="forgetpassword();"
            value="Submit" />
        <input type="button" id="forget-btn" class="btn  btn-block  login-btn" value="Login" />
        </form>
        <!-- END FORGOT PASSWORD FORM -->
    </div>
    <!-- END LOGIN -->
    <!-- BEGIN COPYRIGHT -->
     <div id="login-copyright">
       2017 &copy; <a href="#" target="_blank">T3Shopping Pvt. Ltd.</a>
  </div>
    <!-- END COPYRIGHT -->
    <!-- BEGIN JAVASCRIPTS -->
    <script src="../js/jquery-1.8.3.min.js"></script>
    <script src="../assets/bootstrap/js/bootstrap.min.js"></script>
    <script src="../js/jquery.blockui.js"></script>
    <script src="../js/scripts.js"></script>
    <script>
        jQuery(document).ready(function () {
            App.initLogin();
        });
    </script>
    <!-- END JAVASCRIPTS -->
</body>
<!-- END BODY -->
</html>
