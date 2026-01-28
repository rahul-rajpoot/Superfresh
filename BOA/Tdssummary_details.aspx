<%@ Page Title="" Language="C#" MasterPageFile="~/BOA/adminDynamic.master" AutoEventWireup="true" CodeFile="Tdssummary_details.aspx.cs" Inherits="BOA_Tdssummary_details" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="Server">
  <link href="http://ajax.googleapis.com/ajax/libs/jqueryui/1.8.1/themes/base/jquery-ui.css" rel="stylesheet" type="text/css"/>
    <script type="text/javascript" src="http://ajax.googleapis.com/ajax/libs/jqueryui/1.8.1/jquery-ui.min.js"></script>  
    <link rel="stylesheet" type="text/css" href="../assets/gritter/css/jquery.gritter.css" />
    <link rel="stylesheet" type="text/css" href="../assets/uniform/css/uniform.default.css" />
    <link rel="stylesheet" type="text/css" href="../assets/chosen-bootstrap/chosen/chosen.css" />
    <link rel="stylesheet" type="text/css" href="../assets/bootstrap-daterangepicker/daterangepicker.css" />
    <link rel="stylesheet" type="text/css" href="../assets/bootstrap-datepicker/css/datepicker.css" />
    <link rel="stylesheet" href="../assets/data-tables/DT_bootstrap.css" />
    <script type="text/javascript" src="../assets/bootstrap-datepicker/js/bootstrap-datepicker.js"></script>
    <script type="text/javascript" src="../assets/bootstrap-daterangepicker/date.js"></script>
    <script type="text/javascript" src="../assets/bootstrap-daterangepicker/daterangepicker.js"></script>
    <script type="text/javascript" src="../assets/bootstrap-timepicker/js/bootstrap-timepicker.js"></script>
    <script src="../Controler%20JS/voucher_status.js" type="text/javascript"></script>
    <script src="../assets/bootstrap-inputmask/bootstrap-inputmask.min.js" type="text/javascript"></script>
    <link rel="stylesheet" href="//code.jquery.com/ui/1.11.4/themes/smoothness/jquery-ui.css">
    <!--- PAGE SPECIFIC SCRIPTS ENDS -->
    
    <style type="text/css">
        #example
        {
            width:100%;
        }
        </style>
      <script>
          $(function () {
              $("#fromdate").datepicker();
          });
  </script>
   <script>
       $(function () {
           $("#txtfiledaate").datepicker();
       });
  </script>
   <script>
       $(function () {
           $("#Todate").datepicker();
       });
  </script>
    <script type="text/javascript">
        var type_value = 0;
        var ADID = '0';
        var type = '0';
        var type_value = "ALL";
        var maxpayid = '0';
        var id = getQuery('id');
        jQuery(document).ready(function () {

            if (id != undefined) {
                ADID = id
                FilterListProductOrder();

            }

            $('#errordiv').html('');
            Getfinencialdate('');

            paylist();
           
        });

        function getQuery(key) {
            var temp = location.search.match(new RegExp(key + "=(.*?)($|\&)", "i"));
            if (!temp) return;
            return temp[1];
        }


        function Getfinencialdate(loginid) {

            $.ajax({
                type: "POST",
                url: "../BOA/getdatatdsreport.asmx/Getfinencialdate",
                data: "{regno:'" + ADID + "' }",
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                success: Bindfinencialdate,
                error: function (xhr, status, error) {
                }
            });
        }
        function Bindfinencialdate(msg) {
            var table = '';
            var jsonData = msg.d;

            for (var iCount = 0; iCount < jsonData.length; iCount++) {
                $("#fromdate").val(jsonData[iCount].Paydate);
            }

        }

        function getTDSreport(loginid, type, payid, fromdat, todate) {

            $.ajax({
                type: "POST",
                url: "../BOA/getdatatdsreport.asmx/GettdsSummaryreport",
                data: "{regno:'" + ADID + "',type:'" + type + "',payid:'" + payid + "',fromdat:'" + fromdat + "',todate:'" + todate + "'}",
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                success: BindActivetionRequest,
                error: function (xhr, status, error) {
                }
            });
        }
        function BindActivetionRequest(msg) {
            var totamt = 0;
            var tobv = 0;
            var nomem = 0;
            var table = '';
            var jsonData = msg.d;
            if (jsonData.length > 0) {
                $('#Button2').show();
            }
            else {
                $('#Button2').hide();
            }
            $('#paylist').hide();
            $('#example').dataTable().fnDestroy();
            for (var iCount = 0; iCount < jsonData.length; iCount++) {
                var row = '';

                var row = '<tr style="color:green;">';
                row += '<td>' + (iCount + 1) + '</td>';
                row += '<td> ' + jsonData[iCount].panno + '</td>';
                row += '<td> ' + jsonData[iCount].noofpan + '</td>';
                row += '<td> ' + jsonData[iCount].Gendate + '</td>';
                row += '<td> ' + jsonData[iCount].Paydate + '</td>';
                row += '<td> ' + jsonData[iCount].tdsfinerate + '</td>';
                row += '<td class="hidden-phone">' + jsonData[iCount].totalamount + '</td>';
                row += '<td class="hidden-phone">' + jsonData[iCount].tdsrate + '%</td>';
                row += '<td> ' + jsonData[iCount].totaltds + '</td>';



                row += '</tr>';


                table += row;
                nomem = parseInt(nomem) + parseInt(jsonData[iCount].noofpan);
                totamt = parseFloat(totamt) + parseFloat(jsonData[iCount].totalamount);
                tobv = parseFloat(tobv) + parseFloat(jsonData[iCount].totaltds)
            }

            $('#tdnoofmem').html(' No Of Member: ' +  nomem   + '   ');
            $('#lblpayoutDate').html(' Total Amount: ' + parseFloat(totamt).toFixed(2) + '   ');
            $('#lbltotbv').html('Total TDS Amount: ' + parseFloat(tobv).toFixed(2) + '');
            $('#printT').show();
            $('#repMsg').html(table);
            $('#progressdiv').html("");
            $('#example').dataTable().val(table);
        }

        function getUrlVars() {
            var vars = [], hash;
            var hashes = window.location.href.slice(window.location.href.indexOf('?') + 1).split('&');
            for (var i = 0; i < hashes.length; i++) {
                hash = hashes[i].split('=');
                vars.push(hash[0]);
                vars[hash[0]] = hash[1];
            }
            return vars;
        }
        function Reset() {

        }


      
        function FilterListProductOrder() {
            var type = '1';


            $('#progressdiv').html('<img src="../img/progress_loadings.GIF" />');
            setTimeout(function FilterListProductOrder() { getTDSreport(ADID, '0', '0', $('#fromdate').val(), $('#Todate').val()) }, 100);
        }
       
    </script>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="Server">
    <div id="main-content">
        <!-- BEGIN PAGE CONTAINER-->
        <div class="container-fluid">
            <div class="row-fluid">
                <div class="span12">
                    <h3 class="page-title">
                        TDS Summary Details <small></small>
                    </h3>
                    <ul class="breadcrumb">
                        <li><a href="Default.aspx"><i class="icon-home"></i></a><span class="divider">&nbsp;</span></li>
                        <li><a href="#">Financial Manager  </a> <span class="divider">&nbsp;</span></li>
                        <li>TDS Summary Details<span class="divider-last">&nbsp;</span></li>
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
            <!-- start:breadcrumb
    
    
            <!-- end:breadcrumb -->
            <div class="row-fluid">
               
                        <div class="widget">
                            <div class="widget-title">
                                <h4>
                                    <i class="icon-search"></i>Filter
                                </h4>
                                <span class="tools"><a href="javascript:;" class="icon-chevron-down"></a>
                                    <!--<a href="javascript:;" class="icon-remove"></a>-->
                                </span>
                            </div>
                            <div class="widget-body ">
                           
                                <div class="form-group span3">
                                  
                                           <input class="span10" type="text"   id="fromdate"  placeholder="Enter From Date" >
                                </div>
                                <div class="form-group span3"  >
                                     <input class="span10" type="text" placeholder="Enter To Date" id="Todate">
                                </div>
                                <div class="form-group span4">
                                    <button type="button" class="btn btn-success  " data-original-title="" title="" onclick="return FilterListProductOrder();">
                                        Apply Filter</button>&nbsp;<button  type="button" id="Button1" onclick="return recet();"
                                                class="btn btn-danger">
                                                <i class="icon-list"></i>Reset</button>
                                    <div class="form-group span2">
                                        <div id="progressdiv" class="span12">
                                        </div>
                                    </div>
                                </div>
                                 
                                <br clear="all" />
                            </div>
                           
                        </div>


                   
            </div>

           

            
                                <div class="row-fluid">
                                    <div class="span12">
                                        <div class="widget">
                                            <div class="widget-title">
                                                <h4>
                                                    <i class="icon-list-ol"></i>TDS Summary Detalis
                                                </h4>
                                                <span class="tools"><a href="javascript:;" onclick="tableToExcel('example', 'Team Business' , 'TABLE HEADER ALL LIST')"
                                                    class="icon-download-alt element" data-original-title="Download" data-toggle="tooltip"
                                                    data-placement="top"></a><a href="javascript:;" class="icon-print element" data-original-title="Print"
                                                        onclick="callPrint();" data-toggle="tooltip" data-placement="top"></a><a href="javascript:;"
                                                            class="icon-chevron-down"></a>
                                                    <!--<a href="javascript:;" class="icon-remove"></a>-->
                                                </span>
                                            </div>
                                            <div class="widget-body" id="printT" style="min-height: 300px;">
                                                <table class="table table-bordered table-hover" id="example" width="100%">
                                                    <thead>
                                                     <tr style="background-color: #F0F0F0;  " id="hide"  >
                                           
                                               <td colspan="3" style="font-weight:bold; color:Black; text-align:left" id="tdnoofmem">
                                                
                                               </td>
                                                <td colspan="3" style="font-weight:bold; color:Black" id="lblpayoutDate">
                                                
                                               </td>
                                               <td colspan="3" style="font-weight:bold; color:Black; text-align:left" id="lbltotbv">
                                                
                                               </td>
                                                                                          
                                            </tr>

                                                        <tr style="background-color: #F0F0F0">
                                                            <th>
                                                                #
                                                            </th>
                                                            <th>
                                                               Pan Card
                                                            </th>
                                                            <th>
                                                              No Of Mem.
                                                            </th>
                                                            <th>
                                                             Create Date
                                                            </th>
                                                            <th>
                                                             TDS File Ref. Date
                                                            </th>
                                                            <th>
                                                              TDS File Ref. No
                                                            </th>

                                                            <th>
                                                               Total Amount
                                                            </th>
                                                            <th>
                                                               TDS Rate
                                                            </th>
                                                            <th>
                                                              TDS Amount
                                                            </th>
                                                            
                                                            
                                                            
                                                        </tr>
                                                    </thead>
                                                    <tbody id="repMsg">
                                                    </tbody>
                                                </table>
                                               
                                                <br clear="all" />
                                            </div>

                                       




                                        </div>
                                    </div>
                                </div>
                          

        </div>
    </div>
<script type="text/javascript" src="../assets/chosen-bootstrap/chosen/chosen.jquery.min.js"></script>
        <script type="text/javascript" src="../assets/uniform/jquery.uniform.min.js"></script>
        <script type="text/javascript" src="../assets/data-tables/jquery.dataTables.js"></script>
        <script type="text/javascript" src="../assets/data-tables/DT_bootstrap.js"></script>

        <script type="text/javascript" src="../js/scripts.js"></script>
</asp:Content>

