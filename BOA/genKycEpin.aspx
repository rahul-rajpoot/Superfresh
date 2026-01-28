<%@ Page Title="" Language="C#" MasterPageFile="~/BOA/adminDynamic.master" AutoEventWireup="true"
    CodeFile="genKycEpin.aspx.cs" Inherits="BOA_genKycEpin" %>

<%@ Register Assembly="AjaxControlToolkit" Namespace="AjaxControlToolkit" TagPrefix="ajax" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="Server">
    <!-- PAGE SPECIFIC SCRIPTS -->
    <link href="../assets/fancybox/source/jquery.fancybox.css" rel="stylesheet" />
    <link rel="stylesheet" type="text/css" href="../assets/gritter/css/jquery.gritter.css" />
    <link rel="stylesheet" type="text/css" href="../assets/uniform/css/uniform.default.css" />
    <link rel="stylesheet" type="text/css" href="../assets/chosen-bootstrap/chosen/chosen.css" />
    <link rel="stylesheet" type="text/css" href="../assets/bootstrap-datepicker/css/datepicker.css" />
    <link rel="stylesheet" href="../assets/data-tables/DT_bootstrap.css" />
    <script type="text/javascript" src="../assets/bootstrap-datepicker/js/bootstrap-datepicker.js"></script>
    <script type="text/javascript" src="../assets/bootstrap-daterangepicker/date.js"></script>
    <script type="text/javascript" src="../assets/bootstrap-daterangepicker/daterangepicker.js"></script>
    <script type="text/javascript" src="../assets/bootstrap-timepicker/js/bootstrap-timepicker.js"></script>
    <!--- PAGE SPECIFIC SCRIPTS ENDS -->
    <script type="text/javascript">
        var CurrencyCode = '<%= Session["A_CurrencyCode"] %>';
        var CurrencyRate = '<%= Session["A_CurrencyRate"] %>';
        var CurrencySymbol = '<%= Session["A_CurrencySymbol"] %>';
        //---------------- Get data-------------------//
        jQuery(document).ready(function () {
            getKit('0');
        });
        function getKit(s) {
            $.ajax({
                type: "POST",
                url: "getData.asmx/GetKit",
                //Pass the "Count" parameter, via JSON object.
                data: "{kid:'" + s + "', kitType:'0'}",
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                success: BuildTable,
                error: function (xhr, status, error) {
                    alert(xhr.statusText);
                }

            });
        }
        function BuildTable(msg) {

            var jsonData = msg.d;

            $("#<%=sel1.ClientID%>").val(jsonData[0].kitCode)

        }



        function getMem() {
            if ($("#<%=txtUserName.ClientID%>").val() == "") {
                $('#errorDiv').html("" + '<%=  MSG.Show("Search_MemberId") %>' + "");
                $('#errorDiv').addClass("alert alert-error");
                $('#errorDiv').show();
                return false;
            }
            else { $('#errorDiv').hide(); }

            $.ajax({
                type: "POST",
                url: "getData.asmx/GetMem",

                //Pass the "Count" parameter, via JSON object.
                data: "{LoginID:'" + $("#<%=txtUserName.ClientID%>").val() + "'}",
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                success: bindDetail,
                error: function (xhr, status, error) {
                    $('#errorDiv').html("" + '<%=  MSG.Show("Invalid_UserId") %>' + "");
                    $('#errorDiv').addClass("alert alert-error");
                    $('#errorDiv').show();
                }

            });
        }
        function bindDetail(msg) {
            var jsonData = msg.d;
            if (jsonData.length > 0) {
                $("#<%=txtName.ClientID%>").val(jsonData[0].fullName);
                //            $("#<%= ddlcountry.ClientID %>").val(jsonData[0].oCountry);          
                $("#<%= ddlstate.ClientID %>").val(jsonData[0].oState);
                $("#<%= ddlcity.ClientID %>").val(jsonData[0].oCity);
                $("#<%=txtAddress.ClientID%>").val(jsonData[0].address);
                $('#errorDiv').hide();
            }
            else {
                $("#<%=txtName.ClientID%>").val("");

                $("#<%=txtAddress.ClientID%>").val("");
                $('#errorDiv').html("" + '<%=  MSG.Show("Invalid_UserId") %>' + "");
                $('#errorDiv').addClass("alert alert-error");
                $('#errorDiv').show();
            }
        }


        function SellEpin() {
            var errorText = '';
            var uLogin = $("#<%=txtUserName.ClientID%>").val();
            var uName = $("#<%=txtName.ClientID%>").val();

            var parm = document.getElementById('<%= ddlcountry.ClientID %>')
            var ucoun = parm.options[parm.selectedIndex].value;

            var parm1 = document.getElementById('<%= ddlcity.ClientID %>')
            var uLoca = parm.options[parm1.selectedIndex].value;

            var parm2 = document.getElementById('<%= ddlstate.ClientID %>')
            var uState = parm.options[parm2.selectedIndex].value;

            var uAdd = $("#<%=txtAddress.ClientID%>").val();
            var kitcode_selected = $("#<%=sel1.ClientID%>").val();
            var noOfEpin = $("#<%=txtNoOfEpin.ClientID%>").val();


            if (uName == "") {

                errorText += "" + '<%=  MSG.Show("Valid_Name") %>' + "<br>";
            }
            if (uLoca == "") {
                errorText += "" + '<%=  MSG.Show("Valid_City") %>' + "<br>";
            }
            if (uState == "") {
                errorText += "" + '<%=  MSG.Show("Valid_State") %>' + "<br>";
            }
            if (uAdd == "") {

                errorText += "" + '<%=  MSG.Show("Valid_Address") %>' + "<br>";
            }

            else {
                $("#<%=hfKitCode.ClientID%>").val(kitcode_selected);
            }

            if (noOfEpin == "") {
                errorText += "" + '<%=  MSG.Show("Valid_Evoucher") %>' + "<br>";
            }

            if (errorText != '') {
                $('html, body').animate({ scrollTop: 0 }, '0.2');
                $('#errorDiv').html(errorText);
                $('#errorDiv').addClass("alert alert-error");
                $('#errorDiv').show();
                return false;
            }
            else {
                $('#errorDiv').hide();
            }

            //   ***************** Save Details In database
            $("#<%= btSubmit.ClientID%>").attr("disabled", "disabled");
            $.ajax({
                type: "POST",
                url: "getData.asmx/genkycepin",
                data: "{sellBy:'1', reqID:'0', LoginID:'" + uLogin + "', Name:'" + uName + "', Location:'" + uLoca + "', State:'" + uState + "', Address:'" + uAdd + "', KCode:'" + kitcode_selected + "', Quantity:'" + noOfEpin + "'}",

                contentType: "application/json; charset=utf-8",
                dataType: "json",
                success: showSuccess,
                error: function (xhr, status, error) {
                    $('html, body').animate({ scrollTop: 0 }, '0.2');
                    $('#errorDiv').html("" + '<%=  MSG.Show("Sold_Epin") %>' + "");
                    $('#errorDiv').addClass("<button data-dismiss='alert' class='close'>×</button> alert alert-success");
                    $('#errorDiv').show();
                }

            });
        }
        function showSuccess(msg) {
            $('html, body').animate({ scrollTop: 0 }, '0.2');
            $('#errorDiv').html("" + '<%=  MSG.Show("Sold_EVoucher") %>' + "");
            $('#errorDiv').removeClass().addClass("<button data-dismiss='alert' class='close'>×</button> alert alert-success");
            $('#errorDiv').show();

            window.location = "generatedKYClist.aspx?id=" + msg.d + "";
        }

        //____________________ Enter only Numeric_______________________

        var specialKeys = new Array();
        specialKeys.push(8); //Backspace
        function IsNumeric(e) {
            var keyCode = e.which ? e.which : e.keyCode
            var ret = ((keyCode >= 48 && keyCode <= 57) || specialKeys.indexOf(keyCode) != -1);
            document.getElementById("span_id_ifsccode").style.display = ret ? "none" : "inline";
            return ret;
        }


    </script>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="Server">
    <div id="main-content">
        <!-- BEGIN PAGE CONTAINER-->
        <div class="container-fluid">
            <!-- BEGIN PAGE HEADER-->
            <div class="row-fluid">
                <div class="span12">
                    <h3 class="page-title">
                        Allot KYC-Pin <small></small>
                    </h3>
                    <ul class="breadcrumb">
                        <li><a href="Default.aspx"><i class="icon-home"></i></a><span class="divider">&nbsp;</span></li>
                        <li><a href="#">KYC Manager</a> <span class="divider">&nbsp;</span></li>
                        <li><a href="sellEpin.aspx">Allot KYC -Pin</a><span class="divider-last">&nbsp;</span></li>
                        <li class="pull-right search-wrap">
                            <form class="hidden-phone" action="MemberSearch.aspx" method="get">
                            <div class="search-input-area">
                                <input id="Quick_member_Serch" class="search-query" type="text" placeholder="Quick Member Search">
                                <i class="icon-search" id="btn_QuickMemberSearch"></i>
                            </div>
                            </form>
                        </li>
                    </ul>
                </div>
            </div>
           <asp:ScriptManager ID="sdwqw" runat="server"></asp:ScriptManager>
            <!-- END PAGE HEADER-->
            <!-- BEGIN PAGE CONTENT-->
            <!-- BEGIN FORM-->
            <!-- USER DETAILS -->
            <div class="row-fluid">
                <div class="span12">
                    <div class="widget">
                        <div class="widget-title">
                            <h4>
                                <i class="icon-user"></i>User Details</h4>
                            <span class="tools"><a href="javascript:;" class="icon-chevron-down"></a></span>
                        </div>
                        <div id="errorDiv">
                        </div>
                        <div id="errorT" runat="server">
                        </div>
                        <div class="widget-body">
                            <div action="#" class="form-horizontal">
                                <div class="span6">
                                    <div class="control-group">
                                        <label class="control-label">
                                            User Name</label>
                                        <div class="controls input-icon">
                                            <div class="input-append">
                                                <input type="text" id="txtUserName" runat="server" class="span8" onkeyup="return getMem();">
                                                <button class="btn" type="button" id="btSearch" runat="server" onclick="return getMem();">
                                                    <i class="icon-search"></i>
                                                </button>
                                            </div>
                                        </div>
                                    </div>
                                    <div class="control-group">
                                        <label class="control-label">
                                            Address</label>
                                        <div class="controls">
                                            <textarea class="span10 " rows="4" runat="server" id="txtAddress"></textarea>
                                        </div>
                                    </div>
                                </div>
                                <div class="span6">
                                    <div class="control-group">
                                        <label class="control-label">
                                            Name</label>
                                        <div class="controls">
                                            <input type="text" class="span10" runat="server" id="txtName" />
                                        </div>
                                    </div>
                                    <div class="control-group">
                                        <label class="control-label">
                                            Country</label>
                                        <div class="controls">
                                            <asp:DropDownList ID="ddlcountry" runat="server" CssClass="span4 tooltips" data-placement="right"
                                                data-original-title="Select Country" Width="312px">
                                            </asp:DropDownList>
                                            <ajax:CascadingDropDown ID="CascadingDropDown4" runat="server" TargetControlID="ddlcountry"
                                                PromptText="  Select Country  " Category="Country" LoadingText="Loading Country...."
                                                 ServiceMethod="ddlcountryServices">
                                            </ajax:CascadingDropDown>
                                        </div>
                                    </div>
                                    <div class="control-group">
                                        <label class="control-label">
                                            State</label>
                                        <div class="controls">
                                            <asp:DropDownList ID="ddlstate" runat="server" CssClass="span4 tooltips" data-placement="right"
                                                data-original-title="Select Sate" Width="312px">
                                            </asp:DropDownList>
                                            <ajax:CascadingDropDown ID="CascadingDropDown1" runat="server" ParentControlID="ddlcountry"
                                                TargetControlID="ddlstate" PromptText="  Select State  " 
                                                Category="State" LoadingText="Loading State...." ServiceMethod="ddlState2">
                                            </ajax:CascadingDropDown>
                                        </div>
                                    </div>
                                    <div class="control-group">
                                        <label class="control-label">
                                            City</label>
                                        <div class="controls">
                                            <asp:DropDownList ID="ddlcity" runat="server" CssClass="span4 tooltips" data-placement="right"
                                                data-original-title="Select City" Width="312px">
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
                        </div>
                    </div>
                    <!-- END SAMPLE FORM widget-->
                </div>
            </div>
            <!-- END USER DETAILS -->
            <!-- EVOUCHER DETAILS -->
            <div class="row-fluid">
                <div class="span12">
                    <!-- BEGIN SAMPLE FORM widget-->
                    <div class="widget">
                        <div class="widget-title">
                            <h4>
                                KYC-Pin Details</h4>
                            <span class="tools"><a href="javascript:;" class="icon-chevron-down"></a></span>
                        </div>
                        <div class="widget-body">
                            <div action="#" class="form-horizontal">
                                <div class="span6">
                                    <div class="control-group">
                                        <label class="control-label">
                                         KYC   Code</label>
                                        <div class="controls">
                                            <input type="text" class="span11" runat="server" id="sel1" disabled="disabled" />
                                            <%--  <select data-placeholder="-- Select Kit --" class="span11" tabindex="-1" id="sel1"  onchange="return getKitPrice();" >
                                 </select>--%>
                                        </div>
                                    </div>
                                </div>
                                <div class="span6">
                                    <div class="control-group">
                                        <label class="control-label">
                                            No. of KYC-Pin</label>
                                        <div class="controls">
                                            <input type="text" class="span11" runat="server" id="txtNoOfEpin" onkeypress="return IsNumeric(event);" />
                                            <span id="span_id_ifsccode" data-original-title="IFSC Code : - (XXXX#######) ||  ALPS1234567"
                                                class="tooltips"><i id="icon_id_ifsccode"></i></span>
                                        </div>
                                    </div>
                                </div>
                                <br clear="all">
                                <p align="center">
                                    <button class="btn btn-success" type="button" id="btSubmit" runat="server" onclick="return SellEpin();">
                                        <i class="icon-ok icon-white"></i>Submit</button>
                                    <button class="btn btn-danger" runat="server" id="btCancel">
                                        <i class="icon-ban-circle icon-white"></i>Cancel</button>
                                </p>
                            </div>
                        </div>
                    </div>
                    <!-- END SAMPLE FORM widget-->
                </div>
            </div>
            <!-- END EVOUCHER DETAILS -->
            <!-- END FORM-->
            <!-- END PAGE CONTENT-->
        </div>
        <!-- END PAGE CONTAINER-->
        <asp:HiddenField ID="hfKitCode" runat="server" />
    </div>
</asp:Content>
