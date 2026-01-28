<%@ Page Title="" Language="C#" MasterPageFile="~/BOM/newMaster.master" AutoEventWireup="true" EnableEventValidation="false" CodeFile="RequestPayout.aspx.cs" Inherits="BOM_newRequestPayout" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="Server">
    <script>
            function checkoldPassword2() {
                var ViewstateUsername = '<%= Session["MloginiD"]  %>';
                var old_password2 = $("#<%=txtPass.ClientID%>").val();
                $.ajax({
                    type: "POST",
                    url: "../BOA/getData.asmx/CheckOldTransPassword",
                    data: "{ loginid:'" + ViewstateUsername + "',oldpassword:'" + old_password2 + "'}",
                    contentType: "application/json; charset=utf-8",
                    dataType: "json",
                    success: checkoldPasswordSuccess2,
                    error: function (xhr, status, error) {

                    }

                });
            }
            function checkoldPasswordSuccess2(Resultold2) {
                var jsonData = Resultold2.d;
                switch (Resultold2.d) {
                    case "true":
                        $('#div1_old2').removeClass().addClass("control-group success");
                        $('#span1_old2').removeClass().addClass("input-success tooltips");
                        $('#i1_old2').removeClass().addClass("icon-ok");
                        $('#span1_old2').html("");
                        break;
                    case "false":
                        $('#div1_old2').removeClass().addClass("control-group error");
                        $('#span1_old2').removeClass().addClass("input-error tooltips");
                        $('#i1_old2').removeClass().addClass("icon-exclamation-sign");
                        $('#span1_old2').html("Please Enter Correct Security Pin");
                        break;
                }

            }

    </script>
    <script>
        //________________________________________________ Document ready _________________________________
        var Regno = 0;
        $(document).ready(function () {
            $("#TW").hide();
            Regno = '<%= Session["MaxReg"] %>';
            CheckBnkDTL();
//            ViewBankDetails();

        });

        
        function CheckBnkDTL() {

            $.ajax({
                type: "POST",
                url: "Getdata_member.asmx/CheckBankDetails",
                data: "{ regno: '" + Regno + "', Querytype:'View' }",
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                success: SuccessCheck,
                error: function (xhr, status, error) {
                    alert(error);
                }

            });
        }

        function SuccessCheck(Result) {

            if (Result.d == true) {
            }
            if (Result.d == false) {
                $('html, body').animate({ scrollTop: 0 }, '0.2');
                $('#errorDiv').html("<button data-dismiss='alert' class='close'>×</button><Strong>Warning : </Strong>Your bank details is incomplete");
                $('#errorDiv').addClass("alert alert-info");
                $('#errorDiv').show();
            }
        }
        
        //________________________________________________Get E-Voucher Details _________________________________


        function ViewBankDetails() {
            
            $.ajax({
                type: "POST",
                url: "Getdata_member.asmx/ViewBankDetails",
                data: "{ regno: '" + Regno + "', Querytype:'View' }",
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                success: BindEvoucherStatus,
                error: function (xhr, status, error) {
                    alert(error);
                }

            });
        }

        function BindEvoucherStatus(Result) {

            FillData(Result);
        }



        //________________________________________________Bind Label  _________________________________
        var Regno = 0;
        var fullname = "";
        function FillData(Result) {
            debugger;
            var jsonData = Result.d;
            
            $("#<%=txtaccountno.ClientID%>").val(jsonData[0].accountno);
            $("#<%=txtbankname.ClientID%>").val(jsonData[0].Bankname);

            $("#<%=txtnoacc.ClientID%>").val(jsonData[0].accountholdername);
            $("#<%=txtbtcAddress.ClientID%>").val(jsonData[0].BTC_Address);
        }
        
        function Cancel() {
            window.location.assign("Default.aspx");
        }

        // ___________________________________  Update Bank Details _______________________________
    </script>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="Server">
    <div class="app-content content">
        <div class="content-wrapper">
            <div class="content-header row">
                <div class="content-header-left col-md-8 col-12 mb-2 breadcrumb-new">
                    <h3 class="content-header-title mb-0 d-inline-block">Request Payout </h3>
                    <div class="row breadcrumbs-top d-inline-block">
                        <div class="breadcrumb-wrapper col-12">
                            <ol class="breadcrumb">
                               <li class="breadcrumb-item"><a href="default.aspx">Home</a></li>
                               <li class="breadcrumb-item active"><a href="#"> Request Payout </a></li>
                            </ol>
                        </div>
                    </div>
                </div>
            </div>
            <div class="content-body">
                <!-- Basic form layout section start -->
                <section>
                    <div class="row match-height">
                        <div class="col-md-12">
                            <div class="card">
                                <div class="card-header">
                                    <h4 class="card-title"><i class="la la-won"></i>Withdraw from Commission Wallet</h4>
                                    <a class="heading-elements-toggle"><i class="la la-ellipsis-v font-medium-3"></i></a>
                                    <div class="heading-elements">
                                        <ul class="list-inline mb-0">
                                            <li><a data-action="collapse"><i class="ft-minus"></i></a></li>
                                            <li><a data-action="reload"><i class="ft-rotate-cw"></i></a></li>
                                            <li><a data-action="expand"><i class="ft-maximize"></i></a></li>
                                            <li><a data-action="close"><i class="ft-x"></i></a></li>
                                        </ul>
                                    </div>
                                </div>
                                <div id="errorDiv"></div>
                                <div id="errorT" runat="server"></div>
                                <div class="card-content collapse show">
                                    <div class="card-body card-bodyother">
                                        <div class="row justify-content-md-center">
                                            <div class="col-md-12">
                                                <form class="form">
                                                    <div class="form-body">
                                                        <div class="row hidden"  id="BW">                                                            
                                                                <div class="col-sm-2">                                                                    
                                                                        BTC Wallet                                                                    
                                                                </div>
                                                             <div class="col-sm-10">
                                                                 <asp:TextBox ID="txtBtcWallet" CssClass="form-control" Enabled="false" runat="server" data-placement="right"></asp:TextBox>
                                                             </div>
                                                          </div>
                                                            <div class="row" style="margin-top:20px;">                                                            
                                                                <div class="col-sm-6">
                                                                    <div class="form-group">
                                                                        <label>Current Balance</label>
                                                                        <span class="add-on" style="height: 30px"><%= Session["CurrencySymbol"]%></span><input class="form-control" id="txt_currentbal" placeholder="Current Balance" runat="server" value="00" type="text" />
                                                                    </div>
                                                                 </div>
                                                                <div class="col-sm-3 hidden">
                                                                    <div class="form-group">
                                                                        <label>Withdrawal Balance</label>
                                                                        <span class="add-on" style="height: 30px"><%= Session["CurrencySymbol"]%></span><input class="form-control" id="txt_withdrawalBal" disabled placeholder="Withdrawal Balance" runat="server" value="00" type="text" />
                                                                    </div>
                                                                 </div>
                                                                <div class="col-sm-3 hidden">
                                                                    <div class="form-group">
                                                                        <label>Min Required Balance</label>
                                                                        <span class="add-on" style="height: 30px"><%= Session["CurrencySymbol"]%></span><input class="form-control" id="txt_minbal" disabled placeholder="Min Balance" runat="server" value="00" type="text" />
                                                                    </div>
                                                                 </div>
                                                                <div class="col-sm-6">
                                                                    <div class="form-group">
                                                                        <label>Amount</label>
                                                                        <span class="red">*</span>
                                                                        <span class="add-on" style="height: 30px"><%= Session["CurrencySymbol"]%></span>
                                                                        <input class="form-control" type="text" placeholder="Amount" value="0" runat="server" onkeypress="return IsNumeric(event);" ondrop="return false;" onpaste="return false;" id="txt_amount" />
                                                                    </div>
                                                                </div>
                                                          </div>   
                                                          <div class="row">
                                                            
                                                                <div class="col-sm-6">
                                                                    <div class="form-group">
                                                                        <label>Option</label>
                                                                        <span class="red">*</span>
                                                                            <asp:RadioButtonList ID="RadioButtonList1" runat="server" CssClass="" RepeatDirection="Horizontal" >
                                                                                <asp:ListItem Value="Bank Deposit" Selected="True"> Bank Deposit</asp:ListItem>
                                                                            </asp:RadioButtonList>
                                                                        
                                                            
                                                                        </div>
                                                                    </div>
                                                                
                                                                <div class="col-sm-6">
                                                                    <div class="form-group">
                                                                        <label>Bank Name</label>
                                                                        <span class="red">*</span>
                                                                        <input id="txtbankname" disabled="disabled" class="form-control" type="text" onkeyup="B1Validation(this.value);"  runat="server" data-placement="right" placeholder="Enter Bank Name"/>
                                                                    </div>
                                                                </div>

                                                            </div>
                                                            <div class="row">
                                                                
                                                                <div class="col-sm-6">
                                                                    <div class="form-group">
                                                                        <label>Account Name</label>
                                                                        <span class="red">*</span>
                                                                        <input id="txtnoacc" type="text" disabled="disabled" class="form-control" runat="server"/>
                                                                    </div>
                                                                 </div>

                                                                <div class="col-sm-3">
                                                                <div class="form-group">
                                                                    <label>Account Number</label>
                                                                    <span class="red">*</span>
                                                                    <input id="txtaccountno" type="text" disabled="disabled" onkeyup="B5Validation(this.value);" class="form-control"
                                                                        runat="server" data-placement="right" placeholder="Enter Account Number"/>
                                                                    <span id="span10" data-original-title="please write a valid Answer">
                                                                        <i id="i10"></i>
                                                                    </span>
                                                                </div>
                                                            </div>
                                                                <div class="col-sm-3">
                                                                <div class="form-group">
                                                                    <label>Bank Code</label>
                                                                    <span class="red">*</span>
                                                                    <input id="txtIFSC" type="text" disabled="disabled" class="form-control"
                                                                        runat="server" data-placement="right" placeholder="Enter IFSC"/>
                                                                    <span id="span101" data-original-title="please write a IFSC">
                                                                        <i id="i101"></i>
                                                                    </span>
                                                                </div>
                                                            </div>
                                                             </div>
                                                            <div class="row hidden">
                                                                <div class="span12">
                                                                    <div id="BTC1" class="control-group">
                                                                        <label class="control-label">
                                                                            <%--  BTC Address--%>
                                                                        </label>
                                                                        <div class="controls  input-icon">
                                                                            <asp:TextBox ID="txtbtcAddress" CssClass="span12"
                                                                                runat="server" data-placement="right" data-original-title="Enter Bank Name" Visible="false"></asp:TextBox>
                                                                            <span id="span6BTC" data-original-title="please write a valid Answer">
                                                                                <!--Tooltip-->
                                                                                <i id="i6BTC"></i></span>
                                                                        </div>
                                                                    </div>


                                                                </div>
                                                          </div> 
                                                        <div class="row">
                                                            <div class="col-sm-6">
                                                                 <div class="form-group">
                                                                    <label>Enter Security Pin</label>
                                                                     <asp:TextBox ID="txtPass" runat="server" TextMode="Password" class="form-control" TabIndex="2" onkeyup="checkoldPassword2();"></asp:TextBox>
                                                                     <span id="span1_old2" data-original-title="Please enter a valid security pin">
                                                                        <!--Tooltip-->
                                                                        <i id="i1_old2"></i>
                                                                        <!--Icon-->
                                                                    </span>
                                                                 </div>
                                                            </div>
                                                            <div class="col-sm-6">
                                                                 <div class="form-group">
                                                                    <label><span class="badge  badge-success"> Minimum Withdraw Amount <%= Session["CurrencySymbol"]%></span></label>
                                                                     
                                                                        <asp:Label ID="lblMinW" runat="server" class="form-control"></asp:Label>
                                                                     </div>
                                                                </div>
                                                        </div>
                                                    
                                                            <div class="form-actions center">
                                                                <asp:Button CssClass="btn btn-success" runat="server" ID="btSubmit" Text="Submit" OnClick="btSubmit_ServerClick" />
                                                                <button class="btn btn-danger" runat="server" type="button" onclick="Cancel();" id="btCancel"><i class="icon-ban-circle icon-white"></i>Cancel</button>
                                                            </div>
                                                
                                                         
                                                      </div>
                                                   </form>
                                            </div>
                                        </div>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </div>
                </section>
                <!-- // Basic form layout section end -->
            </div>
        </div>
    </div>
    <!-- ////////////////////////////////////////////////////////////////////////////-->

</asp:Content>
<asp:Content ID="Content3" ContentPlaceHolderID="ContentPlaceHolder2" runat="Server">
    <script type="text/javascript">

        $(window).load(function () {
            $('.is-shown18').addClass('active');
            $('.nav-item').removeClass('active');
        });

</script>
</asp:Content>

