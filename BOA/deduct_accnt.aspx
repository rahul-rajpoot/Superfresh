<%@ Page Title="" Language="C#" MasterPageFile="~/BOA/AdminMaster.master" AutoEventWireup="true" CodeFile="Deduct_accnt.aspx.cs" Inherits="BOA_Deduct_account" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="Server">
    <link rel="stylesheet" type="text/css" href="../assets/gritter/css/jquery.gritter.css" />
    <link rel="stylesheet" type="text/css" href="../assets/uniform/css/uniform.default.css" />
    <link rel="stylesheet" type="text/css" href="../assets/chosen-bootstrap/chosen/chosen.css" />
    <link rel="stylesheet" type="text/css" href="../assets/bootstrap-daterangepicker/daterangepicker.css" />
    <link rel="stylesheet" href="../assets/data-tables/DT_bootstrap.css" />
        
    <script>
        var CurrencyCode = '<%= Session["A_CurrencyCode"] %>';
        var CurrencyRate = '<%= Session["A_CurrencyRate"] %>';
        var CurrencySymbol = '<%= Session["A_CurrencySymbol"] %>';
        //________________________________________________ Document ready _________________________________

        $(document).ready(function () {
            $("#Div_memberDetails").addClass("DisplayNone");
            $("#Div_AccountDetails").addClass("DisplayNone");
         //   SearchText();
        });

        //________________________________________________ AutoComplete ready _________________________________

        function SearchText() {
            $(".autosuggest").autocomplete({
                source: function (request, response) {
                    $.ajax({
                        type: "POST",
                        contentType: "application/json; charset=utf-8",
                        url: "getdata.asmx/GetAutoCompleteData",
                        data: "{'username':'" + document.getElementById('txtSearch').value + "'}",
                        dataType: "json",
                        success: function (data) {
                            response(data.d);
                        },
                        error: function (result) {

                        }
                    });
                }
            });
        }
        //________________________________________________ Button Click [Get E-Coucher Details]  _________________________________

        function GetMember_Details() {
            var errorText = '';
            username = document.getElementById('txtSearch').value;

            if (username == "") {
                errorText = " " + '<%=  MSG.Show("Required_username") %>' + "<br>";
            }
            if (errorText != '') {
                $('html, body').animate({ scrollTop: 0 }, '-10.2');
                $('#errorDiv').html(errorText);
                $('#errorDiv').addClass("alert alert-danger");
                $('#errorDiv').show();
                $("#Div_memberDetails").addClass("DisplayNone");
                $("#Div_AccountDetails").addClass("DisplayNone");
                return false;
            }
            else {
                $('#errorDiv').hide();
                //    $("#Div_memberDetails").removeClass("DisplayNone");
                //   $("#Div_AccountDetails").removeClass("DisplayNone");
                GetEvoucherDetails(username);
            }
        }

        //________________________________________________Get E-Voucher Details _________________________________

        function GetEvoucherDetails(username) {
            $.ajax({
                type: "POST",
                url: "getData.asmx/GetMember_Details",
                data: "{ username:'" + username + "' }",
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                success: BindEvoucherStatus,
                error: function (xhr, status, error) {
                    // Empty Text BoX Start
                    var username = document.getElementById("lbl_username");
                    var name = document.getElementById("lbl_name");
                    var doj = document.getElementById("lbl_doj");
                    var designation = document.getElementById("lbl_designation");
                    var sponame = document.getElementById("lbl_sponame");
                    var spousername = document.getElementById("lbl_spousername");
                    var Currentbalance = document.getElementById("txt_currentbal");
                    username.innerHTML = "";
                    name.innerHTML = "";
                    doj.innerHTML = "";
                    designation.innerHTML = "";
                    sponame.innerHTML = "";
                    spousername.innerHTML = "";
                    Currentbalance.value = "0.00";
                    // End
                    document.getElementById("btSubmit").disabled = true;
                    $('html, body').animate({ scrollTop: 0 }, '0.2');
                    $('#errorDiv').html("" + '<%=  MSG.Show("Invalid_DistributorID") %>' + "");
                    $('#errorDiv').addClass("alert alert-danger");
                    $('#errorDiv').show();
                }

            });
        }

        function BindEvoucherStatus(Result) {
            //  $('#progressbar').html("");
            FillData(Result);
        }

        //________________________________________________Bind Label  _________________________________
        var Regno = 0;
        var fullname = "";
        function FillData(Result) {
            var jsonData = Result.d;
            var username = document.getElementById("lbl_username");
            var name = document.getElementById("lbl_name");
            var doj = document.getElementById("lbl_doj");
            var designation = document.getElementById("lbl_designation");
            var sponame = document.getElementById("lbl_sponame");
            var spousername = document.getElementById("lbl_spousername");
            var Currentbalance = document.getElementById("txt_currentbal");
            if (jsonData.length > 0) {
                $("#Div_memberDetails").removeClass("DisplayNone");
                $("#Div_AccountDetails").removeClass("DisplayNone");
                document.getElementById("btSubmit").disabled = false;
                $('#errorDiv').hide();
                for (var iCount = 0; iCount < jsonData.length; iCount++) {
                    username.innerHTML = (jsonData[0].Username);
                    name.innerHTML = (jsonData[0].Name);
                    fullname = (jsonData[0].Name);
                    doj.innerHTML = (jsonData[0].Doj);
                    designation.innerHTML = (jsonData[0].Designation);
                    sponame.innerHTML = (jsonData[0].Sponame);
                    spousername.innerHTML = (jsonData[0].Spousername);
                    Regno = jsonData[0].regno;
                    //Currentbalance.value = (parseFloat(jsonData[0].CurrentBalance) * parseFloat(CurrencyRate)).toFixed(2);
                    
                    
                }
            }
            else {
                var username = document.getElementById("lbl_username");
                var name = document.getElementById("lbl_name");
                var doj = document.getElementById("lbl_doj");
                var designation = document.getElementById("lbl_designation");
                var sponame = document.getElementById("lbl_sponame");
                var spousername = document.getElementById("lbl_spousername");
                var Currentbalance = document.getElementById("txt_currentbal");
                username.innerHTML = "";
                name.innerHTML = "";
                doj.innerHTML = "";
                designation.innerHTML = "";
                sponame.innerHTML = "";
                spousername.innerHTML = "";
                Currentbalance.value = "0.00";
                $('html, body').animate({ scrollTop: 0 }, '0.2');
                $('#errorDiv').html("" + '<%=  MSG.Show("No_Record") %>' + "");
                $('#errorDiv').addClass("alert alert-danger");
                $('#errorDiv').show();
                return false;
            }
        }

        //________________________________________________Bind Label  _________________________________

        $(function () {

            $('#SearchBtn').click(function () {

                var EvoucherCode = "258632839667291";
                if (EvoucherNo == '' || EvoucherCode == '') {
                    return false;
                }
                else {
                    $('#progressbar').append('<img src="../img/progress_loading.GIF" />');

                    setTimeout(function () { GetEvoucherDetails(EvoucherNo, EvoucherCode) }, 2000)
                    return true;
                }

            })

        });

        //________________________________________________SubmitCall  _________________________________

        function Validate() {
             var wType = $('#ddlwallet').val();
            if (wType == "-1") {
                    $('html, body').animate({ scrollTop: 0 }, '0.2');
                $('#errorDiv').html("<button data-dismiss='alert' class='close'>×</button>Select wallet type");
                $('#errorDiv').addClass("alert alert-danger");
                $('#errorDiv').show();
                return false;
            }
           

            var Currentbalance = $("#<%=txt_currentbal.ClientID%>").val();
            var Amount = document.getElementById("txt_amount").value;
            var remark = document.getElementById("txt_textarea").value;
            if ((parseFloat(Amount) > 0) && (parseFloat(Amount) <= parseFloat(Currentbalance))) {
                //                $("a[href='#']").attr('href', '#myModal2')
                $('#errorDiv').hide();

                SaveDetails(Amount, remark);
            }
            else {
                //                $("a[href='#']").attr('href', '#')
                 $('html, body').animate({ scrollTop: 0 }, '0.2');
                $('#errorDiv').html("" + '<%=  MSG.Show("Valid_Amount") %>' + "");
                $('#errorDiv').addClass("alert alert-danger");
                $('#errorDiv').show();

                return false;
            }

        }

        //__________________________________________________ Save Data in Database _____________________
        function SaveDetails(amount, remark) {
            $.ajax({
                type: "POST",
                url: "getData.asmx/DeductBalancefromAccount",
                data: "{ regno:'" + Regno + "',remark:'" + remark + "',pay_amt:'" + amount + "', walletType:'"+ $('#ddlwallet').val() +"' }",
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                success: SavdetailsSuccess,
                error: function (xhr, status, error) {
                    $('html, body').animate({ scrollTop: 0 }, '0.2');
                    $('#errorDiv').html("" + '<%=  MSG.Show("Technical_Error") %>' + "");
                    $('#errorDiv').addClass("alert alert-danger");
                    $('#errorDiv').show();
                }

            });
        }

        //__________________________________________________ Save Funcation Call _______________________

        function SavdetailsSuccess(result) {
            var jsonData = result.d;
            if (jsonData.length > 0) {
                $('#errorDiv').hide();
                for (var iCount = 0; iCount < jsonData.length; iCount++) {
                    var status = (jsonData[0].status);
                    var after_payamt = (jsonData[0].after_payamt);
                    var transfer_amt = (jsonData[0].transfer_amt);
                    if (status == "1") {
                        $('html, body').animate({ scrollTop: 0 }, '0.2');
                        $("#btSubmit").attr("disabled", "disabled");
                        $('#errorDiv').html("Congratulations, Deduction successfully done");
                        $('#errorDiv').removeClass("alert alert-danger").addClass("alert alert-success");
                        //$('#balnaceinfo').html("Welcome <Strong>" + fullname + "</strong> you have debited <strong> " + (parseFloat(transfer_amt) * parseFloat(CurrencyRate)).toFixed(2) + " RP </strong> in your E-Wallet and now available balance is <strong>" + (parseFloat(after_payamt) * parseFloat(CurrencyRate)).toFixed(2) + "</strong>.");
                       // $('#balnaceinfo').addClass("alert alert-info");
                        $('#errorDiv').show();
                        //$('#balanceinfo').show();
                    }
                    else {
                        $('html, body').animate({ scrollTop: 0 }, '0.2');
                        $('#errorDiv').html(status);
                        $('#errorDiv').addClass("alert alert-danger");
                        $('#errorDiv').show();
                        $('#balanceinfo').hide();
                    }
                }
            }
        }

        //_______________________________________________ Cancel Button _____________________________

        function Cancel() {
            window.location.assign("ADefault.aspx");
        }

        
        function getBalance() {
                $.ajax({
                type: "POST",
                    url: "getData.asmx/GetWalletBalance",
                    data: "{ regno:'" + Regno + "',wallettype:'" + $('#ddlwallet').val() + "' }",
                    contentType: "application/json; charset=utf-8",
                    dataType: "json",
                success: balanceS,
                error: function (xhr, status, error) {
                    $('html, body').animate({ scrollTop: 0 }, '0.2');
                    $('#errorDiv').html("<button data-dismiss='alert' class='close'>×</button>" + '<%=  MSG.Show("Technical_Error") %>' + "");
                    $('#errorDiv').addClass("alert alert-danger");
                    $('#errorDiv').show();
                }

            });
        }
        function balanceS(msg) {
            $('#<%=txt_currentbal.ClientID%>').val(msg.d);
        }



    </script>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="Server">

    <div class="main-content">
        <div class="breadcrumbs">
            <ul>
                <li><a href="Default.aspx" title="">Home</a></li>
                <li><a href="#/" title="">Financial Manager</a></li>
                <li><a href="#/" title="">Deduct from wallet</a></li>
            </ul>
        </div>
        <div class="heading-sec">
            <div class="row">
                <div class="col-md-4 column">
                    <div class="heading-profile">
                        <h2>Deduct From Wallet</h2>
                        <span>Manage your deduction</span>
                    </div>
                </div>
                <div class="col-md-8 column hidden">
                    <div class="top-bar-chart">
                        <div class="quick-report">
                            <div class="quick-report-infos">
                                <p>Total Business</p>
                                <h3>$21,561.21</h3>
                            </div>
                            <span class="bar2">5,7,4,6,9,10,13,6,5,4,7,6,5,3</span>
                        </div>
                        <div class="quick-report">
                            <div class="quick-report-infos">
                                <p>Amount Distributed</p>
                                <h3>17,561</h3>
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
            
              <div class="row">
                    <div class="col-md-12">
                        <div class="inbox-sec">
                            <div class="row">
                                <div class="col-sm-12">
                                <div class="inbox-lists">
                                    <div class="inbox-action mainheading">
                                        <h4><i class="icon-money"></i>Deduction</h4>
                                        <span class="tools">
                                            <a href="javascript:;" class="icon-chevron-up"></a>
                                        </span>
                                    </div>

                                    <div id="errorDiv"></div>
                                    <div id="errorT" runat="server"></div>

                                    <div class="mesages-lists">
                                            <div id="searchDir" class="stepsForm sf-theme-red">
                                                <div class="row">
                                                    <div class="control-group">
                                                        <div class="col-sm-2">
                                                            <label class="label-d-height">User Name</label>
                                                            </div>

                                                        <div class="col-sm-4">
                                                            <div class="sf_columns">
                                                                <input type="text" id="txtSearch" class="autosuggest span10  classic-search" />
                                                                </div>
                                                        </div>

                                                    <div class="col-sm-3">

                                                                    
                                                                    <button class="btn sky-skin btn-9" type="button" id="SchButton" onclick="GetMember_Details();" runat="server">
                                                                        <i class="icon-search"></i>Submit
                                                                    </button>
                                                               </div>
                                    </div>
                                </div>
                            </div>

                                                    <p align="center" id="progressbar"></p>
                        </div>
                                </div>
                                </div>
                            </div>
                        </div>
                    </div>
               </div>
                    <!-- END Enter Evoucher -->
                        <!-- END Enter Evoucher -->
                      <div class="row">
                    <div class="col-md-12">
                        <div class="inbox-sec">
                            <div class="row">
                                <div class="col-sm-12">
                                <div class="inbox-lists">
                                    <div class="inbox-action mainheading">
                                        <h4><i class="icon-money"></i>Customer Details</h4>
                                        <span class="tools">
                                            <a href="javascript:;" class="icon-chevron-up"></a>
                                        </span>
                                    </div>


                                    <div id="Div_memberDetails" class="mesages-lists">

                                    <table class="table table-striped table-bordered table-advance  ">
                                        <thead>
                                            <tr>
                                                <th colspan="4">
                                                    <i class="icon-question-sign"></i>Customer Status
                                                </th>
                                            </tr>
                                        </thead>
                                        <tbody>
                                            <tr>
                                                <td width="15%">
                                                    <strong>User Name.</strong>
                                                </td>
                                                <td width="35%">
                                                    <label class="control-label" id="lbl_username">
                                                    </label>
                                                </td>
                                                <td width="15%">
                                                    <strong>Name</strong>
                                                </td>
                                                <td width="35%">
                                                    <label class="control-label" id="lbl_name">
                                                    </label>
                                                </td>
                                            </tr>
                                            <tr>
                                                <td width="15%">
                                                    <strong>Status</strong>
                                                </td>
                                                <td width="35%">
                                                    <label class="control-label" id="lbl_designation">
                                                    </label>
                                                </td>
                                                <td width="15%">
                                                    <strong>DOA</strong>
                                                </td>
                                                <td width="35%">
                                                    <label class="control-label" id="lbl_doj">
                                                    </label>
                                                </td>
                                            </tr>
                                            <tr>
                                                <td width="15%">
                                                    <strong>Sp. UserName</strong>
                                                </td>
                                                <td width="35%">
                                                    <label class="control-label" id="lbl_spousername">
                                                    </label>
                                                </td>
                                                <td width="15%">
                                                    <strong>Sp. Name</strong>
                                                </td>
                                                <td width="35%">
                                                    <label class="control-label" id="lbl_sponame">
                                                    </label>
                                                </td>
                                            </tr>
                                        </tbody>
                                    </table>
                                 </div>

                                </div>
                                </div>
                            </div>
                    </div>
                </div>
            </div>
                    <!-- END Member Details Status CONTENT -->
                    
                <!-- Deposit In Account CONTENT -->
             <div class="row">
                    <div class="col-md-12">
                        <div class="inbox-sec">
                            <div class="row">
                                <div class="col-sm-12">
                                <div class="inbox-lists">
                                    <div class="inbox-action mainheading">
                                        <h4><i class="icon-money"></i>Deduction Details</h4>
                                        <span class="tools">
                                            <a href="javascript:;" class="icon-chevron-up"></a>
                                        </span>
                                    </div>


                                     <div id="Div_AccountDetails" class="mesages-lists">
                                        <div class="row">
                                            <div id="balnaceinfo"><button data-dismiss="alert" class="close">×</button></div>
                                        </div>

                                         <div class="row">                                        
                                            <div class="control-group">
                                                <div class="col-sm-2">
                                                    <label class="label-d-height">Select Wallet</label>
                                                 </div>
                                                     <div class="col-sm-4">
                                                        <div class="sf_columns">
                                                        <select id="ddlwallet" class="form-control" data-placement="right" data-original-title="Select Wallet" onchange="getBalance()">
                                                            <option value="-1">-- Select Wallet --</option>
                                                            <option value="0">Commission Wallet</option>                                                         
                                                            <%--<option value="1">Token Wallet</option>     --%>                                                       
                                                            
                                                       </select>
                                                    </div>
                                                </div>
                                            </div>
                                        </div>

                                        <div class="row">
                                            
                                            <div class="control-group">
                                                <div class="col-sm-2">
                                                    <label class="label-d-height">Current Balance</label>
                                                 </div>
                                                     <div class="col-sm-4">
                                                        <div class="sf_columns">
                                                            <input disabled="disabled" id="txt_currentbal" runat="server" class="form-control" value="00" type="text"/>
                                                </div>
                                            </div>
                                        </div>
                                         </div>
                                              
                                        <div class="row">
                                            <div class="control-group">
                                                <div class="col-sm-2">
                                                    <label class="label-d-height">Deduction</label>
                                                </div>
                                                <div class="col-sm-4">
                                                    <div class="sf_columns">
                                                        <input class="form-control" id="txt_amount" type="text"/>
                                                </div>
                                                </div>
                                            </div>
                                       </div>

                                        <div class="row" style="padding-top: 10px; padding-bottom: 10px;">
                                            <div class="control-group">
                                                <div class="col-sm-2">
                                                    <label class="label-d-height">Remark</label>
                                            </div>
                                                <div class="col-sm-4">
                                                    <div class="sf_columns">

                                                <textarea class="form-control" id="txt_textarea" rows="2"></textarea>
                                            </div>
                                            </div>
                                           </div>
                                        </div>

                                        <div class="row">
                                            <div class="control-group">
                                                <div class="col-sm-2">
                                                    <label class="control-label"></label>
                                                </div>
                                                <div class="col-sm-4">
                                                    <div class="controls">

                                                <button class="btn btn-success" type="button" id="btSubmit" onclick="javascrip:Validate();">
                                                    <i class="icon-ok icon-white"></i>Deduct</button>
                                                <button class="btn btn-danger" runat="server" type="button" onclick="Cancel();" id="btCancel">
                                                    <i class="icon-ban-circle icon-white"></i>Cancel</button>
                                            </div>
                                                </div>
                                            </div>
                                        </div>

                                        <div class="row">
                                            &nbsp;
                                        </div>

                                    </div>
                                </div>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>

</div>      
         </div>
        </div>
</asp:Content>
