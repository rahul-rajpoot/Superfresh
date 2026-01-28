<%@ Page Language="C#" AutoEventWireup="true" CodeFile="ActivateMerchants.aspx.cs"
    Inherits="BOA_ActivateMerchants" MasterPageFile="~/BOA/adminDynamic.master" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="Server">
    <!-- PAGE SPECIFIC SCRIPTS -->
    <link rel="stylesheet" type="text/css" href="../assets/gritter/css/jquery.gritter.css" />
    <link rel="stylesheet" type="text/css" href="../assets/uniform/css/uniform.default.css" />
    <link rel="stylesheet" type="text/css" href="../assets/chosen-bootstrap/chosen/chosen.css" />
    <link rel="stylesheet" type="text/css" href="../assets/bootstrap-daterangepicker/daterangepicker.css" />
    <link rel="stylesheet" href="../assets/data-tables/DT_bootstrap.css" />
    <!--- PAGE SPECIFIC SCRIPTS ENDS -->
    <style>
        .DisplayNone
        {
            display: none;
        }
    </style>
    <script>
        var CurrencyCode = '<%= Session["A_CurrencyCode"] %>';
        var CurrencyRate = '<%= Session["A_CurrencyRate"] %>';
        var CurrencySymbol = '<%= Session["A_CurrencySymbol"] %>';
        var mid = 0;
        //________________________________________________Document Ready _________________________________

        jQuery(document).ready(function () {
            $('#btn_update').attr('disabled', 'disabled')
            var midd = new Array();
            midd = getParams();
            mid = midd;
            if (mid != '0') {
                getActivationReq(mid);
            }

        });



        //___________________ get query string
        function getParams() {
            var idx = document.URL.indexOf('?');
            var params = 0;
            if (idx != -1) {
                var pairs = document.URL.substring(idx + 1, document.URL.length).split('=');
                params = pairs[1];
            }
            return params;
        }

        function getActivationReq(mid) {
            $.ajax({
                type: "POST",
                url: "getData.asmx/getMerchantRequest",
                data: "{mid:'" + mid + "'}",
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                success: BindActivetionRequest,
                error: function (xhr, status, error) {

                }

            });
        }
        function BindActivetionRequest(msg) {
            var table = '';
            var jsonData = msg.d;
            if (jsonData.length > 0) {
                $('#<%=txtname.ClientID %>').val(jsonData[0].name)
                $('#<%=Text2.ClientID %>').val(jsonData[0].Country)
               
                $('#<%=txtid.ClientID %>').val(jsonData[0].emailid)
            
                $('#<%=txtmobile.ClientID %>').val(jsonData[0].mobile)
              
                if (jsonData[0].active == "0") {
                    $('#<%=Text1.ClientID %>').val('Deactive')
                    $('#<%=Text1.ClientID %>').attr('disabled', 'disabled');
                }
                else {
                    $('#<%=Text1.ClientID %>').val('Active')
                    $('#<%=check1.ClientID %>').parent().addClass('checked');
                    $('#<%=Text1.ClientID %>').attr('disabled', 'disabled');
                }
                $('#<%=txtbusiness.ClientID %>').val(jsonData[0].BusinessName)
               
                $('#<%=txtzip.ClientID %>').val(jsonData[0].ZipCode)
             
                $('#<%=txtrequested_date.ClientID %>').val(jsonData[0].Requested_date)
            
                $('#<%=Text3.ClientID %>').val(jsonData[0].State);
            }
        }

        function enablebutton() {
            if ($('#<%=check1.ClientID %>').attr('checked')) {
                $('#btn_update').removeAttr('disabled');
            }
            else {
                $('#btn_update').attr('disabled', 'disabled');
            }
        }
        function updatemerchant() {
            var radio = 0;
            var MSP = '';
            var CardNo = '';
            if ($('#<%=check1.ClientID %>').attr('checked')) {
                radio = 1;
            }
            else {
                radio = 0;
            }
            MSP = $("#<%=Text2.ClientID%>").val(); //$('#<%=Text2.ClientID %>').va();
            CardNo = $("#<%=Text3.ClientID%>").val();
            $.ajax({
                type: "POST",
                url: "getData.asmx/updatemerchent",
                data: "{mid:'" + mid + "',active:'" + radio + "', MSP:'" + MSP + "', CARDNO:'" + CardNo + "'}",
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                success: BindActivetionRequest,
                error: function (xhr, status, error) {

                }

            });
            function BindActivetionRequest(result) {
                var selctedval = result.d;

                if (selctedval == '1') {
                    $("#btSubmit").attr('disabled', 'disabled');
                    $('#progressdiv').html('<img src="../img/progress_loadings.GIF" />');
                    setTimeout(function FilterListProductOrder() { sendmail() }, 100);

                }
                else if (selctedval == '2') {
                    $("#btSubmit").addClass('DisplayNone');
                    $('html, body').animate({ scrollTop: 0 }, '0.2');
                    $('#errorDiv').html("Card no. not exist !!");
                    $('#errorDiv').removeClass().addClass("<button data-dismiss='alert' class='close'>×</button> alert alert-error");
                    $('#errorDiv').show();
                }
                else if (selctedval == '4') {
                    $("#btSubmit").addClass('DisplayNone');
                    $('html, body').animate({ scrollTop: 0 }, '0.2');
                    $('#errorDiv').html("This card is not linked please use another !!");
                    $('#errorDiv').removeClass().addClass("<button data-dismiss='alert' class='close'>×</button> alert alert-error");
                    $('#errorDiv').show();
                }
                else if (selctedval == '3') {
                    $("#btSubmit").addClass('DisplayNone');
                    $('html, body').animate({ scrollTop: 0 }, '0.2');
                    $('#errorDiv').html("This card is already use !!");
                    $('#errorDiv').removeClass().addClass("<button data-dismiss='alert' class='close'>×</button> alert alert-error");
                    $('#errorDiv').show();
                }
                else if (selctedval == '5') {
                    $("#btSubmit").addClass('DisplayNone');
                    $('html, body').animate({ scrollTop: 0 }, '0.2');
                    $('#errorDiv').html("This card is already use !!");
                    $('#errorDiv').removeClass().addClass("<button data-dismiss='alert' class='close'>×</button> alert alert-error");
                    $('#errorDiv').show();
                }
                else {
                    $("#btSubmit").attr("disabled", "disabled");
                    $('html, body').animate({ scrollTop: 0 }, '0.2');
                    $('#errorDiv').html("Please try after some time !!");
                    $('#errorDiv').removeClass().addClass("<button data-dismiss='alert' class='close'>×</button> alert alert-error");
                    $('#errorDiv').show();

                }
            }
        }

        //_______________Method to send email_________________//
        function sendmail() {
            $.ajax({
                type: "POST",
                url: "getData.asmx/sendmail",
                data: "{mid:'" + mid + "'}",
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                success: BindActivetionRequest1,
                error: function (xhr, status, error) {
                }
            });
        }
        function BindActivetionRequest1(result) {
            var jsondata = result.d;
            if (jsondata == '1') {
                $('#progressdiv').html('');
                $("#btSubmit").attr('disabled', 'disabled');
                $('html, body').animate({ scrollTop: 0 }, '0.2');
                $('#errorDiv').html("Merchant Activate Successfully !!");
                $('#errorDiv').removeClass().addClass("<button data-dismiss='alert' class='close'>×</button> alert alert-success");
                $('#errorDiv').show();
            }
            else {
                $("#btSubmit").attr("disabled", "disabled");
                $('html, body').animate({ scrollTop: 0 }, '0.2');
                $('#errorDiv').html("Please try after some time !!");
                $('#errorDiv').removeClass().addClass("<button data-dismiss='alert' class='close'>×</button> alert alert-error");
                $('#errorDiv').show();
            }
        }
        function Reset() {
            window.location = "RequestedMerchant.aspx";
        }
        function callPrint() {
            w = window.open("printwelcome.htm?name=Product Order List", "", "location=0,status=1,scrollbars=1,width=1000,height=650");
            w.moveTo(0, 0);
        }


        function btn_update_onclick() {

        }

    </script>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="Server">
    <!-- BEGIN PAGE -->
    <div id="main-content">
        <!-- BEGIN PAGE CONTAINER-->
        <div class="container-fluid">
            <!-- BEGIN PAGE HEADER-->
            <div class="row-fluid">
                <div class="span12">
                    <%-- BEGIN
    THEME CUSTOMIZER--%>
                    <!-- END THEME CUSTOMIZER-->
                    <h3 class="page-title">
                        Activate Merchant <small></small>
                    </h3>
                </div>
            </div>
            <!-- END PAGE HEADER-->
            <!-- BEGINPAGE CONTENT-->
            <!-- BEGIN FORM-->
            <%-- <form action="#" class="form-horizontal">--%>
            <div class="form-horizontal">
                <!-- EVOUCHER DETAILS -->
                <div class="row-fluid">
                    <div class="span12">
                        <div class="widget" style="height: 350px;">
                            <div class="widget-title">
                                <h4>
                                    <i class="icon-credit-card"></i>Merchant Details</h4>
                                <span class="tools"><a href="javascript:;" class="icon-chevron-down"></a></span>
                            </div>
                            <div id="errorDiv">
                            </div>
                            <div class="widget-body">
                                <div class="span6">
                                    <div class="control-group">
                                        <label class="control-label">
                                            Merchent Id
                                        </label>
                                        <div class="controls input-icon">
                                            <input type="text" id="txtid" class="span8" runat="server" />
                                        </div>
                                    </div>
                                    <div class="control-group">
                                        <label class="control-label">
                                            Business Name</label>
                                        <div class="controls input-icon">
                                            <input type="text" id="txtbusiness" class="span8" runat="server" />
                                        </div>
                                    </div>
                                    <div class="control-group">
                                        <label class="control-label">
                                            Post Code
                                        </label>
                                        <div class="controls input-icon">
                                            <input type="text" id="txtzip" class="span8" runat="server" />
                                        </div>
                                    </div>
                                    <div class="control-group">
                                        <label class="control-label">
                                            Margin Share Per. (MSP)
                                        </label>
                                        <div class="controls input-icon">
                                            <input type="text" id="Text2" class="span8" runat="server" />%
                                        </div>
                                    </div>
                                    <div class="control-group">
                                        <label class="control-label">
                                            Status
                                        </label>
                                        <div class="controls input-icon">
                                            <input type="text" id="Text1" class="span8" runat="server" />
                                        </div>
                                    </div>
                                </div>
                                <div class="span6">
                                    <div class="control-group">
                                        <label class="control-label">
                                            Merchant Name</label>
                                        <div class="controls input-icon">
                                            <input type="text" id="txtname" class="span8" runat="server" />
                                        </div>
                                    </div>
                                    <div class="control-group">
                                        <label class="control-label">
                                            Mobile No.
                                        </label>
                                        <div class="controls input-icon">
                                            <input type="text" id="txtmobile" class="span8" runat="server" />
                                        </div>
                                    </div>
                                    <div class="control-group">
                                        <label class="control-label">
                                            Requested Date</label>
                                        <div class="controls input-icon">
                                            <input type="text" id="txtrequested_date" class="span8" runat="server" />
                                        </div>
                                    </div>
                                    <div class="control-group">
                                        <label class="control-label">
                                            Idea Card No.
                                        </label>
                                        <div class="controls input-icon">
                                            <input type="text" id="Text3" placeholder="Enter Idea Card No." class="span8" runat="server" />
                                        </div>
                                    </div>
                                    <div class="control-group">
                                        <label class="control-label">
                                            Active
                                        </label>
                                        <div class="controls">
                                            <asp:CheckBox ID="check1" runat="server" onchange="enablebutton();" />
                                        </div>
                                    </div>
                                </div>
                                <div id="progressdiv" class="span12 center">
                                </div>
                                <div class="span12 center">
                                    <button class="btn btn-success" type="button" id="btn_update" onclick="javascrip:updatemerchant();"
                                        tabindex="10">
                                        <i class="icon-ok icon-white"></i>Activate</button>
                                    <button class="btn btn-danger" runat="server" type="reset" id="btn_reset" onclick="Reset();">
                                        <i class="icon-remove icon-white"></i>Reject</button>
                                    <button class="btn btn-inverse" runat="server" type="reset" id="Button1" onclick="Reset();">
                                        <i class="con-remove-circle icon-white"></i>Cancel</button>
                                </div>
                            </div>
                            <br clear="all" />
                        </div>
                        <!-- END EVOUCHER DETAILS -->
                    </div>
                </div>
            </div>
            <!-- END FORM-->
            <!-- END PAGE CONTENT-->
            <!-- END PAGE CONTAINER-->
            <script type="text/javascript" src="../assets/data-tables/jquery.dataTables.js"></script>
            <script type="text/javascript" src="../assets/chosen-bootstrap/chosen/chosen.jquery.min.js"></script>
            <script type="text/javascript" src="../assets/uniform/jquery.uniform.min.js"></script>
            <script type="text/javascript" src="../assets/data-tables/DT_bootstrap.js"></script>
            <script type="text/javascript" src="../assets/bootstrap-datepicker/js/bootstrap-datepicker.js"></script>
            <script type="text/javascript" src="../assets/bootstrap-daterangepicker/date.js"></script>
            <script type="text/javascript" src="../assets/bootstrap-daterangepicker/daterangepicker.js"></script>
            <script src="../js/scripts.js"></script>
        </div>
    </div>
</asp:Content>
