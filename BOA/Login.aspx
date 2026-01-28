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
    <title><%=ConfigurationManager.AppSettings["titleBar"] %></title>
    <meta content="width=device-width, initial-scale=1.0" name="viewport" />
    <meta content="" name="description" />
    <meta content="" name="author" />
    

    <link rel="stylesheet" type="text/css" href="d_newdhr/fonts/simple-line-icons/style.css">
    <link rel="stylesheet" type="text/css" href="d_newdhr/fonts/line-awesome/css/line-awesome.css">
    <link rel="stylesheet" type="text/css" href="d_newdhr/fonts/meteocons/style.css">
    <link rel="stylesheet" type="text/css" href="d_newdhr/fonts/font/css/all.css">
    <link rel="stylesheet" href="d_newdhr/css/bootstrap.min.css">

    <!-- Our Website CSS Styles -->
    <link rel="stylesheet" href="d_newdhr/css/icons.css">
    <link rel="stylesheet" href="d_newdhr/css/main.css">
    <link rel="stylesheet" href="d_newdhr/css/responsive.css">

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

                $('#forge-errorDiv').removeClass().addClass("alert alert-danger ");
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
                $('#forge-errorDiv').removeClass().addClass("alert alert-danger ");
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
<!-- END HEAD -->
<!-- BEGIN BODY -->
<body id="login-body">

    <div class="main-content ng-scope" data-ng-view=""><div id="progressBar" class="ng-scope" style="opacity: 0; width: 100%;">
	<div class="loader"></div>
</div> 
<div class="account-user-sec ng-scope">
	<div class="account-sec">
		<div class="account-top-bar">
			<div class="container">
				 <div class="logo">
			        <a href="#/" title=""><img src="../image/logo.png" /></a>
			    </div>
			    <ul class="account-header-link">
			    	<li><a title="" href="../BOM/Login.aspx" class="btns sky-skin lrg-btn lrg-radius"> Customer Login</a></li>
			    </ul>
			</div>
		</div>
		<div class="acount-sec">
			<div class="container">
				<div class="row">
					<div class="col-md-4">
						<div class="account-detail">
							
						</div>
					</div>
					<div class="col-md-4">
						<div class="contact-sec">
							<div class="row">
								<div class="col-md-12">	
									<div class="widget-title">
										<h3>Admin Panel Login</h3>
										<span>Fill your detail to get in</span>
									</div><!-- Widget title -->
									<div >
                                         <div id="forge-errorDiv"></div>
    <div id="errorDiv" runat="server" style="display: none" class="alert alert-danger">
        <button data-dismiss="alert" class="close">
            ×</button>
        <asp:Label ID="lblErrorText" runat="server" EnableViewState="false"></asp:Label>
    </div>



 <div id="login" class="account-form">
        <!-- BEGIN LOGIN FORM -->
        <form id="loginform" runat="server"  class="ng-pristine ng-valid">
        <div class="row">
            <div class="feild col-md-12">
				
                        <input id="username" runat="server" name="username" type="text" placeholder="Username"
                            autofocus="true" tabindex="1" />
               </div>
                 <div class="feild col-md-12">
				<input id="password" name="password" runat="server" type="password" tabindex="2" />
                                                   

                     <div class="mtop10">
                                                            <div class="block-hint pull-left small">
                                                                <input type="checkbox" id="chkRememberMe" runat="server">
                                                                Remember Me
                                                            </div>
                                                            <div class="block-hint pull-right">
                                                                <a href="javascript:;" class="" id="forget-password">Forgot Password?</a>
                                                            </div>
                                                        </div>




                                                        
                                                       
												</div>


            <div class="feild col-md-12">

            
            
       


        <input type="submit" id="login_btn"  value="Login" class="btns  purple-skin  lrg-btn lrg-radius" style="background-color: #222!important;" runat="server" onserverclick="btn_ServerClick" tabindex="3" />

                </div>
            </div>
        </form>
        <!-- END LOGIN FORM -->
        <!-- BEGIN FORGOT PASSWORD FORM -->
        <form id="forgotform"  class="ng-pristine ng-valid " action="dashboard.aspx" style="display:none;">
        <p class="center">
            Enter your e-mail address below to reset your password.</p>
       
            <div class="row">
            <div class="feild col-md-12">
                    <input id="input-email" type="text" placeholder="Email" />
                
                </div>
                <div class="feild col-md-4">
        <input type="button" class="btns  sky-skin  lrg-btn lrg-radius" onclick="forgetpassword();"
            value="Submit" />
                    </div>
                <div class="feild col-md-4">
        <input type="button" id="forget-btn" class="btns  purple-skin  lrg-btn lrg-radius" value="Login" />
                    </div>
                </div>

        </form>
        <!-- END FORGOT PASSWORD FORM -->
    </div>

									</div>
									
								</div>
								
							</div>
						</div>
					</div>
				</div>
			</div>
		</div>
		<footer>
		    <div class="container">
                 
		      <p>Copyright &copy;  <%=DateTime.Now.Year %> <%=ConfigurationManager.AppSettings["titleBar"] %>. All rights reserved.</p> 
		    </div>
		</footer>
	</div><!-- Account Sec -->
</div>
</div><!-- Top Bar -->

    <!-- BEGIN LOGIN -->
    
    <!-- END LOGIN -->
    <!-- BEGIN COPYRIGHT -->
     <div id="login-copyright">
      
  </div>
    <!-- END COPYRIGHT -->
    <!-- BEGIN JAVASCRIPTS -->
   
     <script src="d_newdhr/js/jquery-2.1.3.js"></script>
    <script src="d_newdhr/js/bootstrap.min.js"></script>

    <!-- Vendor: Angular, followed by our custom Javascripts-->
    <script src="d_newdhr/js/angular.min.js"></script>
    <script src="d_newdhr/js/angular-route.min.js"></script>

    <!-- Our Website Javascripts -->
    <script src="d_newdhr/js/app.js"></script>
    <script src="d_newdhr/js/main.js"></script>
    <script src="d_newdhr/js/common.js"></script>

    <script src="../js/jquery.blockui.js"></script>
    <script src="../js/scripts.js"></script>
    <script>
        jQuery(document).ready(function () {
            App.initLogin();
        });
    </script>

    <style>
        #chkRememberMe {
            position: relative;
    top: 3px;
    margin-left:3px;
        }
        #forget-password {
    font-size: 12px;
    color: #000;
}
        .creat-an-account > a {
            background: #ff6b6b none repeat scroll 0 0;
        }

        #login_btn {
            background-color: #7b9b13!important;
        }
        .alert-danger {
        float:left;
        }
        .contact-sec {
            
        }
        .account-header-link > li > a.btns.sky-skin.lrg-radius {
            float: left;
    padding: 10px 23px;
    margin-top: 12px;
    color: #fff;
    font-weight: 900 !important;
        }
        .account-top-bar {
            /*background: #333;*/
        }
    </style>
    <!-- END JAVASCRIPTS -->
</body>
<!-- END BODY -->
</html>
