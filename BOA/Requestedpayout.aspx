<%@ Page Title="" Language="C#" MasterPageFile="~/BOA/AdminMaster.master" AutoEventWireup="true" CodeFile="Requestedpayout.aspx.cs" Inherits="BOA_Requestedpayout" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="Server">
    <link rel="stylesheet" type="text/css" href="../assets/gritter/css/jquery.gritter.css" />
    <link rel="stylesheet" type="text/css" href="../assets/uniform/css/uniform.default.css" />
    <link rel="stylesheet" type="text/css" href="../assets/chosen-bootstrap/chosen/chosen.css" />
    <link rel="stylesheet" type="text/css" href="../assets/bootstrap-daterangepicker/daterangepicker.css" />
    <link rel="stylesheet" href="../assets/data-tables/DT_bootstrap.css" />
     
    <script>
        //________________________________________________Document Ready _________________________________
        var CurrencyCode = '<%= Session["A_CurrencyCode"] %>';
        var CurrencyRate = '<%= Session["A_CurrencyRate"] %>';
        var CurrencySymbol = '<%= Session["A_CurrencySymbol"] %>';

        jQuery(document).ready(function () {
            GetEVoucher('', '', '', '0');
        });

        //_______________________________________________Get All E- Voucher List _________________________________________

        function GetEVoucher(loginid, fromdate, todate, tr_status) {
            $.ajax({
                type: "POST",
                url: "getData.asmx/PayoutRequested",
                data: "{loginid:'" + loginid + "', solddate_from : '" + fromdate + "',solddate_to : '" + todate + "',status:'" + tr_status + "'}",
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
                row += '<td>' + jsonData[iCount].WalletType + '</td>';                
                row += '<td class="hidden-phone" ><a target="_blank" href="paymentRequestDetails.aspx?id=' + jsonData[iCount].Encrypacid + '">' + jsonData[iCount].Requestedid + '</a></td>';
                row += '<td>' + jsonData[iCount].Requesteddate + '</td>';
                row += '<td >' + jsonData[iCount].username + '</td>';
                row += '<td class="hidden-phone">' + jsonData[iCount].Mobileno + '</td>';
                row += '<td>' + (parseFloat(jsonData[iCount].Amount) * parseFloat(CurrencyRate)).toFixed(2) + '</td>';
                row += '<td >' + jsonData[iCount].Remarks + '</td>';
                row += '<td><span class="'+ jsonData[iCount].StatusCode + '">' + jsonData[iCount].Status + '</span></td>';
                row += '<td><a target="_blank" href="WDeatil.aspx?data=' + jsonData[iCount].Encrypacid + '"  disabled="' + jsonData[iCount].sCode + '" style="text-decoration:none;"><i class="icon-pencil"></i><span class="hidden-phone"> Approve</span> </a> | <a href="WDeatil.aspx?data=' + jsonData[iCount].Encrypacid + '"  disabled="' + jsonData[iCount].sCode + '" style="text-decoration:none;"><i class="icon-remove"></i><span class="hidden-phone"> Reject</span> </a></td>';
                row += '</tr>';
                table += row;
            }

            $('#repMsg').html(table);
            $('#example').dataTable().val(table);
            $('#DisableDiv').html("");
            $('#progressicon_text').html("");
        }

        //___________ Edit
        function AppWithdraw(requestID) {
            // alert(requestID);
            $.ajax({
                type: "POST",
                url: "getData.asmx/editWithdraw",
                data: "{requestID:'" + requestID + "', qType:'1'}",
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                success: function () {
                    alert("Approved");
                    GetEVoucher('', '', '', '');
                },
                error: function (xhr, status, error) {
                    alert(xhr.statusText);
                }

            });

        }
        //___________ Edit
        function RejWithdraw(requestID) {

            $.ajax({
                type: "POST",
                url: "getData.asmx/editWithdraw",
                data: "{requestID:'" + requestID + "', qType:'2'}",
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                success: function () {
                    alert("Rejected");
                },
                error: function (xhr, status, error) {
                    alert(xhr.statusText);
                }

            });

        }

        //_______________________________________________ Username Search on (TextChang) _________________________________________

        function GetMemberWise() {
            if ($("#<%=txtUserName.ClientID%>").val().length >= 0) {

                $('#progressicon_text').html('<img src="../assets/pre-loader/Textpreloader.GIF"   />');
                setTimeout(function GetMemberWise() { GetEVoucher('', '', ''); }, 100);
            }
        }

        //_______________________________________________ Kit Code Search on (Kit Item Change) _________________________________________

        function GetListEVoucher_ByKitID() {
            var status_values = $('#ddl_status').val();

            $('#DisableDiv').html('<div style="text-align:center"><img src="../img/progress_loading.GIF" /></div>');
            setTimeout(function () { GetEVoucher('', '', '', status_values) }, 3000)

            GetEVoucher('', '', '', status_values);
        }

        //_______________________________________________ Filter Kid, Username and Sale Date on List Evoucher Button _________________________________________

        function FilterListEvoucher() {

            var username = $('#<%=txtUserName.ClientID%>').val();
         var fromDate = $("#datepicker1").val();
         var toDate = $("#datepicker2").val();
         var ddl_status = $('#ddl_status').val();

         $('#DisableDiv').html('<div style="text-align:center"><img src="../img/progress_loading.GIF" /></div>');
         setTimeout(function FilterListEvoucher() { GetEVoucher(username, fromDate, toDate, ddl_status) }, 100)
     }

     //_______________________________________________ Print _________________________________________

     function callPrint() {
         w = window.open("printwelcome.htm?name=Requested Payout", "", "location=0,status=1,scrollbars=1,width=1000,height=650");
         w.moveTo(0, 0);
     }
    </script>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="Server">

    <div class="main-content">
        <div class="breadcrumbs">
            <ul>
                <li><a href="Default.aspx" title="">Home</a></li>
                <li><a href="#/" title="">Financial Manager</a></li>
                <li><a href="#/" title="">Pending Payouts</a></li>
            </ul>
        </div>
        <div class="heading-sec">
            <div class="row">
                <div class="col-md-4 column">
                    <div class="heading-profile">
                        <h2>Requested Payouts</h2>
                        <span>Manage your payouts requested by users</span>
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
                <!-- BEGIN PAGE CONTAINER-->
                <div class="row">
                    <div class="col-md-12">
                        <div class="inbox-sec">
                            <div class="row">
                                <div class="col-sm-12">
                                <div class="inbox-lists">
                                    <div class="inbox-action mainheading">
                                        <h4><i class="icon-money"></i>Filter</h4>
                                        <span class="tools">
                                            <a href="javascript:;" class="icon-chevron-up"></a>
                                        </span>
                                    </div>
                                     <div class="mesages-lists">
                                            <div id="searchDir" class="stepsForm sf-theme-red">

                                                <div id="errorDiv"></div>
                                                <div id="DisableDiv" style="height: 10px;"></div>
                                                <div class="widget-body">
                                                    
                                                    <div class="col-sm-6">
                                                        <div class="control-group">
                                                            <label class="control-label">
                                                                Select Requested Date From
                                                            </label>
                                                            <div class="controls">
                                                              <input type="date" class="form-control square" id="datepicker1" placeholder="Pay Date From" name="datepicker1" />
                                                                
                                                            </div>
                                                        </div>
                                                    </div>
                                                    <div class="col-sm-6">
                                                        <div class="control-group">
                                                            <label class="control-label">
                                                                Select Requested Date TO
                                                            </label>
                                                            <div class="controls">
                                                                <input type="date" class="form-control square" id="datepicker2" placeholder="Pay Date To" name="datepicker2" />
                                                            </div>
                                                        </div>
                                                    </div>
                                                </div>
                                                <div class="widget-body">
                                                    <div class="col-sm-6">
                                                        <div class="control-group">
                                                            <label class="control-label">
                                                                User Name</label>
                                                            <div class="controls controls input-icon">
                                                                <input type="text" id="txtUserName" class="span8" onkeyup="return GetMemberWise();" runat="server" />
                                                                <span id="span_id_fname" class="input-warning ">
                                                                    <i id="progressicon_text"></i>
                                                                </span>
                                                            </div>
                                                        </div>
                                                    </div>
                                                    <div class="col-sm-6">
                                                        <div class="control-group">
                                                            <label class="control-label">
                                                                Status</label>
                                                            <div class="controls">
                                                                <select data-placeholder="-- Select Status --" class="chosen span8" tabindex="-1" id="ddl_status" onchange="return GetListEVoucher_ByKitID();">
                                                                    <option value=""></option>
                                                                    <optgroup label="Status">
                                                                        <option value="">View All</option>
                                                                        <option value="1">Confirmed</option>
                                                                        <option value="0">Pending</option>
                                                                        <option value="2">Rejected</option>
                                                                    </optgroup>
                                                                </select>
                                                            </div>
                                                        </div>
                                                    </div>                                                    
                                                </div>
                                                <div class="widget-body">
                                                    <div class="col-sm-12">
                                                        <div class="control-group">
                                                            <div class="controls">
                                                                <button type="button" id="btnlistvoucher" onclick="return FilterListEvoucher();" class="btn btn-success">
                                                                    <i class="icon-list"></i>&nbsp;List Requested Payout</button>
                                                            </div>
                                                        </div>
                                                    </div>
                                                </div>
                                   
                                            </div>
                                    </div>
                                 </div>
                            </div>
                        </div>
                                <!-- END FORM-->
                                    </div>
                                </div>
                            </div> 
                

                <div class="row">
                    <div class="col-md-12">
                            <div class="inbox-sec">
                                    <div class="row">
                                        <div class="col-sm-12">
                                        <div class="inbox-lists">
                                            <div class="inbox-action mainheading">
                                                <h4><i class="icon-money"></i>Requested Payout</h4>
                                                <span class="tools">
                                                    <a href="javascript:;" class="icon-chevron-up"></a>
                                                </span>
                                            </div>
                                             <div class="mesages-lists">
                                                <div class="widget-body" id="printT">
                                                    <table class="table table-bordered table-hover" id="example">
                                                        <thead>
                                                            <tr style="background-color: #F0F0F0">
                                                                <th>#
                                                                </th>
                                                                <th>Wallet Type</th>
                                                                <th>Request ID</th>
                                                                <th>Requested Date</th>
                                                                <th>Username</th>
                                                                <th class="hidden-phone">Mobile</th>
                                                                <th>Amount
                                                                </th>
                                                                <th class="hidden-phone">Remarks
                                                                </th>
                                                                <th>Status
                                                                </th>
                                                                <th>Actions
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
                                        </div>
                                    <!-- END EVOUCHER LIST -->
                                    <!-- END PAGE CONTENT-->

                        
                                    </div>
                        </div>
                    </div>
             
            </div>
          </div>
     </div>
     <script>

         $(window).load(function () {
             $('#14').addClass('active');
             $('#90').addClass('active1111');
         });

</script>  
    <style>
        .active1111 {
        background-color:#f9f9f9 !important;
        }
    </style> 
</asp:Content>