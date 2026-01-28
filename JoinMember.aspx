<%@ Page Language="C#" AutoEventWireup="true" CodeFile="JoinMember.aspx.cs" Inherits="newJoinMember" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title></title>
    <meta name="viewport" content="width=device-width, initial-scale=1"/>
    <link href="https://fonts.googleapis.com/css?family=Open+Sans:300,300i,400,400i,600,600i,700,700i%7CQuicksand:300,400,500,700" rel="stylesheet"/>
    <!-- BEGIN VENDOR CSS-->
    <link rel="stylesheet" type="text/css" href="BOM/d_newcss/css/vendors.css"/>
    <link rel="stylesheet" type="text/css" href="BOM/d_newcss/vendors/css/weather-icons/climacons.min.css"/>
    <link rel="stylesheet" type="text/css" href="BOM/d_newcss/fonts/meteocons/style.css"/>
    <link rel="stylesheet" type="text/css" href="BOM/d_newcss/fonts/font/css/all.css"/>
    <link rel="stylesheet" type="text/css" href="BOM/d_newcss/vendors/css/charts/morris.css"/>
    <link rel="stylesheet" type="text/css" href="BOM/d_newcss/vendors/css/charts/chartist.css"/>
    <link rel="stylesheet" type="text/css" href="BOM/d_newcss/vendors/css/charts/chartist-plugin-tooltip.css"/>
    <!-- END VENDOR CSS-->
    <!-- BEGIN MODERN CSS-->
    <link rel="stylesheet" type="text/css" href="BOM/d_newcss/css/app.css"/>
    <!-- END MODERN CSS-->
    <!-- BEGIN Page Level CSS-->
    <link rel="stylesheet" type="text/css" href="BOM/d_newcss/css/core/menu/menu-types/vertical-menu-modern.css"/>
    <link rel="stylesheet" type="text/css" href="BOM/d_newcss/css/core/colors/palette-gradient.css"/>
    <link rel="stylesheet" type="text/css" href="BOM/d_newcss/fonts/simple-line-icons/style.css"/>
    <link rel="stylesheet" type="text/css" href="BOM/d_newcss/fonts/line-awesome/css/line-awesome.css"/>
    <link rel="stylesheet" type="text/css" href="BOM/d_newcss/css/core/colors/palette-gradient.css"/>
    <link rel="stylesheet" type="text/css" href="BOM/d_newcss/css/pages/timeline.css"/>
    <link rel="stylesheet" type="text/css" href="BOM/d_newcss/css/pages/dashboard-ecommerce.css"/>
    <!-- END Page Level CSS-->
    <!-- BEGIN Custom CSS-->
    <link rel="stylesheet" type="text/css" href="BOM/d_newcss/css/style.css"/>
    <!-- END Custom CSS-->
    <!----JQUERY------->
    <script src="js/jquery-1.8.2.min.js"></script>


    <style>
        /*Form wizard*/

        .form-wizard .progress {
            margin-bottom: 30px;
        }

        .form-wizard .steps {
            padding: 10px 0;
            margin-bottom: 15px;
        }

        .form-wizard .steps .navbar-inner {
                background-color: #fff !important;
                background-image: none !important;
                filter: none !important;
                border: 0px;
                box-shadow: none !important;
            }

        .form-wizard .steps .navbar-inner li a {
                    background-color: #3c81df !important;
                    background-image: none !important;
                    filter: none !important;
                    border: 0px;
                    box-shadow: none !important;
                    border-radius: 30px;
                    -moz-border-radius: 30px;
                    -webkit-border-radius: 30px;
                }

        .navbar .nav > .active > a, .navbar .nav > .active > a:hover, .navbar .nav > .active > a:focus {
            color: #f9f9f9;
        }

        .form-wizard .step:hover {
            text-decoration: none;
        }

        .form-wizard .step:hover .navbar-inner li a {
                color: #f9f9f9;
            }

        .form-wizard .step .number {
            background-color: #ccc;
            display: inline-block;
            font-size: 16px;
            font-weight: 300;
            padding: 12px 25px !important;
            margin-right: 10px;
            -webkit-border-radius: 30px 0 0 30px !important;
            -moz-border-radius: 30px 0 0 30px !important;
            border-radius: 30px 0 0 30px !important;
        }

        .form-wizard .navbar .nav > li > a {
            padding: 17px 58% 16px 0px;
            margin: 0 5%;
        }

        .form-wizard .step .desc {
            display: inline-block;
            font-size: 14px;
            font-weight: 300;
            color: #ccc;
        }

        .form-wizard .active .step .number {
            background-color: #A5D16C;
            color: #fff;
        }

        .form-wizard .active .step .desc {
            font-weight: 400;
            color: #fff;
        }

        .form-wizard .step i {
            display: none;
        }

        .form-wizard .done .step .number {
            background-color: #39C0CD;
            color: #fff;
        }

        .form-wizard .done .step .desc {
            font-weight: 400;
        }

        .form-wizard .done .step i {
            font-size: 12px;
            font-weight: normal;
            color: #999;
            display: inline-block;
        }

        .form-wizard .tab-pane h4 {
            margin-bottom: 20px !important;
        }

        .form-wizard .tab-pane .chzn-container {
            position: absolute !important;
        }
    </style>


    <script>
        <%--//________________________________________________ Document ready _________________________________--%>

        jQuery(document).ready(function () {
            if ($("#tab1").hasClass("tab-pane active")) {

            }
        });
        function ClientValidate() {
            var Sponsor_username = $("#<%= txt_sponsor_username.ClientID%>").val();
            var Evoucher_no = $("#<%= txt_evoucherno.ClientID%>").val();
           // var parent_username = $("#<%= txtplaceid.ClientID%>").val();
            if (Sponsor_username.length <= 0) {
                $('#errorDiv_Step1').html("<button data-dismiss='alert' class='close'>×</button> <Strong>Required, </strong>" + '<%=  MSG.Show("Fill_SponserName") %>' + "");
             $('#errorDiv_Step1').addClass("alert alert-error");
             $('#errorDiv_Step1').show();
             return false;
            }
            if ($("#span_id").hasClass("input-error")) {
                $('#errorDiv_Step1').html(" <button data-dismiss='alert' class='close'>×</button> <strong>Sorry, </strong> " + '<%=  MSG.Show("Valid_Sponser") %>' + "");
                $('#errorDiv_Step1').removeClass().addClass("alert alert-error");
                $('#errorDiv_Step1').show();
                return false;
            }
            /*if (parent_username.length <= 0) {
                $('#errorDiv_Step1').html("<button data-dismiss='alert' class='close'>×</button> <Strong>Required, Enter parent username</strong>");
                $('#errorDiv_Step1').addClass("alert alert-error");
                $('#errorDiv_Step1').show();
                return false;
            }
            if ($("#parent_id").hasClass("input-error")) {
                $('#errorDiv_Step1').html(" <button data-dismiss='alert' class='close'>×</button> <strong>Sorry, Enter valid parent username</strong>");
                $('#errorDiv_Step1').removeClass().addClass("alert alert-error");
                $('#errorDiv_Step1').show();
                return false;
            }
            */
            if ($("#span_id_Epin_Code").hasClass("input-error")) {
                $('#errorDiv_Step1').html(" <button data-dismiss='alert' class='close'>×</button> <strong>Sorry, </strong>" + '<%=  MSG.Show("Sponser_EvocherCode") %>' + " ");
                $('#errorDiv_Step1').removeClass().addClass("alert alert-error");
                $('#errorDiv_Step1').show();
                return false;
            }
            else {
                return true;
            }


            $('#errorDiv_Step1').html("");
            $('#errorDiv_Step1').removeClass();
        }
    </script>
    <script>

        //________________________________________________ Check Username Availbility _________________________________

        function CheckusernameaAvailbilty() {
            var loginid = document.getElementById("txt_sponsor_username").value;
            $.ajax({
                type: "POST",
                url: "BOA/getdata.asmx/Checkusername_NEW",
                data: "{ username:'" + loginid + "' }",
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                success: Successfun1,
                error: function (xhr, status, error) {
                }
            });
        }
        function Successfun1(Result) {
            debugger;
            var jsonData = Result.d;

            if (Result.d == "false") {

                $('#div_border').removeClass().addClass("control-group error");

                $('#span_id').removeClass("input-warning tooltips input-success tooltips").addClass("input-error tooltips");

                $('#icon_id').removeClass("icon-warning-sign icon-ok").addClass("icon-exclamation-sign");

                $("#<%= LBLSPONSORNAME.ClientID%>").val('Not Found');

                return false;
            }
            else {
                $('#div_border').removeClass().addClass("control-group success");
                $('#span_id').removeClass("input-error tooltips input-warning tooltips").addClass("input-success tooltips");
                $('#icon_id').removeClass("icon-warning-sign icon-exclamation-sign").addClass("icon-ok");
                $("#<%= LBLSPONSORNAME.ClientID%>").val(jsonData);
                validatePlace();
            return false;
        }

        }

        function validatePlace() {
            var loginid = document.getElementById("txt_sponsor_username").value;
            $.ajax({
                type: "POST",
                url: "BOA/getdata.asmx/Checkusername_Place",
                data: "{ username:'" + loginid + "' }",
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                success: SuccessP,
                error: function (xhr, status, error) {
                }
            });
        }
        function SuccessP(Result) {
            debugger;
            var jsonData = Result.d;
            if (Result.d == "false") {

                $("#<%= txtParentName.ClientID%>").val($("#<%= LBLSPONSORNAME.ClientID%>").val());
                $("#<%= txtplaceid.ClientID%>").val($("#<%= txt_sponsor_username.ClientID%>").val());
                $("#<%=txtParentName.ClientID%>").attr("disabled", "disabled");
                $("#<%=txtplaceid.ClientID%>").attr("disabled", "disabled");
                return false;
            }
            else {
                $("#<%= txtParentName.ClientID%>").val($("#<%= LBLSPONSORNAME.ClientID%>").val());
                $("#<%= txtplaceid.ClientID%>").val($("#<%= txt_sponsor_username.ClientID%>").val());
                $("#<%=txtParentName.ClientID%>").removeAttr("disabled");
                $("#<%=txtplaceid.ClientID%>").removeAttr("disabled");                
                return false;
            }

        }



    </script>

    <script>

        //________________________________________________ Check Placement Availbility _________________________________
        function CheckplacementAvailbilty() {
            var loginid = document.getElementById("txtplaceid").value;
            $.ajax({
                type: "POST",
                url: "BOA/getdata.asmx/placement",
                data: "{ username:'" + loginid + "' }",
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                success: Successfun,
                error: function (xhr, status, error) {
                }
            });
        }
        function Successfun(Result) {
            var jsonData = Result.d;
            if (Result.d == "false") {
                $('#div_border').removeClass().addClass("control-group error");
                $('#parent_id').removeClass("input-warning tooltips input-success tooltips").addClass("input-error tooltips");
                $('#icon_pid').removeClass("icon-warning-sign icon-ok").addClass("icon-exclamation-sign");
                $("#<%= txtParentName.ClientID%>").val("Not Found");
                return false; }
            else {
                $('#div_border').removeClass().addClass("control-group success");
                $('#parent_id').removeClass("input-error tooltips input-warning tooltips").addClass("input-success tooltips");
                $('#icon_pid').removeClass("icon-warning-sign icon-exclamation-sign").addClass("icon-ok");
                $("#<%= txtParentName.ClientID%>").val(jsonData);
                return false;
            }

        }
    </script>
    <script>
        //________________________________________________ Check Epin  Availbility _________________________________
       function EpinValidate() {
           var epinnumber = document.getElementById("txt_evoucherno").value;
           $.ajax({
                type: "POST",
                url: "BOM/Getdata_member.asmx/CheckEpinNumber",
                data: "{ epinnumber:'" + epinnumber + "' }",
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                success: EpinnumberSuccess,
                error: function (xhr, status, error) {
                }
            });
        }
       function EpinnumberSuccess(Result) {
            var jsonData = Result.d;
            switch (Result.d) {
                case "true":
                    $('#div_border_Epin').removeClass().addClass("control-group success");
                    $('#span_id_Epin').removeClass("input-error tooltips input-warning tooltips").addClass("input-success tooltips");
                    $('#icon_id_Epin').removeClass("icon-warning-sign icon-exclamation-sign").addClass("icon-ok");
                    return false;
                    break;
                case "false":
                    $('#div_border_Epin').removeClass().addClass("control-group error");
                    $('#span_id_Epin').removeClass("input-warning tooltips input-success tooltips").addClass("input-error tooltips");
                    $('#icon_id_Epin').removeClass("icon-warning-sign icon-ok").addClass("icon-exclamation-sign");
                    return false;
                    break;
            }
        }
        //________________________________________________ Check Epin Code  Availbility _________________________________
       function EpincodeValidate() {
            var epincode = document.getElementById("txt_evouchercode").value;
            var epinnumber = document.getElementById("txt_evoucherno").value;
            $.ajax({
                type: "POST",
                url: "BOM/Getdata_member.asmx/CheckEpinCode",
                data: "{ epinCode:'" + epincode + "' ,  epinnumber:'" + epinnumber + "'}",
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                success: EpinCodeSuccess,
                error: function (xhr, status, error) {
                }
            });
        }
       function EpinCodeSuccess(Result) {
            var jsonData = Result.d;
            switch (Result.d) {
                case "true":
                    $('#div_border_Epin_Code').removeClass().addClass("control-group success");
                    $('#span_id_Epin_Code').removeClass("input-error tooltips input-warning tooltips").addClass("input-success tooltips");
                    $('#icon_id_Epin_Code').removeClass("icon-warning-sign icon-exclamation-sign").addClass("icon-ok");
                    return false;
                    break;
                case "false":
                    $('#div_border_Epin_Code').removeClass().addClass("control-group error");
                    $('#span_id_Epin_Code').removeClass("input-warning tooltips input-success tooltips").addClass("input-error tooltips");
                    $('#icon_id_Epin_Code').removeClass("icon-warning-sign icon-ok").addClass("icon-exclamation-sign");
                    return false;
                    break;
            }
        }
    </script>
    <style>
div#header {
		   background: #fff;
		   box-shadow: 1px 0px 17px #000;
        }

        ul.nav.pull-right.top-menu {
            margin-top: 5px;
        }

            ul.nav.pull-right.top-menu li {
            }

                ul.nav.pull-right.top-menu li a {
                }

        .form-wizard .navbar .nav > li {
            width: 33%;
        }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <asp:ScriptManager ID="ScriptManager1" runat="server"></asp:ScriptManager>

        <div id="header" class="navbar navbar-inverse navbar-fixed-top">
            <!-- BEGIN TOP NAVIGATION BAR -->
            <div class="navbar-inner w-100">
                <div class="container-fluid">
                    <!-- BEGIN LOGO -->
                    <a class="brand" width="37" href="#">
                         <img src="images/logo.png" height="56" alt="" />
                    </a>
                    <!-- END LOGO -->
                    <!-- BEGIN RESPONSIVE MENU TOGGLER -->
                    <ul class="nav pull-right top-menu">
                        <li class=" mtop7 hidden-phone"><a class="btn btn-success btn-min-width btn-glow mr-1" data-placement="bottom" data-toggle="tooltip" href="index.aspx" data-original-title="Go Back To Home"><i class="icon-home"></i></a></li>
                        <li class="mtop7 hidden-phone"><a href="bom/login.aspx" id="ctl00_addnew" class="btn btn-danger btn-min-width " data-placement="bottom" target="_blank" data-toggle="tooltip" data-original-title="Already a Member">
                            <i class="icon-lock"></i></a></li>
                        <!-- BEGIN USER LOGIN DROPDOWN -->

                        <!-- END USER LOGIN DROPDOWN -->
                    </ul>
                    <!-- END RESPONSIVE MENU TOGGLER -->
                    <!-- END  NOTIFICATION -->
                    <div class="top-nav ">
                        <!-- END TOP NAVIGATION MENU -->
                    </div>
                </div>

            </div>

            <!-- END TOP NAVIGATION BAR -->
        </div>

        <div class="app-content content">
            <div class="content-wrapper">
                <div class="content-header row">
                    <div class="content-header-left col-md-12 col-12 mb-2 breadcrumb-new">
                        <h3 class="content-header-title mb-0 d-inline-block">Distributor Registration - Step 1 of 3</h3>
                        <div class="row breadcrumbs-top d-inline-block">
                            <div class="breadcrumb-wrapper col-12">
                                <ol class="breadcrumb">
                                    <li class="breadcrumb-item"><a href="index.aspx">Home</a>
                                    </li>
                                    <li class="breadcrumb-item active">Sponsor Details</li>
                                </ol>
                            </div>
                        </div>
                    </div>

                </div>

                <div class="content-header row"></div>
                <div class="content-body">
                    <!-- eCommerce statistic -->
                    <!-- Basic Horizontal Timeline -->
                    <div class="row match-height">
                        <div class="col-xl-12 col-lg-12">
                            <div class="card">
                                <div class="card-content collpase show">
                                    <div class="card-body card-bodyother">
                                        <%--<asp:UpdatePanel ID="UpdatePanel1" runat="server">
                                            <ContentTemplate>--%>
                                                <div class="row-fluid">
                                                    <div class="span12">
                                                        <div class="widget box blue" id="form_wizard_1">
                                                            <div class="row justify-content-md-center">
                                                                <div action="#" class="form-horizontal w-100">
                                                                    <div class="form-wizard w-100">
                                                                        <div class="navbar steps">
                                                                            <div class="navbar-inner  w-100">
                                                                                <ul class="row-fluid nav nav-pills  w-100">
                                                                                    <li class="span4 active"><a href="#tab1" data-toggle="tab" class="step active"><span class="number">1</span> <span class="desc"><i class="icon-ok"></i>Step 1</span> </a></li>
                                                                                    <li class="span4"><a href="#tab2" data-toggle="tab" class="step"><span class="number">2</span> <span class="desc"><i class="icon-ok"></i>Step 2</span> </a></li>
                                                                                    <li class="span4"><a href="#tab4" data-toggle="tab" class="step"><span class="number">3</span> <span class="desc"><i class="icon-ok"></i>Final Step</span> </a></li>
                                                                                </ul>
                                                                            </div>
                                                                        </div>
                                                                        <div id="bar" class="progress progress-striped">
                                                                            <div class="bar" style="width: 25%;">
                                                                            </div>
                                                                        </div>
                                                                   </div>
                                                            </div>
                                                        </div>
                                                    </div>
                                                </div>
                                            <%--</ContentTemplate>
                                        </asp:UpdatePanel>--%>
                                    </div>
                                </div>
                            </div>
                        </div>

                    </div>

                         <div class="col-xl-12 col-lg-12">
                            <div class="card">
                                <div class="card-content collpase show">
                                    <div class="card-body card-bodyother">
                                        <%--<asp:UpdatePanel ID="UpdatePanel1" runat="server">
                                            <ContentTemplate>--%>
                                                <div class="row-fluid">
                                                    <div class="span12">
                                                        <div class="widget box blue" id="form_wizard_1">
                                                            <div class="row justify-content-md-center">

                                                                <div action="#" class="form-horizontal w-100">
                                                                    <div class="form-wizard w-100">
                                                                        <div class="col-sm-12">
                                                                            <div class="tab-content">
                                                                                                     <div id="errorDiv_Step1">
                                                                                </div>
                                                                                <div id="errorDiv" runat="server" class="alert alert-error" visible="false">
                                                                                    <button data-dismiss='alert' class='close'>
                                                                                        ×</button>
                                                                                    <asp:Literal ID="LtrMsg" runat="server"></asp:Literal>
                                                                                </div>
                                                                                <div id="div_error" runat="server">
                                                                                </div>

                                                                                </div>
                                                                            </div>

                                                                        <div class="col-sm-4">
                                                                            <div class="tab-content">
                                                           
                                                                                <div class="tab-pane active" id="tab1">
                                                                                    <div class="form-body">
                                                                                        <h3>Sponsor Details</h3>
                                                                                        <div id="div_noSP" class="form-group mb-2 hidden">
                                                                                            <label>
                                                                                                Sponsor:</label>
                                                                                            <asp:DropDownList ID="ddlnoSP" runat="server" CssClass="form-control" AutoPostBack="True" OnSelectedIndexChanged="ddlnoSP_SelectedIndexChanged">
                                                                                                <asp:ListItem Value="0" Selected="True">I have sponsor</asp:ListItem>
                                                                                                <asp:ListItem Value="1">I don't have sponsor</asp:ListItem>
                                                                                            </asp:DropDownList>
                                                                                        </div>
                                                                                        <div id="div_border" class="form-group mb-2">
                                                                                            <!--Border Color-->
                                                                                            <label>
                                                                                                Sponsor Username</label>
                                                                                            <!--Icon put within Textbox-->
                                                                                            <asp:TextBox ID="txt_sponsor_username" onkeyup="CheckusernameaAvailbilty();" CssClass="form-control"
                                                                                                runat="server" data-placement="right" data-original-title="Enter Sponsor username"></asp:TextBox>
                                                                                            <span id="span_id" data-original-title="Please enter Valid Sponsor username">
                                                                                                <!--Tooltip-->
                                                                                                <i id="icon_id"></i>
                                                                                                <!--Icon-->
                                                                                            </span>
                                                                                        </div>
                                                                                        <div id="div1" class="form-group mb-2">
                                                                                            <label>
                                                                                                Sponsor Name
                                                                                            </label>
                                                                                            <asp:TextBox ID="LBLSPONSORNAME" Enabled="false" CssClass="form-control" runat="server"></asp:TextBox>
                                                                                            <span id="parent_id" data-original-title="Please enter valid parent username">
                                                                                                <!--Tooltip-->
                                                                                                <i id="icon_pid"></i>
                                                                                                <!--Icon-->
                                                                                            </span>
                                                                                        </div>

                                                                                        <div id="div21" class="form-group mb-2 hidden" style="display:none">
                                                                                            <label>
                                                                                                Parent Username
                                                                                            </label>
                                                                                            <asp:TextBox ID="txtplaceid" onkeyup="CheckplacementAvailbilty();" CssClass="form-control" runat="server"></asp:TextBox>
                                                                                        </div>
                                                                                        <div id="div31" class="form-group mb-2 hidden" style="display:none">
                                                                                            <label>
                                                                                                Parent Name
                                                                                            </label>
                                                                                            <asp:TextBox ID="txtParentName" Enabled="false" CssClass="form-control" runat="server"></asp:TextBox>
                                                                                        </div>


                                                                                        <div id="div11" class="form-group mb-2 hidden" style="display: none">
                                                                                            <label>
																								Placement On
                                                                                            </label>
																							
																							
																							     <asp:DropDownList ID="ddlpside" runat="server" CssClass="form-control">
                                                                                                <asp:ListItem  Value="-1">Select Side</asp:ListItem>
                                                                                                <asp:ListItem Value="0" Selected="True">Left</asp:ListItem>
                                                                                                <asp:ListItem Value="1">Right</asp:ListItem>
                                                                                            </asp:DropDownList>

                                                                                        </div>

                                                                                        <div id="div_border_Epin_Code" class="form-group mb-2 hidden" style="display: none">
                                                                                            <!--Border Color-->
                                                                                            <label>
                                                                                                Activation Code</label>
                                                                                            <!--Icon put within Textbox-->
                                                                                            <asp:TextBox ID="txt_evouchercode" onkeyup="EpincodeValidate();" CssClass="span4 tooltips"
                                                                                                runat="server" data-placement="right" data-original-title="Enter KYC Epin Code"></asp:TextBox>
                                                                                            <span id="span_id_Epin_Code" data-original-title="please write a valid Epin Code">
                                                                                                <!--Tooltip-->
                                                                                                <i id="icon_id_Epin_Code"></i>
                                                                                                <!--Icon-->
                                                                                            </span>

                                                                                        </div>
                                                                                        <div id="div_border_Epin" class="form-group mb-2 hidden">
                                                                                            <!--Border Color-->
                                                                                            <label>
                                                                                                KYC Pin No.</label>
                                                                                            <!--Icon put within Textbox-->
                                                                                            <asp:TextBox ID="txt_evoucherno" onkeyup="EpinValidate();" CssClass="form-control" Text="0"
                                                                                                runat="server" data-mask="999999999999999" MaxLength="15" data-placement="right" data-original-title="Enter Code"></asp:TextBox>
                                                                                            <span id="span_id_Epin" data-original-title="please write a valid  Code">
                                                                                                <!--Tooltip-->
                                                                                                <i id="icon_id_Epin"></i>
                                                                                                <!--Icon-->
                                                                                            </span>
                                                                                        </div>
                                                                                        
                                                                                </div>
                                                                            </div>
                                                                            <div class="form-actions clearfix ">
                                                                                <br clear="all">
                                                                                <div class="form-horizontal">
                                                                                    <div class="span6">
                                                                                        <button class="btn btn-success" id="Cancel_Button" runat="server" onclick="if(!ClientValidate()) return false;" onserverclick="Submit_Click">
                                                                                            <i class="icon-ok icon-white"></i>Submit</button>
                                                                                        <button class="btn btn-danger" id="Reset_Button" runat="server" onserverclick="Reset_ButtonClick"
                                                                                            type="reset">
                                                                                            <i class="icon-remove icon-white"></i>Reset</button>
                                                                                        <button type="button" id="Submit_Button" class="btn btn-info" onserverclick="Cancel_Click"
                                                                                            runat="server">
                                                                                            <i class="icon-ban-circle icon-white"></i>Cancel     
                                                                                        </button>
                                                                                        <%--<button type="button" id="Submit_Button" class="btn btn-success"  runat="server" onserverclick="Submit_Click" ><i class="icon-ok icon-white"></i> Submit</button>--%>
                                                                                    </div>
                                                                                    <div class="span6 text-left">
                                                                                        <%--<asp:UpdateProgress ID="UpdateProgress1" AssociatedUpdatePanelID="UpdatePanel1" DisplayAfter="5"
                                                                                            runat="server">
                                                                                            <ProgressTemplate>
                                                                                                <img src="assets/pre-loader/Search%20with%20arrow.gif" />
                                                                                            </ProgressTemplate>
                                                                                        </asp:UpdateProgress>--%>
                                                                                    </div>
                                                                                </div>
                                                                            </div>
                                                                            <div id="div_msg" runat="server">
                                                                            </div>
                                                                        </div>
                                                                    </div>
                                                                </div>
                                                            </div>
                                                        </div>
                                                    </div>
                                                </div>
                                            <%--</ContentTemplate>
                                        </asp:UpdatePanel>--%>
                                    </div>
                                </div>
                            </div>
                        </div>

                    </div>
                </div>
            </div>
        </div>

        <footer class="footer footer-static footer-light navbar-border navbar-shadow">
            <p class="clearfix blue-grey lighten-2 text-sm-center mb-0 px-2"><span class="float-md-left d-block d-md-inline-block"><%=DateTime.Now.Year %> &copy; <a class="text-bold-800 grey darken-2" href="" target="_blank"><%=ConfigurationManager.AppSettings["titlebar"] %></a>, All rights reserved. </span></p>
        </footer>

    </form>
	
	<style>
	    @media screen and (min-width: 100px) and (max-width: 768px) {
	        .form-wizard .navbar .nav > li > a {
	            padding: 0px 0px;
	            margin: 0 5%;
	            width: 100%;
	            float: left;
	            margin: 10px 0px;
	        }

	        .form-wizard .navbar .nav > li {
	            width: 100%;
	        }

	        .form-wizard .steps {
	            padding: 10px 0;
	            margin-bottom: 15px;
	            display: none;
	        }
	    }
</style>
</body>
</html>
