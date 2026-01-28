<%@ Page Title="" Language="C#" MasterPageFile="~/BOM/newMaster.master" AutoEventWireup="true" CodeFile="Statement.aspx.cs" Inherits="BOM_newStatement" %>
<%@ Register Src="~/BOM/UserControl/TransactionDetail.ascx" TagPrefix="UserControl" TagName="Transaction" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="Server">
    <%--<script>
        $(function () {
            $("#datepicker").datepicker();
        });
    </script>
    <script>
        $(function () {
            $("#datepicker1").datepicker();
        });
    </script>--%>
    <script src="../Controler%20JS/transactionvalue.aspx.js" type="text/javascript"></script>
    <script type="text/javascript">
        var transtype;
        var type_value = 0;
        var ADID = '<%= Session["MaxReg"] %>';
        jQuery(document).ready(function () {
            wtype = getUrlVars()["id"];
            transtype = getUrlVars()["w"];
            getwallettype(wtype);
            $("#ddlwallet").val(wtype);
            $("#lblwT").html($("#ddlwallet :selected").text())
            

            if (transtype == undefined) {

                getAccountStatement(ADID, '', '', transtype, '-1', wtype);
            } else {

                getAccountStatement(ADID, '', '', transtype, '-1', wtype);
            }
            
        });

        //_________Get Account Statement of member Method _________//
        function getAccountStatement(regno, fromdate, todate, transtype, transactions, rpwallet) {
            if (fromdate == undefined) {
                fromdate = '';
            }                
            if (todate == undefined) {
                todate = '';
            }

            $.ajax({
                type: "POST",
                url: "../BOM/Getdata_member.asmx/getStatement",
                data: "{regno:'" + regno + "' ,fromdate:'" + fromdate + "',todate:'" + todate + "',transtype:'" + transtype + "' ,transaction:'" + transactions + "'  ,wallettype:'" + rpwallet + "'}",
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                success: BindActivetionRequest,
                error: function (xhr, status, error) {
                    alert(error);
                }
            });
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



        function BindActivetionRequest(msg) {
            var table = '';
            var jsonData = msg.d;
            $('#example').dataTable().fnDestroy();
            for (var iCount = 0; iCount < jsonData.length; iCount++) {
                var row = '<tr>';
                row += '<td>' + (iCount + 1) + '</td>';
                row += '<td class="hidden-phone">' + jsonData[iCount].batchconfdate + '</td>';
                row += '<td> ' + jsonData[iCount].name + '</td>';
                row += '<td class="hidden-phone">' + jsonData[iCount].totalamont + '</td>';
                row += '<td class="hidden-phone">' + jsonData[iCount].netpayable + '</td>';


                row += '</tr>';
                table += row;
            }
            $('#repMsg').html(table);
            $('#progressdiv').html("");
            $('#example').dataTable().val(table);
        }



        function getwallettype(wallet) {
                        
            if (wallet == '0') {
                Gertransaction('0');
                
            }
            else {
                BuildTransactionacwallet();
                
            }


        }

        function BuildTransactionacwallet() {
            var JoinCtr = 0;
            var RechargeCtr = 0;
            $("#ddltransaction").html('');
            $("#ddltransaction").html('Loading......');
            var table = '<option  value="-1" >Transaction Type</option>';
            table += '<option value="both">Both</option>';
            table += '<option value="c">Cr.</option>';
            table += '<option value="d">Db.</option>';

            $("#ddltransaction").html(table);
        }


        function Gertransaction(s) {
            var s = 1;
            
            $.ajax({
                type: "POST",
                url: "Getdata_member.asmx/Gettransaction",
                //Pass the "Count" parameter, via JSON object.
                data: "{did:1}",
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
            $("#ddltransaction").html('');
            $("#ddltransaction").html('Loading......');
            var table = '<option  value="-1" >Transaction Type</option>';
            var jsonData = msg.d;
            for (var iCount = 0; iCount < jsonData.length; iCount++) {
                table += '<option value=' + jsonData[iCount].dActive + '>' + jsonData[iCount].dmode + '</option>';
            }
            $("#ddltransaction").html(table);
        }

        function Reset() {

        }

        //_________Filter Method _________//
        function FilterListProductOrder() {
            var from = $('#txtdatefrom').val();
            var Dateto = $('#txtdateto').val();
            searchacddae();
            $('#progressdiv').html('<img src="../img/progress_loadings.GIF" />');
            setTimeout(function FilterListProductOrder() { getAccountStatement(ADID, $("#datepicker").val(), $("#datepicker1").val(), 'undefined', $("#ddltransaction").val(), $("#ddlwallet").val()) }, 100);
        }

        function callPrint() {
            w = window.open("printwelcome.htm?name=Account Satement", "", "location=0,status=1,scrollbars=1,width=1000,height=650");
            w.moveTo(0, 0);
        }
    </script>

</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="Server">

    <div class="app-content content">
  <div class="content-wrapper">
    <div class="content-header row">
      <div class="content-header-left col-md-6 col-12 mb-2 breadcrumb-new">
       <h3 class="content-header-title mb-0 d-inline-block">Statement</h3>
        <div class="row breadcrumbs-top d-inline-block">
          <div class="breadcrumb-wrapper col-12">
            <ol class="breadcrumb">
              <li class="breadcrumb-item"><a href="#"><div id="lblwT"></div> </a> </li>
              <li class="breadcrumb-item active">Statement</li>
            </ol>
          </div>
        </div>
      </div>
    </div>
    <div class="content-header row"> </div>
    <div class="content-body"><!-- eCommerce statistic --> 



    <div class="row match-height">
        <div class="col-xl-12 col-lg-12">
            <div class="card">
                <div class="card-content collpase show">
                    <div class="card-body card-bodyother">
            <UserControl:Transaction ID="Distributor1" runat="server" />
            
            </div></div></div>
            
            <div class="card">
                <div class="card-header">
                    <h4 class="card-title"><i class="ft-filter"></i> Filter</h4>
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
                <div class="card-content collpase show">
                    <div class="card-body card-bodyother">
                        <form class="form">
                            <div class="form-body">
                                <div class="row">
                                    <div class="col-sm-3">
                                        <div class="form-group mb-2">
                                            <label>Generated Date From</label>
                                            <input type="date" class="form-control square" placeholder="Generated Date From" name="fullname">
                                        </div>
                                    </div>
                                    <div class="col-sm-3">

                                        <div class="form-group mb-2">
                                            <label for="donationinput1">Generated Date To</label>
                                            <input type="date" class="form-control square" placeholder="Generated Date To" name="fullname">
                                        </div>
                                    </div>
                                    <div class="col-sm-3 hidden">

                                        <div class="form-group mb-2">
                                            <label>Wallet Type</label>
                                                    <select data-placeholder="Wallet" id="ddlwallet" class="form-control square" onchange="getwallettype(this.value);">
                                                        <option selected="selected" value="0">Commission</option>
                                                        <option value="1">5th Pair</option>
                                                        <option value="2">Lifestyle</option>
                                                        <option value="3">Leadership</option>
                                                        <option value="4">Advances</option>
                                                    </select>
                                               
                                            </div>
                                        </div>
                                      <div class="col-sm-3">
                                                <div class="form-group mb-2">
                                            <label>Bonus Type</label>                                          
                                                    <select data-placeholder="Transaction" id="ddltransaction" class="form-control square">
                                                    </select>
                                          </div>
                                    </div>

                                </div>
                            </div>
                            <div id="progressdiv" style="text-align: center"></div>
                            <div class="form-actions center">
                                <button onclick="return FilterListProductOrder();" id="btnlistvoucher" class="btn btn-success btn-min-width box-shadow-2 mr-1 mb-1" type="button"><i class="la la-check"></i> Submit</button>
                                <button class="btn btn-danger btn-min-width box-shadow-2 mr-1 mb-1" onclick="return Reset();" id="Button1" type="submit"><i class="la la-close"></i> Cancel</button>
                            </div>
                        </form>
                    </div>
                </div>
            </div>
        </div>
        <div class="col-md-12 order-md-1">
            <div class="card">
                <div class="card-head">
                    <div class="card-header">
                        <h4 class="card-title"><i class="ft-file-text"></i> Statement</h4>
                        <a class="heading-elements-toggle"><i class="la la-ellipsis-v font-medium-3"></i></a>
                        <div class="heading-elements">
                            <ul class="list-inline mb-0">
                                <li><a data-action="collapse"><i class="ft-minus"></i></a></li>
                                <li><a data-action="reload"><i class="ft-rotate-cw"></i></a></li>
                                <li><a data-action="expand"><i class="ft-maximize"></i></a></li>
                                 <li><a data-action="download" onclick="tableToExcel('example', 'Wallet Transaction' , 'All transaction');"><i class="ft-download-cloud"></i></a></li>
                                            <li><a data-action="printer" onclick="return callPrint();"><i class="ft-printer"></i></a></li>
                                <li><a data-action="close"><i class="ft-x"></i></a></li>
                            </ul>
                        </div>
                    </div>
                </div>
                <div class="card-content">
                    <div class="card-body card-bodyother">
                        <!-- Invoices List table -->
                        <div class="table-responsive"   id="printT">
                            <table id="example" class="table table-striped table-bordered" style="width: 100%">
                                <thead>
                                    <tr role="row">
                                        <th>#
                                        </th>
                                        <th>Date
                                        </th>
                                        <th>Particular
                                        </th>
                                        <th>Credit
                                        </th>
                                        <th>Debit
                                        </th>
                                    </tr>
                                </thead>
                                <tbody id="repMsg">
                                </tbody>
                                <tfoot>
                                </tfoot>

                            </table>
                        </div>
                        <!--/ Invoices table -->
                    </div>
                </div>

            </div>
        </div>
        <!--/ Basic Horizontal Timeline -->
    </div>




          </div>
        </div>
      </div>

</asp:Content>
<asp:Content ID="Content3" ContentPlaceHolderID="ContentPlaceHolder2" runat="Server">
    <script type="text/javascript">

        $(window).load(function () {
            $('.is-shown20').addClass('active');
            $('.nav-item').removeClass('active');
        });

    </script>
</asp:Content>

