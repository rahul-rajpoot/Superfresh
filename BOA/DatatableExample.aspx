<%@ Page Title="" Language="C#" MasterPageFile="~/BOA/adminDynamic.master" AutoEventWireup="true" CodeFile="DatatableExample.aspx.cs" Inherits="BOA_DatatableExample" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="Server">
    <!-- PAGE SPECIFIC SCRIPTS -->
    <link rel="stylesheet" type="text/css" href="../assets/gritter/css/jquery.gritter.css" />
    <link rel="stylesheet" type="text/css" href="../assets/uniform/css/uniform.default.css" />
    <link rel="stylesheet" type="text/css" href="../assets/chosen-bootstrap/chosen/chosen.css" />
    <link rel="stylesheet" type="text/css" href="../assets/bootstrap-daterangepicker/daterangepicker.css" />
    <link rel="stylesheet" href="../assets/data-tables/DT_bootstrap.css" />
    <!--- PAGE SPECIFIC SCRIPTS ENDS -->
 <%--  <script src="http://code.jquery.com/jquery-1.11.1.min.js" type="text/javascript"></script>--%>
    <script src="http://cdn.datatables.net/1.10.2/js/jquery.dataTables.min.js" type="text/javascript"></script>
 <%--   <link href="http://cdn.datatables.net/1.10.2/css/jquery.dataTables.css" rel="stylesheet" type="text/css" /> --%>
 
     <script>
         $(document).ready(function () {
              
            
             GetEVoucher('', '', '', '');
         });
   </script>
      
    <script>


        //________________________________________________Document Ready _________________________________


//        $(document).ready(function () {
        //            GetEVoucher('', '', '', '');
//        });
 

        //_______________________________________________Get All E- Voucher List _________________________________________


        function GetEVoucher(kid, datefrom, dateto, loginid) {
           
    
     
            $.ajax({
                type: "POST",
                url: "getData.asmx/ListEVouchers",
                data: "{kid:'" + kid + "', solddate_from:'" + datefrom + "', solddate_to : '" + dateto + "',loginid:'" + loginid + "'}",
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                success: BindListVoucher,
                error: function (xhr, status, error) {
                    alert(xhr.statusText);
                }

            });
            
        }
        function BindListVoucher(msg) {
        
            var table = '';
            var jsonData = msg.d;
            
            for (var iCount = 0; iCount < jsonData.length; iCount++) {
                var row = '<tr>';

                row += '<td>' + (iCount + 1) + '</td>';
                row += '<td><a href="Default.aspx?id=' + jsonData[iCount].epinNumber + '">' + jsonData[iCount].epinNumber + '</a></td>';
                row += '<td>' + jsonData[iCount].kitType + '</td>';
                row += '<td class="hidden-phone">' + jsonData[iCount].SoldTo + '</td>';
                row += '<td>' + jsonData[iCount].gDate + '</td>';
                row += '<td>' + jsonData[iCount].SName + '</td>';
           
                row += '</tr>';
                table += row;

            }
            $('#repMsg').html(table);
            $('#example').dataTable()._fnClearTable();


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
                        List Vouchers <small></small>
                    </h3>
                    <ul class="breadcrumb">
                        <li><a href="Default.aspx"><i class="icon-home"></i></a><span class="divider">&nbsp;</span></li>
                        <li><a href="">Evoucher</a> <span class="divider">&nbsp;</span></li>
                        <li><a href="list_voucher.aspx">List Evoucher</a><span class="divider-last">&nbsp;</span></li>
                    </ul>
                </div>
            </div>
            <!-- END PAGE HEADER-->
            <!-- BEGIN PAGE CONTENT-->
            <!-- BEGIN FORM-->
            <%-- <form action="#"   class="form-horizontal">--%>
              <div   class="form-horizontal">
            <!-- EVOUCHER DETAILS -->
             
            <!-- END EVOUCHER DETAILS -->
              </div>
            <!-- END FORM-->
            <!-- EVOUCHER LIST  -->
            <div class="row-fluid">
                <div class="span12">
                    <div class="widget">
                        <div class="widget-title">
                            <h4>
                                <i class="icon-list-ol"></i>Evoucher List
                            </h4>
                            <span class="tools"><a href="javascript:;" class="icon-download-alt element" data-original-title="Download" data-toggle="tooltip" data-placement="top"></a><a href="javascript:;" class="icon-print element" data-original-title="Print" onclick="callPrint();" data-toggle="tooltip" data-placement="top"></a><a href="javascript:;" class="icon-chevron-down"></a>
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
                                            Evoucher
                                        </th>
                                        <th class="hidden-phone">
                                            Kit Type
                                        </th>
                                        <th>
                                            Sold To
                                        </th>
                                        <th class="hidden-phone">
                                            Date
                                        </th>
                                        <th>
                                            Reg<span class="hidden-phone">istered</span> By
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
  <script src="../assets/bootstrap/js/bootstrap.min.js"></script>
  <%-- >
    
    <script src="../js/jquery.blockui.js"></script>--%>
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
</asp:Content>