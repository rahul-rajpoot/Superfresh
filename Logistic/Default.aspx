<%@ Page Language="C#" AutoEventWireup="true" CodeFile="Default.aspx.cs" Inherits="Admin_Default" %>

<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">

<html xmlns="http://www.w3.org/1999/xhtml">
 <head id="Head1" runat="server">
    <title>Login page : Welcome To The Healthius Lifesciences</title>             
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <script type="application/x-javascript"> addEventListener("load", function() { setTimeout(hideURLbar, 0); }, false); function hideURLbar(){ window.scrollTo(0,1); } </script>
    <meta name="keywords" content="" />
    <link href='http://fonts.googleapis.com/css?family=Open+Sans:700,300,600,400' rel='stylesheet'
        type='text/css'>
    <link href="../css/style-login.css" rel='stylesheet' type='text/css' />
    <style type="text/css">
        #ddMSP
        {
            width: 218px ;
        }
    </style>
</head>
<body>
   <div style="background: rgba(255, 255, 255, 0.6);
    min-height: 700px;">
    <form id="form1" runat="server">
    <h1>
        <img src="../images/logo.PNG" style="width: 262px;">
    </h1>
    <div class="newsletter-message" style="background: #333594;">
        <h2>
            &nbsp;Login For : <select  id="ddStoreType" runat="server"
                tabindex="1" 
                style="font-size: 14px; height: 25px; width:160px; border-radius: 4px; color: Black; font-weight: 700;"  >
            <%-- <option value="-1">Store Type</option>--%>
                <option value="103">Logistics</option>
                
            </select>
        </h2>
        <p class="newsl-letter">
            Enter your username and password here.</p>
        <%-- <form>--%>
        <input id="UserName" runat="server" type="text" class="text" placeholder="Username"
            required="" />
        <input id="Password" runat="server" type="password" class="password" placeholder="Password"
            required="" />
        <div class="button-bottom">
            <div class="check-box">
                <asp:Label ID="FailureText" runat="server" EnableViewState="False" ForeColor="Red"></asp:Label><br />
                <input type="checkbox">
                <p class="news">
                    Remember Me</p>
            </div>
            <div class="button">
                <span class="tick"></span>
                <%--<input type="submit" class="login-button" value="Sign In" />--%>
                <asp:Button ID="btnsubmit" runat="server" Text="Sign In" CssClass="login-button"
                    OnClick="btnsubmit_Click" />
            </div>
            <div class="clear">
            </div>
        </div>
        <%--  </form>--%>
        <div class="newsletter-image">
            <img src="../img/responsive.png" alt="" />
        </div>
    </div>
    <div class="copy-right">
        <p>
            © 2017 Welcome To The Healthius Lifesciences.
        </p>
    </div>
    </form>
    </div>
</body>
</html>
