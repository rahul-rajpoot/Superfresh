<%@ Page Title="" Language="C#" MasterPageFile="~/BOA/AdminMaster.master" AutoEventWireup="true" CodeFile="SellEpins.aspx.cs" Inherits="BOA_SellEpins" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="Server">
    <script src="d_newdhr/js/jquery-2.1.3.js"></script>
    <%--  Date pivker csss--%>
  <link rel="stylesheet" href="//code.jquery.com/ui/1.12.1/themes/base/jquery-ui.css">
	<link rel="stylesheet" href="/resources/demos/style.css">
	<script src="https://code.jquery.com/jquery-1.12.4.js"></script>
	<script src="https://code.jquery.com/ui/1.12.1/jquery-ui.js"></script>
     <%--  Date pivker csss--%>


    <script>
        var CurrencyCode = '<%= Session["A_CurrencyCode"] %>';
        var CurrencyRate = '<%= Session["A_CurrencyRate"] %>';
        var CurrencySymbol = '<%= Session["A_CurrencySymbol"] %>';
        //---------------- Get data-------------------//
        jQuery(document).ready(function () {
            EvoucherCountDetails();
            getKit('0');
            

            $( "#ctl00_ContentPlaceHolder1_txtDate" ).datepicker({
                changeMonth: true,
                changeYear: true
            });
        });
        function getKit(s) {
            $.ajax({
                type: "POST",
                url: "getData.asmx/GetKitsell",
                //Pass the "Count" parameter, via JSON object.
                data: "{kid:'" + s + "', kitType:'-1'}",
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                success: BuildTable,
                error: function (xhr, status, error) {
                    alert(xhr.statusText);
                }

            });
        }
        function BuildTable(msg) {
            var JoinCtr = 0;
            var RechargeCtr = 0;
            var table = '<option  value="-1" >--Select Package--</option>';
            var jsonData = msg.d;
            for (var iCount = 0; iCount < jsonData.length; iCount++) {
                if (jsonData[iCount].kitType == '0' && JoinCtr == '0') {
                    JoinCtr = JoinCtr + 1;
                    table += '<optgroup label="----Joining Kit----" />'
                }
                if (jsonData[iCount].kitType == '1' && RechargeCtr == '0') {
                    RechargeCtr = RechargeCtr + 1;
                    table += '<optgroup label="----Activate----" />'
                }
                else {
                }
                table += '<option value=' + jsonData[iCount].kID + '>' + jsonData[iCount].kitCode + '</option>';
            }
            $('#sel1').html(table);
        }
        function getKitPrice() {

            $.ajax({
                type: "POST",
                url: "getData.asmx/GetKit",
                //Pass the "Count" parameter, via JSON object.
                data: "{kid:'" + $('#sel1').val() + "', kitType:'-1'}",
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                success: bindKitDetails,
                error: function (xhr, status, error) {
                    alert(xhr.statusText);
                }

            });
        }
        function bindKitDetails(msg) {
            debugger;
            var jsonData = msg.d;
            $("#<%=txtPrice.ClientID%>").val((parseFloat(jsonData[0].kitPrice) * parseFloat(CurrencyRate)).toFixed(2));
                $("#<%=txtkitpv.ClientID%>").val((parseFloat(jsonData[0].kitPV) * parseFloat(CurrencyRate)).toFixed(2));
                $("#<%=txtdrctincome.ClientID%>").val(jsonData[0].directIncome.toFixed(2));
                $("#<%=txtdesc.ClientID%>").val(jsonData[0].kitDesc);
                $("#<%=txtproducts.ClientID%>").val(jsonData[0].kitproduct);
            }
            function calAmount() {

                var noEpin = $("#<%=txtNoOfEpin.ClientID%>").val();
                var price = $("#<%=txtPrice.ClientID%>").val();

                $("#<%=txtAmount.ClientID%>").val((parseFloat(noEpin) * parseFloat(price)).toFixed(2));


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
                    $("#<%=txtLocation.ClientID%>").val(jsonData[0].oCity);
                    $("#<%=txtProvince.ClientID%>").val(jsonData[0].oState);
                    $("#<%=txtAddress.ClientID%>").val(jsonData[0].address);
                    $('#errorDiv').hide();
                }
                else {
                    $("#<%=txtName.ClientID%>").val("");
                    $("#<%=txtLocation.ClientID%>").val("");
                    $("#<%=txtProvince.ClientID%>").val("");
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
                var uLoca = $("#<%=txtLocation.ClientID%>").val();
                var uState = $("#<%=txtProvince.ClientID%>").val();
                var uAdd = $("#<%=txtAddress.ClientID%>").val();
                var uKid = $("#sel1").val();
                var parm = document.getElementById("sel1");
                var kitcode_selected = parm.options[parm.selectedIndex].text;


                var noOfEpin = $("#<%=txtNoOfEpin.ClientID%>").val();

               var payMode = $("#<%=selPayMode.ClientID%>").val();
                var payDate = $("#<%=txtDate.ClientID%>").val();
                var payNo = $("#<%=txtRef.ClientID%>").val();
                var payBank = $("#<%=txtBank.ClientID%>").val();
                var price = $("#<%=txtPrice.ClientID%>").val();

                if (uName == "") {
                    errorText += "" + '<%=  MSG.Show("Valid_Name") %>' + "<br>";
               }
               if (uLoca == "") {
                   errorText += "" + '<%=  MSG.Show("Valid_Location") %>' + "<br>";
            }
            if (uState == "") {
                errorText += "" + '<%=  MSG.Show("Valid_Province") %>' + "<br>";
            }
            if (uAdd == "") {
                errorText += "" + '<%=  MSG.Show("Valid_Address") %>' + "<br>";
            }
            if ($('#sel1').val() == -1) {
                errorText += "" + '<%=  MSG.Show("Valid_KitCode") %>' + "<br>";
            }
            if (uKid == "") {
                errorText += "" + '<%=  MSG.Show("Valid_KitCode") %>' + "<br>";
            }
            else {
                $("#<%=hfKitCode.ClientID%>").val(uKid);
            }
            if (noOfEpin <= 0 || noOfEpin > 100) {
                errorText += "Please, Enter valid No. of eVoucher b/w 1 to 100" + "<br>";
            }
            if (payMode == "") {
                errorText += "" + '<%=  MSG.Show("Valid_PaymentMode") %>' + "<br>";
            }
            if (payDate == "") {
                errorText += "" + '<%=  MSG.Show("Valid_PaymentDate") %>' + "<br>";
            }
            if (payMode != "Cash") {
                if (payNo == "") {
                    errorText += "" + '<%=  MSG.Show("Valid_ReferrenceNo") %>' + "<br>";
                }
                if (payBank == "") {
                    errorText += "" + '<%=  MSG.Show("Valid_BankDetail") %>' + "<br>";
                }
            }

            if (price == "") {
                errorText += "" + '<%=  MSG.Show("Fill_price") %>' + "<br>";
            }


            if (uKid == 24) {


                if (price < 5000) {
                    errorText += "Price will be more then or equal to 5000";
                    $("#<%=txtPrice.ClientID%>").focus();

                }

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
                    url: "getData.asmx/SellEpin",
                    data: "{sellBy:'1', reqID:'0', LoginID:'" + uLogin + "', Name:'" + uName + "', Location:'" + uLoca + "', State:'" + uState + "', Address:'" + uAdd + "', KCode:'" + kitcode_selected + "', Quantity:'" + noOfEpin + "', payMode:'" + payMode + "', payDate:'" + payDate + "', payNo:'" + payNo + "', payBank:'" + payBank + "', price:'" + price + "', uKid:'" + uKid + "' }",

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

            }


            //________________________________________________Evoucher Cout Details _________________________________


            function EvoucherCountDetails() {
                $.ajax({
                    type: "POST",
                    url: "getData.asmx/CountEvoucherDetails",
                    contentType: "application/json; charset=utf-8",
                    dataType: "json",
                    success: BuildLabel,
                    error: function (xhr, status, error) {

                    }

                });
            }
            function BuildLabel(msg) {
                $('#<%= lbl_totalevoucher.ClientID%>').html(msg.d.TotalGenerated);
                $('#<%= lbl_freeevoucher.ClientID%>').html(msg.d.Free);
                $('#<%= lbl_soldevoucher.ClientID%>').html(msg.d.Sold);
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
          <h2>Sell e-Pin </h2>
          <span>Sell e-Pin </span> </div>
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
                    	<div class="row">
		<div class="col-md-12" >
                    
                                <div class="widget-d-title">
                                    <div class="col-sm-4">
                                        <h4 align="center">
                                            <i class="icon-random"></i>Total e-Pin Generated : 
                                          <asp:Label ID="lbl_totalevoucher" runat="server" Text=""></asp:Label>
                                        </h4>
                                    </div>
                                    <div class="col-sm-4">
                                        <h4>
                                            <i class=" icon-tint"></i>Sold e-Pin :
                                           <asp:Label ID="lbl_soldevoucher" runat="server" Text=""></asp:Label>
                                        </h4>
                                    </div>
                                    <div class="col-sm-4">
                                        <h4>
                                            <i class="icon-ok-circle"></i>Free e-Pin :
                                           <asp:Label ID="lbl_freeevoucher" runat="server" Text=""></asp:Label>
                                        </h4>
                                    </div>
                                </div>
                            
                    <!-- END PAGE HEADER-->
                    <!-- BEGIN PAGE CONTENT-->
                    <!-- BEGIN FORM-->
                    <!-- USER DETAILS -->
            <div class="inbox-sec">
				<div class="row">
					
					<div class="col-sm-12">
						<div class="inbox-lists">
                
                    <div class="row-fluid">
                                <div class="inbox-action mainheading">
                                    <h4><i class="icon-user"></i>User Details</h4>
                                </div>
                                <div id="errorDiv"></div>
                                <div id="errorT" runat="server"></div>
                                <div class="mesages-lists">
								<div id="searchDir" class="stepsForm sf-theme-red">
                                <div class="widget-body">
                                    <div action="#" class="form-horizontal">
                                        <div class="row">

                                            <div class="col-sm-6">
                                                <label class="">User Name</label>
                                                <div class="sf_columns">
                                                    <div class="input-append input-h-append">
                                                        <input type="text" id="txtUserName" runat="server" class="mobile-phone10" onkeyup="return getMem();" />

                                                        <button class="btn sky-skin mobile-phone91" type="button" id="btSearch" runat="server" onclick="return getMem();" style="height: 40px; background: black; margin-bottom: 1px;"><i class="fa fa-search"></i></button>

                                                    </div>
                                                </div>
                                            </div>

                                            <div class="col-sm-6">
                                                <label class="">Name</label>
                                                <div class="sf_columns">
                                                    <input type="text" class="span10" runat="server" id="txtName" />
                                                </div>
                                            </div>

                                            <div class="col-sm-6">
                                                <label class="">City</label>
                                                <div class="sf_columns">
                                                    <input type="text" class="span10" runat="server" id="txtLocation" />
                                                </div>
                                            </div>

                                
                                            <div class="col-sm-6">
                                                <label class="">State</label>
                                                <div class="sf_columns">
                                                    <input type="text" class="span10" runat="server" id="txtProvince" />
                                                </div>
                                            </div>
                                            <div class="col-sm-6">
                                                <label class="">Address</label>
                                                <div class="sf_columns">
                                                    <textarea class="span10 " rows="4" runat="server" id="txtAddress"></textarea>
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
                
                </div>
                        </div>
                    </div>
                </div>
                    <!-- END USER DETAILS -->






                    <!-- EVOUCHER DETAILS -->
                   <div class="inbox-sec">
				<div class="row">
					
					<div class="col-sm-12">
						<div class="inbox-lists">
                
                    <div class="row-fluid">
                                <div class="inbox-action mainheading">
                                    <h4><i class="fa fa-list"></i> e-Pin Details</h4>
                                </div>

                            <div class="mesages-lists">
								<div id="searchDir" class="stepsForm sf-theme-red">
                                    <div action="#" class="ng-pristine ng-valid">
                                        <div class="row">
                                            <div class="col-sm-6">
                                                <label class="">Package </label>
                                                <div class="sf_columns">
                                                    <select data-placeholder="-- Select --" class="span11" tabindex="-1" id="sel1" onchange="return getKitPrice();">
                                                    </select>
                                                </div>
                                            </div>
                                            <div class="col-sm-6">
                                                <label class="">No. of e-Pin</label>
                                                <div class="sf_columns">
                                                    <input type="text" class="span11" runat="server" id="txtNoOfEpin" onkeyup="return calAmount();" />
                                                </div>
                                            </div>
                                            </div>
                                        <div class="row">

                                            <div class="col-sm-6">
                                                <label class="">
                                                    PV</label>
                                                <div class="sf_columns">
                                                    <div class="input-prepend input-append span10">
                                                        <input type="text" class="span11" runat="server" id="txtkitpv" disabled="disabled" />
                                                    </div>
                                                </div>
                                            </div>
                                            <div class="col-sm-6">
                                                <label class="">
                                                    Description</label>
                                                <div class="sf_columns">
                                                    <textarea type="text" class="span10 " rows="4" runat="server" id="txtdesc"></textarea>
                                                </div>
                                            </div>
                                            </div>

                                        <div class="row">
                                   
                                            <div class="col-sm-6">
                                                <label class="">Price</label>
                                                <div class="sf_columns">

                                                    <div class="input-prepend input-append span10">
                                                        <span class="mobile-phone91 design-rs"><%= Session["A_CurrencySymbol"]%></span>
                                                        <input type="text" class="mobile-phone10" runat="server" id="txtPrice" disabled="disabled" />
                                                    </div>
                                                </div>
                                            </div>
                                            <div class="col-sm-6">
                                                <label class="">Amount</label>
                                                <div class="sf_columns">
                                                    <div class="input-prepend input-append span10">
                                                        <span class="mobile-phone91  design-rs"><%= Session["A_CurrencySymbol"]%></span><input type="text" class="mobile-phone10" runat="server" id="txtAmount" disabled="disabled" />
                                                    </div>
                                                </div>
                                            </div>
                                            </div>
                                        <div class="row">

                                            <div class="col-sm-6">
                                                <label class="">
                                                    Direct Income</label>
                                                <div class="sf_columns">
                                                    <div class="input-prepend input-append span10">
                                                        <input type="text" class="span11" runat="server" id="txtdrctincome" disabled="disabled" />
                                                    </div>
                                                </div>
                                            </div>

                                            <div class="col-sm-6">
                                                <label class="">
                                                    Product</label>
                                                <div class="sf_columns">
                                                    <textarea type="text" class="span10 " rows="4" runat="server" id="txtproducts"></textarea>
                                                </div>
                                            </div>


                                        </div>
                                        <br clear="all">
                                    </div>
                                </div>
                            </div></div>
                            <!-- END SAMPLE FORM widget-->
                        </div>
                    </div>
                     </div>
                    </div>
                    <!-- END EVOUCHER DETAILS -->


                    <!-- PAYMENT DETAILS -->
                    <div class="inbox-sec">
				<div class="row">
					
					<div class="col-sm-12">
						<div class="inbox-lists">
                                <div class="inbox-action mainheading">
                                    <h4><i class="fa fa-money"></i>Payment Details</h4>
                                </div>
                                <div class="mesages-lists">
								<div id="searchDir" class="stepsForm sf-theme-red">
                                    <div action="#" class="ng-pristine ng-valid">
                                        <div class="row">

                                            <div class="col-sm-6">
                                                <label class="">Mode of Payment</label>
                                                <div class="sf_columns">
                                                    <select class="span8 chosen" data-placeholder="--Choose a Category--" tabindex="-1" id="selPayMode" runat="server">
                                                        <option disabled="disabled">-Select Mode--</option>
                                                        <option value="Cash">Cash</option>
                                                        <option value="Cheque">Cheque</option>
                                                        <%--   <option value="CreditCard">Credit Card</option>--%>
                                                        <option value="BankTransfer">Bank Transfer</option>
                                                    </select>
                                                </div>
                                            </div>

                                            <div class="col-sm-6">
                                                <label class="">Refference Note</label>
                                                <div class="sf_columns">
                                                    <textarea class="span10 " rows="2" runat="server" id="txtRef"></textarea>
                                                </div>
                                            </div>
                                            </div>
                                       
                                        <div class="row">
                                            <div class="col-sm-6">
                                                <label class="">Payment Date</label>
                                                <div class="sf_columns">
                                                    <input class="m-ctrl-medium date-picker span10" size="16" type="text" value="01-06-2013" id="txtDate" runat="server" />
                                                </div>
                                            </div>

                                            <div class="col-sm-6">
                                                <label class="">Bank Details</label>
                                                <div class="sf_columns">
                                                    <textarea class="span10" rows="2" runat="server" id="txtBank"></textarea>
                                                </div>
                                            </div>

                                        </div>
                                        <div align="center" class="text-center textbuttondiv">
                                            <button class="btn btn-success" type="button" id="btSubmit" runat="server" onclick="return SellEpin();" onserverclick="btSubmit_ServerClick"><i class="icon-ok icon-white"></i>Submit</button>
                                            <button class="btn btn-danger" runat="server" id="btCancel"><i class="icon-ban-circle icon-white"></i>Cancel</button>
                                        </div>

                                    </div>
                                </div></div>
                            </div>

                        </div>
                        </div>
                    </div>
                    <!-- END PAYMENT DETAILS -->

                    <!-- END FORM-->
                    <!-- END PAGE CONTENT-->
               
                <!-- END PAGE CONTAINER-->
                <asp:HiddenField ID="hfKitCode" runat="server" />
            </div>

          </div>  

        </div>

      </div>


    </div>

</asp:Content>

