<%@ Page Title="" Language="C#" MasterPageFile="~/BOM/newMaster.master" EnableEventValidation="false" AutoEventWireup="true" CodeFile="genKycEpin.aspx.cs" Inherits="BOM_newgenKycEpin" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="Server">
    <!--- PAGE SPECIFIC SCRIPTS ENDS -->
    <script type="text/javascript">
        var mloginid = '<%=  Session["Mloginid"] %>';
        var CurrencyCode = '<%= Session["A_CurrencyCode"] %>';
        var CurrencyRate = '<%= Session["A_CurrencyRate"] %>';
        var CurrencySymbol = '<%= Session["A_CurrencySymbol"] %>';
        //---------------- Get data-------------------//
        jQuery(document).ready(function () {

            getKit('1');
            getMem();

        });
        function getKit(s) {
            $.ajax({
                type: "POST",
                url: "Getdata_member.asmx/GetKit",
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


            $.ajax({
                type: "POST",
                url: "Getdata_member.asmx/GetMem",

                //Pass the "Count" parameter, via JSON object.
                data: "{LoginID:'" + mloginid + "'}",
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
                    $("#<%=txtUserName.ClientID%>").val(jsonData[0].Loginid);
                    $("#<%=txtName.ClientID%>").val(jsonData[0].fullName);
                    $("#<%= txtcountry.ClientID %>").val(jsonData[0].oCountry);
                    $("#<%= txtstate.ClientID %>").val(jsonData[0].oState);
                    $("#<%= txtcity.ClientID %>").val(jsonData[0].oCity);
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
                var uLoca = $("#<%=txtcity.ClientID%>").val();
                var ucoun = $("#<%=txtcountry.ClientID%>").val();
                var uState = $("#<%=txtstate.ClientID%>").val();
                var uAdd = $("#<%=txtAddress.ClientID%>").val();
                var kitcode_selected = $("#<%=sel1.ClientID%>").val();
                var noOfEpin = $("#<%=txtNoOfEpin.ClientID%>").val();

                if (uAdd == '') {
                    uAdd = 'address';
                }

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
            if (parseInt(noOfEpin) > 5) {
                errorText += " No. of KYC-Pin not generate more than 5 at a time <br>";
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

            $.ajax({
                type: "POST",
                url: "Getdata_member.asmx/genkycepin",
                data: "{sellBy:'1', reqID:'0', LoginID:'" + uLogin + "', Name:'" + uName + "', Location:'" + uLoca + "',Country:'" + ucoun + "', State:'" + uState + "', Address:'" + uAdd + "', KCode:'" + kitcode_selected + "', Quantity:'" + noOfEpin + "'}",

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
            var jsonData = msg.d;
            if (msg.d > 0) {

                $('html, body').animate({ scrollTop: 0 }, '0.2');
                $('#errorDiv').html("" + '<%=  MSG.Show("Pingenerate") %>' + "");
                $('#errorDiv').removeClass().addClass("<button data-dismiss='alert' class='close'>×</button> alert alert-success");
                $('#errorDiv').show();
                window.location = "GeneratedKYCList.aspx?id=" + msg.d + "";

                return false;
            }

            else {
                $('html, body').animate({ scrollTop: 0 }, '0.2');
                $('#errorDiv').html("" + '<%=  MSG.Show("AN") %>' + "");
                $('#errorDiv').removeClass().addClass("<button data-dismiss='alert' class='close'>×</button> alert alert-error");
                $('#errorDiv').show();
                return false;

            }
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
    <div class="app-content content">

        <div class="content-wrapper">
            <div class="content-header row">
                <div class="content-header-left col-md-6 col-12 mb-2 breadcrumb-new">
       <h3 class="content-header-title mb-0 d-inline-block">Generate Pin</h3>
                    <div class="row breadcrumbs-top d-inline-block">
                        <div class="breadcrumb-wrapper col-12">
                            <ol class="breadcrumb">
                                <li class="breadcrumb-item"><a href="#">KYC Manager</a>
                                </li>
                                <li class="breadcrumb-item active">Generate Pin
                                </li>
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
                    <div class="col-xl-5 col-lg-12">
                        <div class="card carddha">
                            <div class="card-header">
                                <h4 class="card-title"><i class="la la-info"></i> Contributor Details</h4>
                            </div>
                            <div class="card-content" style="padding: 24px 0px;">
                                <img class="img-fluid" runat="server" id="imgc_d" src="#" alt="Card image cap" />
                            </div>
                            <div class="card-body">
                                <table class="profiledha">
                                    <tr>
                                        <th><i class="la la-credit-card"></i> User Name / Card No.</th>
                                        <td>
                                            <asp:Label ID="lbl_userid" runat="server" Text="Label"></asp:Label></td>
                                    </tr>
                                    <tr>
                                        <th><i class="la la-user"></i>  Name</th>
                                        <td>
                                            <asp:Label ID="lbl_usrename" runat="server" Text="Label"></asp:Label></td>
                                    </tr>
                                    <tr>
                                        <th><i class="la la-calendar-plus-o"></i> D.O.J</th>
                                        <td>
                                            <asp:Label ID="lbl_doj" runat="server" Text="Label"></asp:Label></td>
                                    </tr>
                                    <tr>
                                        <th><i class="la la-calendar-check-o"></i> D.O.A</th>
                                        <td>
                                            <asp:Label ID="lbl_designation" runat="server" Text="No Designation"></asp:Label></td>
                                    </tr>

                                    <tr>
                                        <th><i class="la la-credit-card"></i> Sponsor Card No.</th>
                                        <td>
                                            <asp:Label ID="lbl_suserid" runat="server" Text="Label"></asp:Label></td>
                                    </tr>
                                    <tr>
                                        <th><i class="la la-user-plus"></i> Direct Member</th>
                                        <td>
                                            <asp:Label ID="lbldirectred" runat="server" Text="0"></asp:Label>/<asp:Label ID="lblgreen" Visible="true" runat="server" Text="0"></asp:Label></td>
                                    </tr>
                                </table>

                            </div>


                        </div>
                    </div>
                    <div class="col-md-7 order-md-1">
                        <div class="card">
                            <div class="card-header">
                                <h4 class="card-title"><i class="ft-file-text"></i> KYC-Pin details</h4>
                            </div>
                            <div id="errorDiv">
                                <button data-dismiss="alert" class="close">
                                    ×</button>
                                <asp:Label ID="lblErrorText" runat="server" EnableViewState="false"></asp:Label>
                            </div>
                            <div class="card-content">
                                <div class="card-body card-bodyother">
                                    <form class="needs-validation" novalidate="">
                                        <div class="mb-3">
                                            <label>KYC Code</label>
                                            <div class="input-group">
                                                <input type="text" id="sel1" runat="server" class="form-control" placeholder="KYC Code" disabled="disabled" />
                                            </div>
                                        </div>

                                        <div class="mb-3">
                                            <label for="address">No. of KYC-Pin</label>
                                            <input type="text" id="txtNoOfEpin" runat="server" class="form-control" placeholder="No. of KYC-Pin" />
                                        </div>











                                        <button class="btn btn-success btn-min-width box-shadow-2 mr-1 mb-1" type="submit" id="btSubmit" runat="server"
                                            onclick="return SellEpin();">
                                            <i class="la la-check"></i> Submit</button>
                                        <button class="btn btn-danger btn-min-width box-shadow-2 mr-1 mb-1" type="reset"
                                            runat="server" id="btCancel">
                                            <i class="fas fa-times"></i> Cancel</button>
                                    </form>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
                <!--/ Basic Horizontal Timeline -->
            </div>
        </div>
    </div>
    <!-- ////////////////////////////////////////////////////////////////////////////-->
    <div class="row-fluid" style="display: none">
        <div class="span12">
            <div class="widget">
                <div class="widget-title">
                    <h4>
                        <i class="icon-user"></i>User details</h4>
                    <span class="tools"><a href="javascript:;" class="icon-chevron-down"></a></span>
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
                                        <input type="text" id="txtUserName" class="span10" runat="server" readonly="true">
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
                                    <input type="text" class="span10" runat="server" id="txtcountry" readonly="true" />
                                </div>
                            </div>
                            <div class="control-group">
                                <label class="control-label">
                                    State/Province</label>
                                <div class="controls">
                                    <input type="text" class="span10" runat="server" id="txtstate" readonly="true" />
                                </div>
                            </div>
                            <div class="control-group">
                                <label class="control-label">
                                    City/Area</label>
                                <div class="controls">
                                    <input type="text" class="span10" runat="server" id="txtcity" readonly="true" />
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
    <asp:HiddenField ID="hfKitCode" runat="server" />
</asp:Content>
<asp:Content ID="Content3" ContentPlaceHolderID="ContentPlaceHolder2" runat="Server">
</asp:Content>

