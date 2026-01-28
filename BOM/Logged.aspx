<%@ Page Language="C#" %>
<%@ Import Namespace="System.Data" %>
<%@ Import Namespace="System.Data.SqlClient" %>
<%@ Import Namespace="AdminCurrency" %>
<!DOCTYPE html>

<script runat="server">

</script>

<html xmlns="http://www.w3.org/1999/xhtml">
<html lang="en">
<!--<![endif]-->
<!-- BEGIN HEAD -->
<head>
    <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
    <meta charset="utf-8">
    <meta content="width=device-width, initial-scale=1.0" name="viewport">
    <meta content="" name="description">
    <meta content="" name="author">
    <title>Login page</title>
    <script runat="server">
     
    DataUtility objDUT = new DataUtility();
    SqlConnection con = new SqlConnection(ConfigurationManager.AppSettings["ConnectionString"].ToString());
    SqlDataReader sdr = null;
    SqlCommand cmd = new SqlCommand();
    string Query = string.Empty , loginid = string.Empty, cPass=string.Empty;
    DataTable dt = null;
    protected void Page_Load(object sender, EventArgs e)
    {
        txtpassword.Focus();
        if (!Page.IsPostBack)
        {
            txtpassword.Attributes.Add("onKeyPress", "doClick('" + btn_submit.ClientID + "',event)");
        }
        msg.Visible = false;
        try
        {
            if (Request.Cookies["Userregnocook"].Value == null || Request.Cookies["Userregnocook"].Value == "" || Request.Cookies["Userregnocook"].Value.Trim().Length <= 0 || Request.Cookies["Userregnocook"].Value == "")
            {
                Response.Redirect("~/BOM/Login.aspx");
            }

            dt = objDUT.GetDataTable("Select loginid , isnull(profileimage ,'mImage/profile-pic.jpg') as 'profileimage', Emailid , isnull(fname ,'') +' '+isnull(lname , '') as 'name' from Member_master where regno=" + Request.Cookies["Userregnocook"].Value);
            if (dt.Rows.Count > 0)
            {
                lblfullname.Text = dt.Rows[0]["Name"].ToString();
                lblemail.Text = dt.Rows[0]["Emailid"].ToString();
                lblfullnameNot.Text = dt.Rows[0]["Name"].ToString();
                loginid = dt.Rows[0]["loginid"].ToString();
                ProfileImg.Src = "../" + dt.Rows[0]["profileimage"].ToString();
           
            }
            else
            {
                Response.Redirect(Request.QueryString["redirectUrl"], false);
            }
            dt.Dispose();
        }
        catch (Exception excep)
        {
            Response.Cookies["Userregnocook"].Value = null;
            Response.Redirect("~/BOM/Login.aspx", false);
        }
    }
    protected void btn_ServerClick(object sender, EventArgs e)
    {
        Check_login(loginid, txtpassword.Text.Trim());
    }
    protected void btn_ServerClickNotNow(object sender, EventArgs e)
    {
        Response.Cookies["Userregnocook"].Value = null;
        Response.Redirect("~/BOM/Login.aspx", false);
    }
    
    protected void Check_login(string U, string P)
    {
        try
        {
            Query = "Select Regno , Password, loginid ,memcode ,epassword ,lastlogin ,Rlevel  From member_Login  where loginid=@loginid and Password=@password ";
            cmd = new SqlCommand();
            cmd.Connection = con;
            cmd.CommandText = Query;
            cmd.Parameters.AddWithValue("@loginid", U);
            cmd.Parameters.AddWithValue("@password", P);
            con.Open();
            sdr = cmd.ExecuteReader();
            if (sdr.HasRows)
            {
                while (sdr.Read())
                {
                    MemberUser member = new MemberUser();
                    Session["RLevel"] = sdr["Rlevel"].ToString();
                    Session["MaxReg"] = sdr["Regno"].ToString();
                    Session["Mloginid"] = sdr["loginid"].ToString();
                    Session["lastlogin"] = sdr["lastlogin"].ToString();
					cPass = sdr["Password"].ToString();
                    member.Regno = Convert.ToInt64(Session["MaxReg"].ToString());
                    member.UserName = Session["Mloginid"].ToString();
                    Session["member"] = member;
                    HttpContext.Current.Session["sa"] = Session["MaxReg"];

                }
				if(cPass==P)
				{
                     string currency_masID = Convert.ToInt32(objDUT.GetScalar("Select Default_Value from Company_settings where comid=32")).ToString();
                    string CountryID = Convert.ToInt32(objDUT.GetScalar("Select Default_Value from Company_settings where comid=31")).ToString();
                    Session["CurrencySymbol"] = AdminCurrencySettings.GetSymbol(currency_masID);
                    Session["CurrencyCode"] = AdminCurrencySettings.GetCurrencyCode(currency_masID);
                    Session["CurrencyRate"] = AdminCurrencySettings.GetRate(CountryID);
                    HttpContext.Current.Session.Add("CurrencySymbol_Context", Session["CurrencySymbol"]);
                    HttpContext.Current.Session.Add("CurrencyRate_Context", Session["CurrencyRate"]);



					string str = "update member_login set lastlogin = getdate() where loginid='" + U + "'";

					//-------- Get Company details
					int res = objDUT.ExecuteSql(str);
					string redirectUrl = Request.QueryString["redirectUrl"];
					if (string.IsNullOrEmpty(redirectUrl))
					{
						FormsAuthentication.SetAuthCookie(U, false);
						Response.Redirect("~/BOM/Default.aspx", false);
					}
					else
					{

						Response.Redirect(redirectUrl, false);

					}
				}	
				else
				{
					msg.Visible = true;
					msg.InnerHtml = "<button data-dismiss='alert' class='close'>×</button><Strong> Sorry </strong> , Wrong User Name or Password  Please Try Again !!";
				}
            }
            else
            {
                msg.Visible = true;
                msg.InnerHtml = "<button data-dismiss='alert' class='close'>×</button><Strong> Sorry </strong> , Wrong User Name or Password  Please Try Again !!";
            }

        }
        catch (Exception ex)
        {
            msg.Visible = true;
            msg.InnerHtml = "<button data-dismiss='alert' class='close'>×</button><Strong> Network  </strong> ," + ex.Message;
        }
        finally
        {
            sdr.Close();
            sdr.Dispose();
            con.Close();
            con.Dispose();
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
    <head runat="server">
        <title></title>
        <%--Specific page Link Start --%>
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
        <%--Specific page Link End --%>
    </head>
    <body id="lock-body" class="vertical-layout vertical-menu-modern 1-column  bg-full-screen-image menu-expanded blank-page blank-page">
        <form id="form1" runat="server">
        <asp:ScriptManager runat="server">
        </asp:ScriptManager>
       
        <asp:UpdatePanel ID="UpdatePanel1" runat="server">
            <contenttemplate>
  







<div class="app-content contenta">
  <div class="content-wrapper">
    <div class="content-header row"> </div>
    <div class="content-body">
      <section class="flexbox-container">
        <div class="col-12 d-flex align-items-center justify-content-center">
          <div class="col-sm-4 col-10 box-shadow-2 p-0">
            <div class="card border-grey border-lighten-3 pt-1 pr-4 pl-4 pb-4 m-0">
              <div class="card-header border-0">
                <div class="card-title text-center"> <img src="../image/logo.png" alt="branding logo" style="width:135px;"> </div>
                <h6 class="card-subtitle line-on-side text-muted text-center font-small-3 pt-2"><span>Locked</span></h6>
              </div>
              <div class="card-content">
                <div class="card-body">



  <!-- BEGIN LOCK -->
  <div id="lock">
    <!-- BEGIN LOCK FORM -->

      <div class="lock-avatar-row">
          <div class="lock-round">
              <img src="../mImage/profile-pic.jpg" runat="server" id="ProfileImg" alt="Profile Image Not Set" />              
          </div>
      </div>
      <div class="control-wrap lock-identity">
          <h3>
              <asp:Label ID="lblfullname" runat="server"></asp:Label>
          </h3>
          <span>
          <asp:Label ID="lblemail" runat="server"></asp:Label>
          </span>
          <div class="lock-form-row">
              <div class="input-append div-d-password">
                  <asp:TextBox ID="txtpassword" runat="server" class="form-control" placeholder="Password" TextMode="Password"></asp:TextBox>
                  <button id="btn_submit" runat="server" class="btn btn-info  " onserverclick="btn_ServerClick" type="button">
                      <i class=" icon-arrow-right"></i>
                  </button>
                  <div style="height:10px;">
                      <asp:UpdateProgress ID="UpdateProgress1" runat="server" AssociatedUpdatePanelID="UpdatePanel1" DisplayAfter="100">
                          <ProgressTemplate>
                              <img src="../img/loading.gif" />
                          </ProgressTemplate>
                      </asp:UpdateProgress>
                  </div>
              </div>
              <div class="relogin">
                   <div id="msg" runat="server" class="alert alert-danger " visible="false">
              </div>
                  <a runat="server" href="#" onserverclick="btn_ServerClickNotNow">Not
                  <asp:Label ID="lblfullnameNot" runat="server"></asp:Label>
                  ?</a>
              </div>
             
          </div>
      </div>

    
    <!-- END LOCK FORM -->        
    
  </div>
  <!-- END LOCK -->

 </div>

              </div>
            </div>
          </div>
        </div>
      </section>
    </div>
  </div>
</div>
















    </contenttemplate>
        </asp:UpdatePanel>
        <!-- BEGIN COPYRIGHT -->
        <%--  <div id="login-copyright">
          2014 &copy; <a href="http://www.alpssoftech.com" target="_blank" >ALPS Softech</a>
  </div>--%>
        <!-- END COPYRIGHT -->
        <!-- BEGIN JAVASCRIPTS -->
       <script src="../assets/bootstrap/js/bootstrap.min.js"></script>
    <script src="../js/jquery.blockui.js"></script>
    <script src="../js/scripts.js"></script>
        <script>
            jQuery(document).ready(function () {
                App.initLOCK();
            });
        </script>

            <style>

                .lock-round img {    width: 150px;
    height: 150px;
    border-radius: 100px;
    border: 5px solid #025eae;
    margin: 5px 0 15px 0;
}
                .alert-danger {
                float:left;
                }
                .div-d-password {
                
                }
                .div-d-password input{
                    width:80%;
                        height: 40px;
                    float:left;
                    border-radius: 4px 0px 0px 4px;
                }
                .div-d-password button{
                width:20%;
                float:left;
                    width: 20%;
    float: left;
    border-radius: 0px 4px 4px 0px;
                }
               .relogin a span {
    color: #f21e1e;
}

.relogin a {
    font-size: 12px;
}
.relogin {
    width: 100%;
    float: left;
    margin-top: 16px;
}
            </style>

        <!-- END JAVASCRIPTS -->
        <!-- END BODY -->
        <asp:UpdatePanel runat="server">
        </asp:UpdatePanel>
        </form>
    </body>
</html>