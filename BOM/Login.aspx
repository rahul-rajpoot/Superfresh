<%@ Page Language="C#" AutoEventWireup="true" EnableEventValidation="false" CodeFile="Login.aspx.cs" Inherits="Login" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title></title>


    <link href="https://fonts.googleapis.com/css?family=Open+Sans:300,300i,400,400i,600,600i,700,700i%7CQuicksand:300,400,500,700" rel="stylesheet">
<!-- BEGIN VENDOR CSS-->
<link rel="stylesheet" type="text/css" href="d_newcss/css/vendors.css">
<link rel="stylesheet" type="text/css" href="d_newcss/vendors/css/weather-icons/climacons.min.css">
<link rel="stylesheet" type="text/css" href="d_newcss/fonts/meteocons/style.css">
<link rel="stylesheet" type="text/css" href="d_newcss/fonts/font/css/all.css">
<link rel="stylesheet" type="text/css" href="d_newcss/vendors/css/charts/morris.css">
<link rel="stylesheet" type="text/css" href="d_newcss/vendors/css/charts/chartist.css">
<link rel="stylesheet" type="text/css" href="d_newcss/vendors/css/charts/chartist-plugin-tooltip.css">
<!-- END VENDOR CSS-->
<!-- BEGIN MODERN CSS-->
<link rel="stylesheet" type="text/css" href="d_newcss/css/app.css">
<!-- END MODERN CSS-->
<!-- BEGIN Page Level CSS-->
    <link href="d_newcss/style.css" rel="stylesheet" />
<link rel="stylesheet" type="text/css" href="d_newcss/css/core/menu/menu-types/vertical-menu-modern.css">
<link rel="stylesheet" type="text/css" href="d_newcss/css/core/colors/palette-gradient.css">
<link rel="stylesheet" type="text/css" href="d_newcss/fonts/simple-line-icons/style.css">
<link rel="stylesheet" type="text/css" href="d_newcss/fonts/line-awesome/css/line-awesome.css">
<link rel="stylesheet" type="text/css" href="d_newcss/css/core/colors/palette-gradient.css">
<link rel="stylesheet" type="text/css" href="d_newcss/css/pages/timeline.css">
<link rel="stylesheet" type="text/css" href="d_newcss/css/pages/dashboard-ecommerce.css">
<!-- END Page Level CSS-->
<!-- BEGIN Custom CSS-->
<link rel="stylesheet" type="text/css" href="d_newcss/css/style.css">



    <script src="../js/jquery-1.8.2.min.js"></script>
    <script>
        jQuery(document).ready(function () {

            //  alert("As you can see, the link no longer took you to jquery.com");
            $("a").click(function (event) {
                //    alert("As you can see, the link no longer took you to jquery.com");
                event.preventDefault();

            });
        });

        function forgetpassword() {

            var Emailid = document.getElementById("input-email").value;
            if (Emailid.length <= 0) {
                $('#forge-errorDiv').removeClass().addClass("alert alert-danger ");
                $('#forge-errorDiv').html("<button data-dismiss='alert' class='close'>×</button><strong>Required: </strong> Please Enter UserName. !!");
                return false;
            }
            var username = $('#input-email').val();
            SenEmail(username);
            return true;
        }
        //________________________  Send Mail ____________

        function SenEmail(username) {
            $.ajax({
                type: "POST",
                url: "Getdata_member.asmx/GetPassword",
                data: "{ loginid:'" + username + "', Mtype:'Member'}",
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                success: BindEvoucherStatus,
                error: function (xhr, status, error) {
                    $('html, body').animate({ scrollTop: 0 }, '0.2');
                    $('#errorDiv').html("<button data-dismiss='alert' class='close'>×</button>Sorry, Wrong Distributor ID. or User Name !!");
                    $('#errorDiv').addClass("alert alert-danger ");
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

                    $('#forge-errorDiv').removeClass().addClass("alert alert-danger ");
                    $('#forge-errorDiv').html("<button data-dismiss='alert' class='close'>×</button>Sorry, Wrong Distributor ID. or User Name !!");
                    $('#forge-errorDiv').show();
                    return false;
                    break;
                case "1":

                    $('#forge-errorDiv').html("<button data-dismiss='alert' class='close'>×</button> A password has been sent to your registered e-mail address.");
                    $('#forge-errorDiv').removeClass().addClass("alert alert-success");
                    $('#forge-errorDiv').show();
                    return false;
                    break;
                case "2":
                    $('#forge-errorDiv').removeClass().addClass("alert alert-success");
                    $('#forge-errorDiv').html("<button data-dismiss='alert' class='close'>×</button> A password has been sent to your registered e-mail address.");
                    $('#forge-errorDiv').show();
                    return false;
                    break;
                case "3":

                    $('#forge-errorDiv').html("<button data-dismiss='alert' class='close'>×</button>  You don't registered any email id so please contact to admin for password !!");
                    $('#forge-errorDiv').removeClass().addClass("alert alert-danger ");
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
<body>
    <div id="forge-errorDiv">
    </div>
    <form id="loginform" runat="server" class="form-vertical no-padding no-margin">
        <div>
            <body class="vertical-layout vertical-menu-modern 1-column  bg-full-screen-image menu-expanded blank-page blank-page">
                <div class="app-content contenta">
                    <div class="content-wrapper">
                        <div class="content-header row"></div>
                        <div class="content-body">
                            <section class="flexbox-container">
                                <div class="col-md-12 d-flex align-items-center justify-content-center">
                                    <div class="col-lg-4 col-md-10 col-xs-10 box-shadow-2 p-0">
                                        <div class="card border-grey border-lighten-3 pt-1 pr-4 pl-4 pb-4 m-0">
                                            <div class="card-header border-0">
                                                <div class="card-title text-center">
                                                    <asp:Image AlternateText="Image Not Found" CssClass="logo_login hidden" ID="logo" runat="server" />
													<img id="logo" class="logo_login" src="../images/logo.png" alt="Image Not Found" style="border-width:0px;">
                                                </div>
                                                <h6 class="card-subtitle line-on-side text-muted text-center font-small-3 pt-2"><span>Enter Login Details</span></h6>
                                            </div>

                                            <div id="errorDiv" runat="server" style="display: none" class="alert alert-danger ">
                                                <button data-dismiss="alert" class="close">
                                                    ×</button>
                                                <asp:Label ID="lblErrorText" runat="server" EnableViewState="false"></asp:Label>
                                            </div>
                                            <div class="card-content">
                                                <h4>Customer Login</h4>
                                                <div class="card-body">
                                                    <form class="form-horizontal" action="#">

                                                        <fieldset class="form-group position-relative has-icon-left">
                                                            <input id="username" runat="server"   class="form-control" name="username" type="text" placeholder="Username"
                                                                autofocus="true" tabindex="1" />
                                                            <div class="form-control-position"><i class="ft-user"></i></div>
                                                        </fieldset>
                                                        <fieldset class="form-group position-relative has-icon-left">

                                                            <input id="password" name="password"  class="form-control"  value="12345" runat="server" type="password"
                                                                tabindex="2" />
                                                            <div class="form-control-position"><i class="la la-key"></i></div>
                                                        </fieldset>
                                                        <div class="form-group row">
                                                            <div class="col-md-6 col-12 text-center text-sm-left">
                                                                <fieldset>
                                                                    <input type="checkbox" id="chkRememberMe" runat="server">
                                                                    <label for="remember-me">Remember Me</label>
                                                                </fieldset>
                                                            </div>
                                                            <div class="col-md-6 col-12 text-center text-sm-right">
                                                                <a href="javascript:;" class="" id="forget-password">Forgot Password?</a>
                                                            </div>
                                                        </div>
                                                        <input type="button" id="login_btn" class="btn btn-outline-info btn-block" value="Login"
                                                            runat="server" onserverclick="btn_ServerClick" tabindex="3" />
                                                    </form>
                                                </div>
                                                 <p class="card-subtitle line-on-side text-muted text-center font-small-3 mx-2 my-1"><span>Create account</span></p>
													<div class="card-body"><i class="ft-user"></i> 
													<input type="button" id="register" class="btn btn-outline-danger btn-block" value="Register" runat="server" onserverclick="register_ServerClick" /></div>
                                            </div>
                                        </div>
                                    </div>
                                </div>
                            </section>
                        </div>
                    </div>
                </div>
        </div>
    </form>
    <!-- BEGIN FORGOT PASSWORD FORM -->
    <form id="forgotform" class="form-vertical no-padding no-margin hide" action="dashboard.aspx" style="display: none;">
        <div class="app-content contenta">
            <div class="content-wrapper">
                <div class="content-header row"></div>
                <div class="content-body">
                    <section class="flexbox-container">
                        <div class="col-12 d-flex align-items-center justify-content-center">
                            <div class="col-md-4 col-10 box-shadow-2 p-0">
                                <div class="card border-grey border-lighten-3  pt-1 pr-4 pl-4 pb-2 m-0">
                                    <div class="card-header border-0 pb-0">
                                        <div class="card-title text-center">
                                            <asp:Image AlternateText="Image Not Found"  ID="Image1" runat="server" CssClass="hidden" />
											<img id="Image1" src="../image/Logo.png" alt="Image Not Found" style="border-width:0px;width: 135px;">
                                        </div>
                                        <h6 class="card-subtitle line-on-side text-muted text-center font-small-3 pt-2"><span>Recover Password.</span></h6>
                                    </div>
                                    <div class="card-content">
                                        <div class="card-body">
                                            <form class="form-horizontal" action="#" novalidate="">
                                                <fieldset class="form-group position-relative has-icon-left">
                                                    <input type="text" class="form-control form-control" id="input-email" placeholder="Your UserName" required=""/>
                                                    <div class="form-control-position"><i class="ft-user"></i></div>
                                                </fieldset>
                                                <button type="button" onclick="forgetpassword();" class="btn btn-outline-info btn-block"><i class="ft-unlock"></i>Recover Password</button>
                                            </form>
                                        </div>
                                    </div>
                                    
                                     <div class="card-footer border-0 pl-0 pr-0">
                                  
                                    <p class="float-sm-left text-center"><a href="#" class="card-link"  id="forget-btn">Login</a></p>
                                         <p class="float-sm-right text-center"><a href="../JoinMember.aspx" class="card-link">Create Account</a></p>
                                                                     <%--  <div id="login-copyright">
        2017 &copy;
    </div>--%>
                      
                                  </div>
                 </div>
                            </div>
                        </div>
                    </section>
                </div>
            </div>
        </div>
    </form>
   
    <!-- END COPYRIGHT -->
    <!-- BEGIN JAVASCRIPTS -->
    <script src="../assets/bootstrap/js/bootstrap.min.js"></script>
    <script src="../js/jquery.blockui.js"></script>
    <script src="../js/scripts.js"></script>
    <script>
        jQuery(document).ready(function () {
            App.initLogin();
        });
    </script>
</body>
</html>
