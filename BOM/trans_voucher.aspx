<%@ Page Title="" Language="C#" MasterPageFile="~/BOM/CustomerMaster.master" AutoEventWireup="true" CodeFile="trans_voucher.aspx.cs" Inherits="BOA_trans_voucher" %>
<%@ Register Src="~/BOM/UserControl/DistributorDetails.ascx" TagPrefix="UserControl"
    TagName="Distributor" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">

    <link rel="stylesheet" type="text/css" href="../assets/gritter/css/jquery.gritter.css" />
    <link rel="stylesheet" type="text/css" href="../assets/uniform/css/uniform.default.css" />
    <link rel="stylesheet" type="text/css" href="../assets/chosen-bootstrap/chosen/chosen.css" />
    <link rel="stylesheet" type="text/css" href="../assets/bootstrap-daterangepicker/daterangepicker.css" />
    <link rel="stylesheet" type="text/css" href="../assets/bootstrap-datepicker/css/datepicker.css" />
    <link rel="stylesheet" href="../assets/data-tables/DT_bootstrap.css" />
     <script>
         $(function () {
             $("#datepicker").datepicker();
         });
    </script>
    <script>
        $(function () {
            $("#datepicker1").datepicker();
        });
    </script>
    <style type="text/css">
        .widget-body
        {
            padding: 5px 15px !important;
        }
        #example_wrapper
        {
            height: 333px !important;
            overflow-y: scroll;
            padding-right: 2px;
            margin-top: 8px;
        }
    </style>
    <!--- PAGE SPECIFIC SCRIPTS ENDS -->
    <%--    
    <script src="../Controler%20JS/trans_voucher.aspx.js" type="text/javascript"></script>--%>
    <script>
        //________________________________________________Document Ready _________________________________
        var CurrencyCode = '<%= Session["A_CurrencyCode"] %>';
        var CurrencyRate = '<%= Session["CurrencyRate"] %>';
        var CurrencySymbol = '<%= Session["A_CurrencySymbol"] %>';
        var login = '<%=  Session["Mloginid"] %>';

        jQuery(document).ready(function () {
            
            getKit('0');
            GetEVoucher('1', '', '', login,'');
        });



        //_______________________________________________Kit Bind _________________________________________

        function getKit(s) {
            $.ajax({
                type: "POST",
                url: "../BOA/getData.asmx/GetKit",
                //Pass the "Count" parameter, via JSON object.
                data: "{kid:'" + s + "', kitType:'-1'}",
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                success: BuildTable,
                error: function (xhr, status, error) {

                }

            });
        }
        function BuildTable(msg) {
            var JoinCtr = 0;
            var RechargeCtr = 0;

            var table = '<option  value="0" >---- Select ----</option>';
            var jsonData = msg.d;
            for (var iCount = 0; iCount < jsonData.length; iCount++) {
                if (jsonData[iCount].kitType == '0' && JoinCtr == '0') {
                    JoinCtr = JoinCtr + 1;
                    table += ' ---- Select Pin Code ----';
                }
                if (jsonData[iCount].kitType == '1' && RechargeCtr == '0') {
                    RechargeCtr = RechargeCtr + 1;
                    table += '<optgroup label="---- Package ----" />'
                }
                else {
                }
                table += '<option value=' + jsonData[iCount].kID + '>' + jsonData[iCount].kitCode + '</option>';
            }
            $('#sel1').html(table);
            $('#sel1').val(1);

        }


        //_______________________________________________Get All E- Voucher List _________________________________________


        function GetEVoucher(kid, datefrom, dateto, loginid,TRANSID) {

            $.ajax({
                type: "POST",
                url: "Getdata_member.asmx/TransactionEvoucherList",
                data: "{kid:'" + kid + "', solddate_from:'" + datefrom + "', solddate_to : '" + dateto + "',loginid:'" + loginid + "' ,TRANSID:'" + TRANSID + "'}",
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
                row += '<td><a href="EpinTransactionInvoice.aspx?TransactionID=' + jsonData[iCount].Id + '">' + jsonData[iCount].Id + '</a></td>';
                row += '<td class="hidden-phone">' + jsonData[iCount].Date + '</td>';
                row += '<td>' + jsonData[iCount].Quantity + '</td>';
                row += '<td>' + jsonData[iCount].kittype + '</td>';
                row += '<td>' + (parseFloat(jsonData[iCount].kitprice) * parseFloat(CurrencyRate)).toFixed(2) + '</td>';
                row += '<td class="hidden-phone">' + (parseFloat(jsonData[iCount].Amount) * parseFloat(CurrencyRate)).toFixed(2) + '</td>';
                row += '<td class="hidden-phone" >' + jsonData[iCount].loginid + '</td>';
                row += '<td class="hidden-phone" >' + jsonData[iCount].Name + '</td>';
             
                row += '<td class="hidden-phone">' + jsonData[iCount].Paymentmode + '</td>';
                row += '</tr>';
                table += row;
            }

            $('#repMsg').html(table);
            $('#example').dataTable().val(table);
            $('#progressdiv').html("");
            $('#progressicon_text').html("");

        }
        //_______________________________________________ Username Search on (TextChang) _________________________________________



        //_______________________________________________ Kit Code Search on (Kit Item Change) _________________________________________

        function GetListEVoucher_ByKitID() {
            var kid = $('#sel1').val();
            if (kid <= 0) {

                $('#progressdiv').html('<img src="../img/progress_loading.GIF" alt="Please Wait.." />');
                setTimeout(function GetListEVoucher_ByKitID() { GetEVoucher('', '', '', login) }, 100);
            }
            else {

                $('#progressdiv').html('<img src="../img/progress_loading.GIF" alt="Please Wait.." />');
                setTimeout(function GetListEVoucher_ByKitID() { GetEVoucher(kid, '', '', login); }, 100);
            }
        }

        //_______________________________________________ Filter Kid, Username and Sale Date on List Evoucher Button _________________________________________

        function FilterListEvoucher() {
            var kid = '';
//            var transid = $('#txttransid').val();
//            alert(transid);
//            var validchar = "0123456789";
//            if (!validchar.match(transid)) {
                $('#progressdiv').html('<img src="../img/progress_loading.GIF" alt="Please Wait.." />');
                setTimeout(function FilterListEvoucher() { GetEVoucher(1, $('#datepicker').val(), $('#datepicker1').val(), login, ''); }, 100);
//            }
//            else {
//                $('html, body').animate({ scrollTop: 0 }, '0.2');
//                $('#errordiv').html("<button data-dismiss='alert' class='close'>×</button>Enter valid TransID");
//                $('#errordiv').addClass("alert alert-warning");
//                $('#errordiv').show();
//                return false;
//            }
        }

        //_______________________________________________ Print _________________________________________

        function callPrint() {
            w = window.open("printwelcome.htm?name=Card Transaction", "", "location=0,status=1,scrollbars=1,width=1300,height=650");
            w.moveTo(0, 0);
        }

        //________________________________________________Cancel   _________________________________

        function Cancel() {
            window.location.assign("CardTransactionHistory.aspx")
        }

    </script>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">
     <ol class="breadcrumb">
        <li><a href="#">KYC Manager</a></li>
        <li class="active">Transaction Pin</li>
    </ol>
    <usercontrol:distributor ID="Distributroid1" runat="server" />
    <!-- end:breadcrumb -->
    <div class="row">
        <div class="col-lg-12">
            <div class="col-lg-3">
                <div class="widget" style="height: 348px !important;">
                    <div class="widget-title">
                        <h4>
                            <i class="icon-search"></i>Filter</h4>
                        <span class="tools"><a href="javascript:;" class="icon-chevron-down"></a></span>
                    </div>
                    <div id="errordiv">
                    </div>
                    <div class="widget-body">
                        <div class="control-group" style="display: none;">
                            <label class="control-label">
                                Card
                            </label>
                            <div class="controls">
                                <%--
                                 <select data-placeholder="-- Select Kit Code--" class="span8 chosen" tabindex="2" onchange="return GetListEVoucher_ByKitID();"  id="sel1"> --%>
                                <select data-placeholder="-- Select KYC Code--" class="span8" tabindex="-1" id="sel1"
                                    onchange="return GetListEVoucher_ByKitID();">
                                </select>
                            </div>
                        </div>
                        <div class="form-group" style="display:none">
                            <label class="control-label">
                                Transaction No.
                            </label>
                            <div class="controls">
                                <div class="form-group" style="margin-bottom: 5px;">
                                    <input type="text" placeholder="Transaction No." id="txttransid" class="form-control m-bot15"
                                        style="height: 27px; font-size: 12px;">
                                </div>
                            </div>
                        </div>
                        <div class="form-group">
                            <label class="control-label">
                                Transaction Date From
                            </label>
                            <div class="controls">
                                <div class="form-group" style="margin-bottom: 5px;">
                                    <input type="text" class="form-control m-bot15" placeholder="Trans Date From" id="datepicker"
                                        style="height: 27px; font-size: 12px;">
                                </div>
                            </div>
                        </div>
                        <div class="form-group">
                            <label class="control-label">
                                Transaction Date To
                            </label>
                            <div class="controls">
                                <div class="form-group" style="margin-bottom: 5px;">
                                    <input type="text" class="form-control m-bot15" placeholder="Trans Date To" id="datepicker1"
                                        style="height: 27px; font-size: 12px;">
                                </div>
                            </div>
                        </div>
                        <hr />
                        <div id="progressdiv" style="text-align:center">
                        </div>
                        <div  style="text-align:center">
                        
                       
                        <button type="button" class="btn btn-danger" data-original-title="" title="" onclick="return FilterListEvoucher();"
                            style="font-size: 12px; padding: 5px 10px; text-indent: 4px; font-stretch: extra-expanded;
                            line-height: 13px;">
                            Apply Filter</button>
                         </div>
                    </div>
                </div>
            </div>
            <div class="col-lg-9" style="font-size: 11px;">
                <div class="row-fluid">
                    <div class="span12">
                        <div class="widget" style="height: 348px !important;">
                            <div class="widget-title">
                                <h4>
                                    <i class="icon-list-ol"></i>Pin Transaction(s)
                                </h4>
                                <span class="tools"><a href="#" onclick="tableToExcel('example','Card Transaction Histroy','Card Transaction Histroy List')"
                                    class="icon-download-alt element" data-original-title="Download" data-toggle="tooltip"
                                    data-placement="top"></a><a href="javascript:;" class="icon-print element" data-original-title="Print"
                                        onclick="callPrint();" data-toggle="tooltip" data-placement="top"></a><a href="javascript:;"
                                            class="icon-chevron-down"></a>
                                    <!--<a href="javascript:;" class="icon-remove"></a>-->
                                </span>
                            </div>
                            <div class="widget-body" id="printT">
                              <table class="table table-bordered table-hover" id="example">
                                    <thead>
                                      <tr style="background-color:#F0F0F0">
                                       <th width="2%">#</th>
                                       <th width="8%">Trans ID</th>
                                       <th width="9%">Date</th>
                                       <th width="9%">No. of KYC-Pin</th>
                                       <th width="9%">Kit Type</th>
                                       <th width="9%" class="hidden-phone">Kit Price(<%= Session["CurrencySymbol"]%>)</th>
                                       <th width="10%" class="hidden-phone">Amount(<%= Session["CurrencySymbol"]%>)</th>
                                       <th width="10%" class="hidden-phone">User ID</th>
                                       <th width="12%" class="hidden-phone">Name</th>
                                      
                                       <th width="8%" class="hidden-phone">Payment Mode</th>
                                      </tr>
                                    </thead>
                                <tbody id="repMsg">
                                </tbody>
                                </table>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>
    <script type="text/javascript" src="../assets/bootstrap-datepicker/js/bootstrap-datepicker.js"></script>
    <script type="text/javascript" src="../assets/bootstrap-daterangepicker/date.js"></script>
    <script type="text/javascript" src="../assets/bootstrap-daterangepicker/daterangepicker.js"></script>
    <script type="text/javascript" src="../assets/bootstrap-timepicker/js/bootstrap-timepicker.js"></script>
    <script type="text/javascript" src="../assets/chosen-bootstrap/chosen/chosen.jquery.min.js"></script>
    <script type="text/javascript" src="../assets/uniform/jquery.uniform.min.js"></script>
    <script type="text/javascript" src="../assets/data-tables/jquery.dataTables.js"></script>
    <script type="text/javascript" src="../assets/data-tables/DT_bootstrap.js"></script>
    <script src="../js/scripts.js"></script>
</asp:Content>

