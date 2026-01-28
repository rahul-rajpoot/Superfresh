<%@ Page Language="C#" AutoEventWireup="true" CodeFile="ActivationRequest.aspx.cs"
    MasterPageFile="~/BOA/adminDynamic.master" Inherits="BOA_ActivationRequest" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <!-- PAGE SPECIFIC SCRIPTS -->
    <link rel="stylesheet" type="text/css" href="../assets/gritter/css/jquery.gritter.css" />
    <link rel="stylesheet" type="text/css" href="../assets/uniform/css/uniform.default.css" />
    <link rel="stylesheet" type="text/css" href="../assets/chosen-bootstrap/chosen/chosen.css" />
    <link rel="stylesheet" type="text/css" href="../assets/bootstrap-daterangepicker/daterangepicker.css" />
    <link rel="stylesheet" href="../assets/data-tables/DT_bootstrap.css" />
    <!--- PAGE SPECIFIC SCRIPTS ENDS -->
    <script type="text/javascript">
      
        jQuery(document).ready(function () {
            getActivationReq('0');
           
            //  getActivationRequestlist1('');

        });



        //_________________________Bind Grid_________________________
        function getActivationReq(Reqno) {
            $.ajax({
                type: "POST",
                url: "getData.asmx/getActivationRequestlist",
                data: "{reqid:'" + Reqno + "'}",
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
            for (var iCount = 0; iCount < jsonData.length; iCount++) {
                var row = '<tr>';
                row += '<td>' + (iCount + 1) + '</td>';
                row += '<td>' + jsonData[iCount].Username + '</td>';
                // row += '<td>' + jsonData[iCount].Reqno + '</td>';
                row += '<td>' + jsonData[iCount].Reqdate + '</td>';
                row += '<td>' + jsonData[iCount].Packname + '</td>';
                row += '<td>' + jsonData[iCount].MOP + '</td>';
                row += '<td>' + jsonData[iCount].RefNo + '</td>';
                row += '<td>' + jsonData[iCount].BankName + '</td>';
                row += '<td>' + jsonData[iCount].Amount + '</td>';
                //  row += '<td>' + jsonData[iCount].Active + '</td>';
                row += '<td class="hidden-phone"> <a href="ActivateM.aspx?id=' + jsonData[iCount].Reqno + '" onclick="return Edit(' + jsonData[iCount].Username + ');" style="text-decoration:none;"><span class="label label-' + jsonData[iCount].Activeclass + '">' + jsonData[iCount].Active + '</span></a></td>';
                row += '</tr>';
                table += row;
            }
            $('#repMsg').html(table);
            $('#example').dataTable().val(table);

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
                $("#<%= Button1.ClientID%>").removeAttr("disabled", "disabled");
                $('#errorDiv').hide();
                $('#errorDiv').hide();
            }
            else {

                $('#errorDiv').html("" + '<%=  MSG.Show("Invalid_UserId") %>' + "");
                $('#errorDiv').addClass("alert alert-error");
                $("#<%= Button1.ClientID%>").attr("disabled", "disabled");
                $('#errorDiv').show();
            }
            if (jsonData.length > 0) {

                if (jsonData[0].confpayno != "0") {
                    confpay = jsonData[0].confpayno;
                   
                }
               
            }
           
        }

        function redic() {
            
            if (confpay == '0') {

                window.location = "ActivateM.aspx?Usename='" + $("#<%=txtUserName.ClientID%>").val() + "'";
            }
            else {
                window.location = "ActivationDetails.aspx?Usename='" + $("#<%=txtUserName.ClientID%>").val() + "'";
            }
        }
        function callPrint() {
            w = window.open("printwelcome.htm?name=E-Voucher List", "", "location=0,status=1,scrollbars=1,width=1000,height=650");
            w.moveTo(0, 0);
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
                    <!-- BEGIN THEME CUSTOMIZER
                   <div id="theme-change" class="hidden-phone">
                       <i class="icon-cogs"></i>
                        <span class="settings">
                            <span class="text">Theme:</span>
                            <span class="colors">
                                <span class="color-default" data-style="default"></span>
                                <span class="color-gray" data-style="gray"></span>
                                <span class="color-purple" data-style="purple"></span>
                                <span class="color-navy-blue" data-style="navy-blue"></span>
                            </span>
                        </span>
                   </div>-->
                    <!-- END THEME CUSTOMIZER-->
                    <h3 class="page-title">
                        Activation Request list <small></small>
                    </h3>
                </div>
            </div>
            <!-- END PAGE HEADER-->
            <!-- BEGIN PAGE CONTENT-->
            <!-- BEGIN FORM-->
            <%-- <form action="#"   class="form-horizontal">--%>
            <div class="form-horizontal">
                <!-- EVOUCHER DETAILS -->
                <div class="row-fluid">
                    <div class="span12">
                        <div class="widget">
                            <div class="widget-title">
                                <h4>
                                    <i class="icon-credit-card"></i>Activation Member</h4>
                                <span class="tools"><a href="javascript:;" class="icon-chevron-down"></a></span>
                            </div>
                            <div id="errorDiv">
                            </div>
                            <div id="errorT" runat="server">
                            </div>
                            <div id="Div2">
                            </div>
                            <div class="widget-body">
                                <div class="span6">
                                    <div class="control-group">
                                        <label class="control-label">
                                            User Name</label>
                                        <div class="controls input-icon">
                                            <div class="input-append">
                                                <input type="text" id="txtUserName" runat="server" class="span8" onkeyup="return getMem();">
                                                <button class="btn" type="button" id="Button1" runat="server" onserverclick="Button1_Click">
                                                    <i class="icon-search"></i>
                                                </button>
                                            </div>
                                        </div>
                                    </div>
                                </div>
                                <br clear="all">
                            </div>
                        </div>
                    </div>
                    <!-- END EVOUCHER DETAILS -->
                </div>
                <!-- END FORM-->
                <!-- EVOUCHER LIST  -->
                <div class="row-fluid">
                    <div class="span12">
                        <div class="widget">
                            <div class="widget-title">
                                <h4>
                                    <i class="icon-list-ol"></i>Request List
                                </h4>
                                <span class="tools"><a href="javascript:;" class="icon-download-alt element" data-original-title="Download"
                                    data-toggle="tooltip" data-placement="top"></a><a href="javascript:;" class="icon-print element"
                                        data-original-title="Print" onclick="callPrint();" data-toggle="tooltip" data-placement="top">
                                    </a><a href="javascript:;" class="icon-chevron-down"></a>
                                    <!--<a href="javascript:;" class="icon-remove"></a>-->
                                </span>
                            </div>
                            <div class="widget-body" id="printT">
                                <table class="table table-bordered table-hover" id="example">
                                    <thead>
                                        <tr style="background-color: #F0F0F0">
                                            <th>
                                                #
                                            </th>
                                            <th>
                                                User Name
                                            </th>
                                            <%--  <th>
                                            Req. No.
                                        </th>--%>
                                            <th>
                                                Req. Date
                                            </th>
                                            <th>
                                                Package
                                            </th>
                                            <th>
                                                Mode Of Pay.
                                            </th>
                                            <th>
                                                Ref. No.
                                            </th>
                                            <th>
                                                Bank Name
                                            </th>
                                            <th>
                                                Amount
                                            </th>
                                            <th>
                                                Status
                                            </th>
                                        </tr>
                                    </thead>
                                    <tbody id="repMsg">
                                    </tbody>
                                </table>
                            </div>
                        </div>
                    </div>
                </div>
                <!-- END EVOUCHER LIST -->
                <!-- END PAGE CONTENT-->
            </div>
            <!-- END PAGE CONTAINER-->
        </div>
        <!-- END PAGE -->
        <!-- BEGIN JAVASCRIPTS -->
        <!-- Load javascripts at bottom, this will reduce page load time -->
        <!-- ie8 fixes -->
        <!--[if lt IE 9]>
   <script src="js/excanvas.js"></script>
   <script src="js/respond.js"></script>
   <![endif]-->
        <script type="text/javascript" src="../assets/chosen-bootstrap/chosen/chosen.jquery.min.js"></script>
        <script type="text/javascript" src="../assets/uniform/jquery.uniform.min.js"></script>
        <script type="text/javascript" src="../assets/data-tables/jquery.dataTables.js"></script>
        <script type="text/javascript" src="../assets/data-tables/DT_bootstrap.js"></script>
        <script type="text/javascript" src="../assets/bootstrap-datepicker/js/bootstrap-datepicker.js"></script>
        <script type="text/javascript" src="../assets/bootstrap-daterangepicker/date.js"></script>
        <script type="text/javascript" src="../assets/bootstrap-daterangepicker/daterangepicker.js"></script>
        <script src="../js/scripts.js"></script>
        <!-- END JAVASCRIPTS -->
    </div>
</asp:Content>
