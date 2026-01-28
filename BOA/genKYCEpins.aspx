<%@ Page Title="" Language="C#" MasterPageFile="~/BOA/AdminMaster.master" AutoEventWireup="true" CodeFile="genKYCEpins.aspx.cs" Inherits="BOA_genKYCEpins" %>

<%@ Register Assembly="AjaxControlToolkit" Namespace="AjaxControlToolkit" TagPrefix="ajax" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="Server">
       <script src="d_newdhr/js/jquery-2.1.3.js"></script>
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
            if ($("#<%=sel1.ClientID%>").val() == "") {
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

            window.location = "generatedKYClists.aspx?id=" + msg.d + "";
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
    <div class="main-content">
        <div class="breadcrumbs">
            <ul>
                <li><a href="#/" title="">Home</a></li>
                <li><a href="#/" title="">Dashboard</a></li>
            </ul>
        </div>
        <div class="heading-sec">
            <div class="row">
                <div class="col-md-4 column">
                    <div class="heading-profile">
                        <h2>Allot KYC-Pin</h2>
                        <span>Allot KYC-Pin</span>
                    </div>
                </div>
                <div class="col-md-8 column">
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
        <!-- Top Bar Chart -->


        <!-- Panel Content -->

        <div class="panel-content ng-scope">
            <div id="main-content">
                <!-- BEGIN PAGE CONTAINER-->
                    <!-- BEGIN PAGE HEADER-->
                    
                    <asp:ScriptManager ID="sdwqw" runat="server"></asp:ScriptManager>
                    <!-- END PAGE HEADER-->
                    <!-- BEGIN PAGE CONTENT-->
                    <!-- BEGIN FORM-->
                    <!-- USER DETAILS -->
                    	<div class="row">
		<div class="col-md-12" >
			<div class="inbox-sec">
				<div class="row">
					
					<div class="col-sm-12">
						<div class="inbox-lists">
                                
                                
                                <div class="inbox-action mainheading">
                                    <h4><i class="icon-user"></i> User Details</h4>
                                </div>
                            



                                
                                
                                    <div id="errorDiv">
                                </div>
                                <div id="errorT" runat="server">
                                </div>



                                <div class="mesages-lists">
								<div id="searchDir" class="stepsForm sf-theme-red">
                                    <div action="#" class="ng-pristine ng-valid">
                                        <div class="row">
                                            <div class="col-sm-4">
                                                <label class="">
                                                    User Name</label>
                                                <div class="sf_columns input-icon">
                                                    <div class="input-append input-h-append">
                                                        <input type="text" id="txtUserName" runat="server" class="mobile-phone10" onkeyup="return getMem();">
                                                        <button class="btn sky-skin mobile-phone91" type="button" id="btSearch" runat="server" onclick="return getMem();">
                                                            <i class="fa fa-search"></i>
                                                        </button>
                                                    </div>
                                                </div>
                                            </div>
                                            <div class="col-sm-4">
                                                <label class="">
                                                    Address</label>
                                                <div class="sf_columns">
                                                    <textarea class="span10 " rows="4" runat="server" id="txtAddress"></textarea>
                                                </div>
                                            </div>
                                  
                                            <div class="col-sm-4">
                                                <label class="">
                                                    Name</label>
                                                <div class="sf_columns">
                                                    <input type="text" class="span10" runat="server" id="txtName" />
                                                </div>
                                            </div>
                                            <div class="col-sm-4">
                                                <label class="">
                                                    Country</label>
                                                <div class="sf_columns">
                                                    <asp:DropDownList ID="ddlcountry" runat="server" CssClass="span4 tooltips" data-placement="right"
                                                        data-original-title="Select Country">
                                                    </asp:DropDownList>
                                                    <ajax:CascadingDropDown ID="CascadingDropDown4" runat="server" TargetControlID="ddlcountry"
                                                        PromptText="  Select Country  " Category="Country" LoadingText="Loading Country...."
                                                        ServiceMethod="ddlcountryServices">
                                                    </ajax:CascadingDropDown>
                                                </div>
                                            </div>
                                            <div class="col-sm-4">
                                                <label class="">
                                                    State</label>
                                                <div class="sf_columns">
                                                    <asp:DropDownList ID="ddlstate" runat="server" CssClass="span4 tooltips" data-placement="right"
                                                        data-original-title="Select Sate">
                                                    </asp:DropDownList>
                                                    <ajax:CascadingDropDown ID="CascadingDropDown1" runat="server" ParentControlID="ddlcountry"
                                                        TargetControlID="ddlstate" PromptText="  Select State  "
                                                        Category="State" LoadingText="Loading State...." ServiceMethod="ddlState2">
                                                    </ajax:CascadingDropDown>
                                                </div>
                                            </div>
                                            <div class="col-sm-4">
                                                <label class="">
                                                    City</label>
                                                <div class="sf_columns">
                                                    <asp:DropDownList ID="ddlcity" runat="server" CssClass="span4 tooltips" data-placement="right"
                                                        data-original-title="Select City">
                                                    </asp:DropDownList>
                                                    <ajax:CascadingDropDown ID="CascadingDropDown2" runat="server"
                                                        TargetControlID="ddlcity" ParentControlID="ddlstate" PromptText="  Select City  "
                                                        Category="City" LoadingText="loading City...." ServiceMethod="ddlCity2">
                                                    </ajax:CascadingDropDown>
                                                </div>
                                            </div>
                                        
                                    </div>
                                    </div>
                                </div> </div>
                            
                            
                            
                            </div>
                            <!-- END SAMPLE FORM widget-->
                        </div>
                    </div>
                    <!-- END USER DETAILS -->

















                    <!-- EVOUCHER DETAILS -->
                    <div class="row">
                      <div class="inbox-sec">
				<div class="row">
					
					<div class="col-sm-12">
						<div class="inbox-lists">
                                <div class="inbox-action mainheading">
                                    <h4>KYC-Pin Details</h4>
                                </div>

                            <div class="mesages-lists">
								<div id="searchDir" class="stepsForm sf-theme-red">

                                    <div action="#" class="ng-pristine ng-valid">
                                        <div class="row">
                                            <div class="col-sm-4">
                                                <label class="">
                                                    KYC   Code</label>
                                                <div class="sf_columns">
                                                    <input type="text" class="span11" runat="server" id="sel1" disabled="disabled" />
                                                    <%--  <select data-placeholder="-- Select Kit --" class="span11" tabindex="-1" id="sel1"  onchange="return getKitPrice();" >
                                 </select>--%>
                                                </div>
                                            </div>
                                   
                                            <div class="col-sm-4">
                                                <label class="">
                                                    No. of KYC-Pin</label>
                                                <div class="sf_columns">
                                                    <input type="text" class="span11" runat="server" id="txtNoOfEpin" onkeypress="return IsNumeric(event);" />
                                                    <span id="span_id_ifsccode" data-original-title="IFSC Code : - (XXXX#######) ||  ALPS1234567"
                                                        class="tooltips"><i id="icon_id_ifsccode"></i></span>
                                                </div>
                                            </div>
                                            <div class="col-sm-4">

                                                <label style="width:100%; color:#fff;">.</label>
                                                 <button class="btn btn-success btn-9 " type="button" id="btSubmit" runat="server" onclick="return SellEpin();"> Submit</button>
                                            <button class="btn btn-danger btn-9 " runat="server" id="btCancel"> Cancel</button>

                                            </div>
                                        </div>
                                        <p align="center">
                                           
                                        </p>
                                    </div>
                               
                            </div>
                                </div></div>
                            <!-- END SAMPLE FORM widget-->
                        </div>
                    </div> </div>
                    </div>
                    <!-- END EVOUCHER DETAILS -->
                    <!-- END FORM-->
                    <!-- END PAGE CONTENT-->
                </div></div></div>
                <!-- END PAGE CONTAINER-->
                <asp:HiddenField ID="hfKitCode" runat="server" />
           
        </div>


    </div>
</asp:Content>

