<%@ Page Title="" Language="C#" MasterPageFile="~/BOA/AdminMaster.master" AutoEventWireup="true"
    CodeFile="EpinTransactionInvoice.aspx.cs" Inherits="BOA_EpinTransactionInvoice" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="Server">
    <!-- PAGE SPECIFIC SCRIPTS -->
    <link rel="stylesheet" type="text/css" href="../assets/gritter/css/jquery.gritter.css" />
    <link rel="stylesheet" type="text/css" href="../assets/uniform/css/uniform.default.css" />
    <link rel="stylesheet" type="text/css" href="../assets/chosen-bootstrap/chosen/chosen.css" />
    <link rel="stylesheet" href="../assets/data-tables/DT_bootstrap.css" />
    <!--- PAGE SPECIFIC SCRIPTS ENDS -->
    <script src="../js/jquery-1.7.2.min.js" type="text/javascript"></script>
    <script>
        var CurrencyCode = '<%= Session["A_CurrencyCode"] %>';
        var CurrencyRate = '<%= Session["A_CurrencyRate"] %>';
        var CurrencySymbol = '<%= Session["A_CurrencySymbol"] %>';
        var TransactionID = 0;
        //______________________ Document Ready ____________________

        jQuery(document).ready(function () {
            // Query String Values Get
            params = getParams();
            TransactionID = unescape(params["TransactionID"]);
            GetAllMessage();
            GetkitDetails();
        });


        //________________________________________________Query String  _________________________________

        function getParams() {
            var idx = document.URL.indexOf('?');
            var params = new Array();
            if (idx != -1) {
                var pairs = document.URL.substring(idx + 1, document.URL.length).split('&');
                for (var i = 0; i < pairs.length; i++) {
                    nameVal = pairs[i].split('=');
                    params[nameVal[0]] = nameVal[1];
                }
            }
            else {
                window.location.assign("trans_voucher.aspx")
            }

            return params;

        }

        //_______________________ Message Box Bind ______________________


        function GetkitDetails() {

            var _Invoice = {};
            _Invoice.TransactionNo = TransactionID;
            $.ajax({
                type: "POST",
                url: "getData.asmx/EpinTransactionInvoice_kitDetails",
                data: "{invoice:" + JSON.stringify(_Invoice) + " }",
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                success: BuildTableKitDetails,
                error: function (xhr, status, error) {
                    alert(xhr.statusText);
                }
            });
        }
        function BuildTableKitDetails(msg) {
            var table = '';
            var jsonData = msg.d;
            for (var iCount = 0; iCount < jsonData.length; iCount++) {
                var row = '<tr>';
                row += '<td>' + (iCount + 1) + '</td>';

                row += ' <td class="hidden-480">' + jsonData[iCount].epinnumber + ' </td>';
                row += ' <td class="hidden-480">' + (parseFloat(jsonData[iCount].kitprice) * parseFloat(CurrencyRate)).toFixed(2) + '</td> ';
                row += '<td class="hidden-480">' + jsonData[iCount].Qty + '</td>  ';
                row += ' <td>' + (parseFloat(jsonData[iCount].TotalAmount) * parseFloat(CurrencyRate)).toFixed(2) + '</td>';
                row += '</tr>';

                table += row;
            }
            $('#repMsg').html(table);
        }

        function GetAllMessage() {
            var _Invoice = {};
            _Invoice.TransactionNo = TransactionID;

            $.ajax({
                type: "POST",
                url: "getData.asmx/EpinTransactionInvoice",
                data: "{invoice:" + JSON.stringify(_Invoice) + " }",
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

            document.getElementById('P_Name').innerHTML = jsonData[0].P_Name;
            document.getElementById('P_Address').innerHTML = jsonData[0].P_Address;            
            document.getElementById('P_City').innerHTML = jsonData[0].P_City;
            document.getElementById('P_Pincode').innerHTML = jsonData[0].P_Pincode;
            document.getElementById("ctl00_ContentPlaceHolder1_P_Mobile").innerHTML = jsonData[0].P_Mobile;

            document.getElementById('S_Name').innerHTML = jsonData[0].S_Name;
            document.getElementById('S_Address').innerHTML = jsonData[0].S_Address;
            document.getElementById('S_City').innerHTML = jsonData[0].S_City;
            document.getElementById("ctl00_ContentPlaceHolder1_S_Mobile").innerHTML = jsonData[0].P_Mobile;

            document.getElementById("ctl00_ContentPlaceHolder1_InvoiceNo").innerHTML = jsonData[0].InvoiceNo;
            document.getElementById("ctl00_ContentPlaceHolder1_Date").innerHTML = jsonData[0].Date;
            document.getElementById("ctl00_ContentPlaceHolder1_DuaDate").innerHTML = jsonData[0].DuaDate;
            document.getElementById("ctl00_ContentPlaceHolder1_TotalAmount").innerHTML = (parseFloat(jsonData[0].TotalAmount) * parseFloat(CurrencyRate)).toFixed(2);
            
            document.getElementById('TotalAmount').innerHTML = (parseFloat(jsonData[0].TotalAmount) * parseFloat(CurrencyRate)).toFixed(2);
        }

        //_______________________________________________ Print _________________________________________


        function callPrint() {
            w = window.open("printWelcomeinvoice.htm", "", "location=0,status=1,scrollbars=1,width=950,height=650");
            w.moveTo(0, 0);
        }
    </script>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="Server">
       <div class="main-content">
         <div class="breadcrumbs">
            <ul>
              <li><a href="Default.aspx" title="">Dashboard</a></li>
                <li><a href="#" title="">E-Pin Manager</a></li>
              <li><a href="#" title="">E-Pin Transactions</a></li>
            </ul>
        </div>
        <div class="heading-sec">
            <div class="row">
                <div class="col-md-4 column">
                    <div class="heading-profile">
                        <h2>E-Pin Transaction </h2>
                        <span>Invoice</span>
                    </div>
                </div>
                <div class="col-md-8 column hidden">
                    <div class="top-bar-chart">
                        <div class="quick-report">
                            <div class="quick-report-infos">
                                <p>Total Business</p>
                                <h3><%= Session["A_CurrencySymbol"]%>
                                    <asp:Label ID="lblTotalAmount" runat="server" Text="XXXXX"></asp:Label></h3>
                            </div>
                            <span class="bar2">5,7,4,6,9,10,13,6,5,4,7,6,5,3</span>
                        </div>
                        <div class="quick-report">
                            <div class="quick-report-infos">
                                <p>Amount Distributed</p>
                                <h3><%= Session["A_CurrencySymbol"]%>
                                    <asp:Label ID="lblAmountDistributed" runat="server" Text="XXXXX"></asp:Label></h3>

                            </div>
                            <span class="bar">2,3,7,4,6,9,5,4,3,4,6,4,2</span>
                        </div>
                    </div>
                    <!-- Top Bar Chart -->
                </div>
            </div>
        </div>


        <div class="panel-content ng-scope">
	   <div id="main-content">
            <!-- BEGIN PAGE CONTENT-->
            <div id="printT" class="row">
                <div class="col-sm-12">
                    <div class="widget">
                        
                        <div class="widget-body printarea">
                            <div class="row" id="invoice-company-details">
                                <div class="col-md-6 col-sm-12 text-left">
                                    <img src="../img/logo.png" width="250px" height="80px" alt="">
                                </div>
                                <div class="col-md-6 col-sm-12 text-left">
                                    INVOICE
                                </div>
                            </div>
                            
                            <div class="row">
                                <div class="col-md-4 col-sm-6">
                                    <div class="media">
                                        <div class="media-body" style="padding-left:20px;">
                                        <h5>
                                            ADDRESS</h5>
                                        <p>
                                            <span id="P_Name"></span>
                                            <br />
                                            <span id="P_Address"></span>
                                            <%--<span id="InvoiceNo"></span>--%>
                                            <br />
                                            <span id="P_City"></span>, Zip- <span id="P_Pincode"></span>
                                            <br />
                                            Mob: 
                                            <asp:Label ID="P_Mobile" runat="server" Text="Label"></asp:Label><br />
                                        </p>
                                    </div>
                                    </div>
                                </div>
                                <div class="col-md-4 col-sm-6">
                                    <div class="media">
                                        <div class="media-body">
                                    <h5>
                                        BILLING ADDRESS</h5>
                                    <p>
                                        <span id="S_Name"></span>
                                        <br />
                                        <span id="S_Address"></span>
                                        <br />
                                        <span id="S_City"></span>, Zip- <span id="S_Pincode"></span>
                                        <br />
                                        Mob: <asp:Label ID="S_Mobile" runat="server" Text="Label"></asp:Label>
                                    </p>
                                </div>
                                    </div>
                                </div>
                                <div class="col-md-4 col-sm-6">
                                    <div class="media">
                                        <div class="media-body">
                                    <h5>
                                        INVOICE INFO</h5>
                                    <p>
                                        Invoice Number : <strong><asp:Label ID="InvoiceNo" runat="server" Text="Label"></asp:Label></strong><br />
                                        Invoice Date : <asp:Label ID="Date" runat="server" Text="Label"></asp:Label><br />
                                        Due Date : <asp:Label ID="DuaDate" runat="server" Text="Label"></asp:Label><br />
                                        Invoice Status : Paid
                                    </p>
                                </div>
                                    </div>
                                </div>
                            </div>
                            <div class="space20">
                            </div>
                            <div class="space20">
                            </div>
                            <div class="row-fluid">
                                <table class="table  table-advance  table-striped table-hover   ">
                                    <thead>
                                        <tr>
                                            <th>
                                                #
                                            </th>
                                            <th class="hidden-480">
                                                E-Pin No.
                                            </th>
                                            <th class="hidden-480">
                                                E-Pin Price(<%= Session["A_CurrencySymbol"]%>)
                                            </th>
                                            <th class="hidden-480">
                                                Quantity
                                            </th>
                                            <th>
                                                Total(<%= Session["A_CurrencySymbol"]%>)
                                            </th>
                                        </tr>
                                    </thead>
                                    <tbody id="repMsg">
                                    </tbody>
                                </table>
                            </div>
                            <div class="space20">
                            </div>
                            <div class="row-fluid">
                                <div class="span4 invoice-block pull-right">
                                    <ul class="unstyled amounts">
                                        <li><strong>Sub - Total amount :</strong>
                                            <%= Session["A_CurrencySymbol"]%>
                                            &nbsp;<asp:Label ID="TotalAmount" runat="server" Text=""></asp:Label>
                                            &nbsp;
                                            <%= Session["A_CurrencyCode"]%>
                                        </li>
                                    </ul>
                                </div>
                            </div>
                            <div class="space20">
                            </div>
                            <div id="p_div" class="row-fluid text-center">
                                <a class="btn btn-success btn-large hidden-print" onclick="callPrint();" id="print">
                                    Print <i class="icon-print icon-big"></i></a>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
            <!-- END PAGE CONTENT-->
   </div>
            </div>
       </div>
    
    
</asp:Content>
