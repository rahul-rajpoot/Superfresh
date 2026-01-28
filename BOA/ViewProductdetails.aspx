<%@ Page Title="" Language="C#" MasterPageFile="~/BOA/AdminMaster.master" AutoEventWireup="true" CodeFile="ViewProductdetails.aspx.cs" Inherits="BOA_ViewProductdetails" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
    <!-- PAGE SPECIFIC SCRIPTS -->
    <link rel="stylesheet" type="text/css" href="../assets/gritter/css/jquery.gritter.css" />
    <link rel="stylesheet" type="text/css" href="../assets/uniform/css/uniform.default.css" />
    <link rel="stylesheet" type="text/css" href="../assets/chosen-bootstrap/chosen/chosen.css" />
    <link rel="stylesheet" type="text/css" href="../assets/bootstrap-daterangepicker/daterangepicker.css" />
    <link rel="stylesheet" href="../assets/data-tables/DT_bootstrap.css" />
    <!--- PAGE SPECIFIC SCRIPTS ENDS -->
    <script type="text/javascript">

        jQuery(document).ready(function () {
            var mpoid = GetParameterValues('id');
            function GetParameterValues(param) {
                var url = window.location.href.slice(window.location.href.indexOf('?') + 1).split('&');
                for (var i = 0; i < url.length; i++) {
                    var urlparam = url[i].split('=');
                    if (urlparam[0] == param) {
                        return urlparam[1];
                    }
                }
            }
            if (mpoid == undefined) {
                getProductdetails('0');
            }
            else {

                //  GetEVoucherbysepinid(sepinid);
                getProductdetails(mpoid);
                ViewPending(mpoid);
            }

        });

//        function getUrlVars() {
//            var vars = [], hash;
//            var hashes = window.location.href.slice(window.location.href.indexOf('?') + 1).split('&');
//            for (var i = 0; i < hashes.length; i++) {
//                hash = hashes[i].split('=');
//                vars.push(hash[0]);
//                vars[hash[0]] = hash[1];

//            }
//            return vars;
//        }



        //_________________________Bind Grid_________________________
        function getProductdetails(mpoid) {
            $.ajax({
                type: "POST",
                url: "getData.asmx/getProductdetails",
                data: "{mpoid:'" + mpoid + "'}",
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                success: BindActivetionRequest1,
                error: function (xhr, status, error) {

                }

            });
        }
        function BindActivetionRequest1(msg) {

            var table = '';
            var jsonData = msg.d;
            for (var iCount = 0; iCount < jsonData.length; iCount++) {
                var row = '<tr>';
                row += '<td>' + (iCount + 1) + '</td>';
                row += '<td>' + jsonData[iCount].Companyname + '</td>';
                row += '<td>' + jsonData[iCount].Categoryname + '</td>';
                row += '<td>' + jsonData[iCount].orderdate + '</td>';  
                row += '</tr>';
                table += row;
            }
            $('#repMsg').html(table);
            $('#example').dataTable().val(table);

        }

        function callPrint() {
            w = window.open("printwelcome.htm?name=E-Voucher List", "", "location=0,status=1,scrollbars=1,width=1000,height=650");
            w.moveTo(0, 0);
        }

        //--------------------------------Bind Label------------------------
        function ViewPending(mpoid) {


            $.ajax({
                type: "POST",
                url: "getData.asmx/ViewPending",
                data: "{mpoid:" + mpoid + "}",
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                success: bindDetail1,
                error: function (xhr, status, error) {
                    $('#errorDiv').html("" + '<%=  MSG.Show("Invalid_UserId") %>' + "");
                    $('#errorDiv').addClass("alert alert-error");
                    $('#errorDiv').show();
                }

            });
        }
        function bindDetail1(msg) {
            var jsonData = msg.d;

            if (jsonData.length > 0) {
                var Susername = document.getElementById("lblusername");
                var ordernumber = document.getElementById("lblOrderNo");
                var package = document.getElementById("lblPackage");
                var orderdate = document.getElementById("lblOrderdate");
                var paymod = document.getElementById("lblpaymode");
                var paydat = document.getElementById("lblpaydate");
                var paybname = document.getElementById("lblbankname");
                var payref = document.getElementById("lblrefno");
                $('#errorDiv').hide();
                for (var iCount = 0; iCount < jsonData.length; iCount++) {
                    Susername.innerHTML = (jsonData[0].Username);
                    ordernumber.innerHTML = (jsonData[0].orderno);
                    package.innerHTML = (jsonData[0].Packname);
                    orderdate.innerHTML = (jsonData[0].orderdate);
                    paymod.innerHTML = (jsonData[0].paymentmode);
                    paydat.innerHTML = (jsonData[0].Paydate);
                    paybname.innerHTML = (jsonData[0].Bankname);
                    payref.innerHTML = (jsonData[0].Refno);
                }
            }
            else {

                Susername.innerHTML = "";
                ordernumber.innerHTML = "";
                package.innerHTML = "";
                orderdate.innerHTML = "";
                paymod.innerHTML = "";
                paydat.innerHTML = "";
                paybname.innerHTML = "";
                payref.innerHTML = "";
                $('#errorDiv').html("" + '<%=  MSG.Show("No_Record") %>' + "");
                $('#errorDiv').addClass("alert alert-error");
                $('#errorDiv').show();
                return false;
            }

        }




    </script>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">
    <!-- BEGIN PAGE -->
    <div id="main-content">
        <!-- BEGIN PAGE CONTAINER-->
        <div class="container-fluid">
            <!-- BEGIN PAGE HEADER-->
            <div class="row-fluid">
                <div class="span12">
                   
                    <h3 class="page-title">
                       Pending Dispatch List <small></small>
                    </h3>
                </div>
            </div>
            <!-- END PAGE HEADER-->
            <!-- BEGIN PAGE CONTENT-->
            <!-- BEGIN FORM-->
            <%-- <form action="#"   class="form-horizontal">--%>
            <div class="form-horizontal">
                <!-- EVOUCHER DETAILS -->
              

                 <div class="row-fluid" id="txtlabelshow">
                    <div class="span12">
                        <!-- BEGIN SAMPLE FORM widget-->
                        <div class="widget">
                            <div class="widget-title">
                                <h4>
                                    <i class="icon-credit-card"></i>Order Details :</h4>
                                <span class="tools"><a href="javascript:;" class="icon-chevron-down"></a></span>
                            </div>
                            <div class="widget-body">
                                <div action="#" class="form-horizontal">
                                    <div class="span6">
                                        <div class="control-group">
                                            <label class="control-label">
                                                UserID/Unique ID
                                            </label>
                                            <div class="controls">
                                                <label class="control-label" id="lblusername">
                                                </label>
                                            </div>
                                        </div>
                                          <div class="control-group">
                                            <label class="control-label">
                                                Order Date</label>
                                            <div class="controls">
                                                <label class="control-label" id="lblOrderdate">
                                                </label>
                                            </div>
                                        </div>
                                        <div class="control-group">
                                            <label class="control-label">
                                                Payment Mode
                                            </label>
                                            <div class="controls">
                                                <label class="control-label" id="lblpaymode">
                                                </label>
                                            </div>
                                        </div>
                                        <div class="control-group">
                                            <label class="control-label">
                                                Bank Name</label>
                                            <div class="controls">
                                                <label class="control-label" id="lblbankname">
                                                </label>
                                            </div>
                                        </div>
                                    </div>
                                    <div class="span6">
                                        <div class="control-group">
                                            <label class="control-label">
                                                Order No.
                                            </label>
                                            <div class="controls">
                                                <label class="control-label" id="lblOrderNo">
                                                </label>
                                            </div>
                                        </div>
                                     
                                         <div class="control-group">
                                            <label class="control-label">
                                                Dispatch Status</label>
                                            <div class="controls">
                                                <label class="control-label" id="lblPackage">
                                                </label>
                                            </div>
                                        </div>
                                        <div class="control-group">
                                            <label class="control-label">
                                                Payment Date
                                            </label>
                                            <div class="controls">
                                                <label class="control-label" id="lblpaydate">
                                                </label>
                                            </div>
                                        </div>
                                        <div class="control-group">
                                            <label class="control-label">
                                                Reference No.</label>
                                            <div class="controls">
                                                <label class="control-label" id="lblrefno">
                                                </label>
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

                <!-- EVOUCHER LIST  -->
                <div class="row-fluid">
                    <div class="span12">
                        <div class="widget">
                            <div class="widget-title">
                                <h4>
                                    <i class="icon-list-ol"></i>Pending Dispatch List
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
                                                Category
                                            </th>
                                            <th class="hidden-phone">
                                                Product Name
                                            </th>
                                            <th class="hidden-phone">
                                                Product Qty.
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

