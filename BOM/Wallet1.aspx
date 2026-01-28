<%@ Page Title="" Language="C#" MasterPageFile="~/BOM/newMaster.master" AutoEventWireup="true" CodeFile="Wallet1.aspx.cs" Inherits="BOM_Wallet1" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
        <script type="text/javascript">
            var type_value = 0;
            var ADID = '<%= Session["MaxReg"] %>';
        jQuery(document).ready(function () {

            getCreditRewardSummary(ADID);
            getDebitRewardSummary(ADID);
            getlocktransamt(ADID, 'YEPB');
            getlockHOUSEtransamt(ADID, 'HF');
            getlockTRAVELBtransamt(ADID, 'TF');
            letlockcgrc(ADID, 'CGRC');
            letlockcar(ADID, 'CF');

        });
        
        function getCreditRewardSummary(loginid, Wallet_type) {
            var Wallet_type = "0";
            $.ajax({
                type: "POST",
                url: "../BOM/GetdataPayout.asmx/last5Credit",
                data: "{regno:'" + loginid + "',Wallet_type:'" + Wallet_type + "'}",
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
                row += '<td> <label  >' + jsonData[iCount].Paydate + '</label></td>';
                row += '<td><label   title="' + jsonData[iCount].Username + '">' + jsonData[iCount].orderdate + '..</label></td>';
                row += '<td>  <label  > ' + jsonData[iCount].GBP + ' </label></td>';




                row += '</tr>';
                table += row;
            }

            if (jsonData.length > 4) {
                table += '<tr> <TD></td> <TD></td><TD></td><TD><span class="span12 pull-right">   <a style="color: Blue" target="_blank" href="Statement.aspx?id=0">MORE.. </a></td></tr>   </span>';

            }


            $('#repMsg').html(table);
            //         $('#progressdiv').html("");
            //         $('#example').dataTable().val(table);
        }


        function getDebitRewardSummary(loginid, Wallet_type) {
            var Wallet_type = "0";
            $.ajax({
                type: "POST",
                url: "../BOM/GetdataPayout.asmx/last5Debit",
                data: "{regno:'" + loginid + "',Wallet_type:'" + Wallet_type + "'}",
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                success: BindDebitRequest,
                error: function (xhr, status, error) {

                }
            });
        }


        function BindDebitRequest(msg) {

            var table = '';
            var jsonData = msg.d;

            for (var iCount = 0; iCount < jsonData.length; iCount++) {
                var row = '<tr>';
                row += '<td>' + (iCount + 1) + '</td>';
                row += '<td><label  >' + jsonData[iCount].Paydate + '</label></td>';
                row += '<td><label     title="' + jsonData[iCount].Username + '"            >' + jsonData[iCount].orderdate + '..</label></td>';
                row += '<td> <label  > ' + jsonData[iCount].GBP + '</label> </td>';




                row += '</tr>';
                table += row;
            }

            if (jsonData.length > 4) {
                table += '<tr> <TD></td> <TD></td><TD></td><TD><span class="span12 pull-right">   <a style="color: Blue" target="_blank" href="Statement.aspx?id=0">MORE.. </a></td></tr>   </span>';
            }
            $('#repMsgDebit').html(table);
            //         $('#progressdiv').html("");
            //         $('#example').dataTable().val(table);
        }


        function getlocktransamt(loginid, transtype) {

            $.ajax({
                type: "POST",
                url: "../BOM/GetdataPayout.asmx/last5Amount",
                data: "{regno:'" + loginid + "', transtype:'" + transtype + "'}",
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                success: BindYEPBRequest,
                error: function (xhr, status, error) {

                }
            });
        }


        function BindYEPBRequest(msg) {

            var table = '';
            var jsonData = msg.d;

            for (var iCount = 0; iCount < jsonData.length; iCount++) {
                var row = '<tr>';
                row += '<td>' + (iCount + 1) + '</td>';
                row += '<td><label  >' + jsonData[iCount].Paydate + '</label></td>';
                row += '<td><label     title="' + jsonData[iCount].Username + '"            >' + jsonData[iCount].orderdate + '..</label></td>';
                row += '<td> <label  > ' + jsonData[iCount].GBP + '</label> </td>';
                row += '</tr>';
                table += row;
            }

            if (jsonData.length > 4) {
                table += '<tr> <TD></td> <TD></td><TD></td><TD><span class="span12 pull-right">   <a style="color: Blue" target="_blank" href="Statement.aspx?id=0">MORE.. </a></td></tr>   </span>';

            }


            $('#LockYEP').html(table);
            //         $('#progressdiv').html("");
            //         $('#example').dataTable().val(table);
        }

        function getlockHOUSEtransamt(loginid, transtype) {

            $.ajax({
                type: "POST",
                url: "../BOM/GetdataPayout.asmx/last5Amount",
                data: "{regno:'" + loginid + "', transtype:'" + transtype + "'}",
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                success: BindHOUSBRequest,
                error: function (xhr, status, error) {

                }
            });
        }


        function BindHOUSBRequest(msg) {

            var table = '';
            var jsonData = msg.d;

            for (var iCount = 0; iCount < jsonData.length; iCount++) {
                var row = '<tr>';
                row += '<td>' + (iCount + 1) + '</td>';
                row += '<td><label  >' + jsonData[iCount].Paydate + '</label></td>';
                row += '<td><label     title="' + jsonData[iCount].Username + '"            >' + jsonData[iCount].orderdate + '..</label></td>';
                row += '<td> <label  > ' + jsonData[iCount].GBP + '</label> </td>';




                row += '</tr>';
                table += row;
            }

            if (jsonData.length > 4) {
                table += '<tr> <TD></td> <TD></td><TD></td><TD><span class="span12 pull-right">   <a style="color: Blue" target="_blank" href="Statement.aspx?id=0">MORE.. </a></td></tr>   </span>';

            }


            $('#LockHouse').html(table);
            //         $('#progressdiv').html("");
            //         $('#example').dataTable().val(table);
        }


        function getlockTRAVELBtransamt(loginid, transtype) {

            $.ajax({
                type: "POST",
                url: "../BOM/GetdataPayout.asmx/last5Amount",
                data: "{regno:'" + loginid + "', transtype:'" + transtype + "'}",
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                success: BindTRAVELBRequest,
                error: function (xhr, status, error) {

                }
            });
        }



        function BindTRAVELBRequest(msg) {

            var table = '';
            var jsonData = msg.d;

            for (var iCount = 0; iCount < jsonData.length; iCount++) {
                var row = '<tr>';
                row += '<td>' + (iCount + 1) + '</td>';
                row += '<td><label  >' + jsonData[iCount].Paydate + '</label></td>';
                row += '<td><label     title="' + jsonData[iCount].Username + '"            >' + jsonData[iCount].orderdate + '..</label></td>';
                row += '<td> <label  > ' + jsonData[iCount].GBP + '</label> </td>';




                row += '</tr>';
                table += row;
            }

            if (jsonData.length > 4) {
                table += '<tr> <TD></td> <TD></td><TD></td><TD><span class="span12 pull-right">   <a style="color: Blue" target="_blank" href="Statement.aspx?id=0">MORE.. </a></td></tr>   </span>';

            }


            $('#lockTravelFund').html(table);
            //         $('#progressdiv').html("");
            //         $('#example').dataTable().val(table);
        }


        function letlockcgrc(loginid, transtype) {

            $.ajax({
                type: "POST",
                url: "../BOM/GetdataPayout.asmx/last5Amount",
                data: "{regno:'" + loginid + "', transtype:'" + transtype + "'}",
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                success: BindTRAVELBRequested,
                error: function (xhr, status, error) {

                }
            });
        }



        function BindTRAVELBRequested(msg) {

            var table = '';
            var jsonData = msg.d;

            for (var iCount = 0; iCount < jsonData.length; iCount++) {
                var row = '<tr>';
                row += '<td>' + (iCount + 1) + '</td>';
                row += '<td><label  >' + jsonData[iCount].Paydate + '</label></td>';
                row += '<td><label     title="' + jsonData[iCount].Username + '"            >' + jsonData[iCount].orderdate + '..</label></td>';
                row += '<td> <label  > ' + jsonData[iCount].GBP + '</label> </td>';




                row += '</tr>';
                table += row;
            }

            if (jsonData.length > 4) {
                table += '<tr> <TD></td> <TD></td><TD></td><TD><span class="span12 pull-right">   <a style="color: Blue" target="_blank" href="Statement.aspx?id=0">MORE.. </a></td></tr>   </span>';

            }


            $('#lockcgrc').html(table);
            //         $('#progressdiv').html("");
            //         $('#example').dataTable().val(table);
        }

        function letlockcar(loginid, transtype) {

            $.ajax({
                type: "POST",
                url: "../BOM/GetdataPayout.asmx/last5Amount",
                data: "{regno:'" + loginid + "', transtype:'" + transtype + "'}",
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                success: BindCARRequested,
                error: function (xhr, status, error) {

                }
            });
        }



        function BindCARRequested(msg) {

            var table = '';
            var jsonData = msg.d;

            for (var iCount = 0; iCount < jsonData.length; iCount++) {
                var row = '<tr>';
                row += '<td>' + (iCount + 1) + '</td>';
                row += '<td><label  >' + jsonData[iCount].Paydate + '</label></td>';
                row += '<td><label     title="' + jsonData[iCount].Username + '"            >' + jsonData[iCount].orderdate + '..</label></td>';
                row += '<td> <label  > ' + jsonData[iCount].GBP + '</label> </td>';




                row += '</tr>';
                table += row;
            }

            if (jsonData.length > 4) {
                table += '<tr> <TD></td> <TD></td><TD></td><TD><span class="span12 pull-right">   <a style="color: Blue" target="_blank" href="Statement.aspx?id=0">MORE.. </a></td></tr>   </span>';

            }


            $('#lockcar').html(table);
            //         $('#progressdiv').html("");
            //         $('#example').dataTable().val(table);
        }

    </script>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="Server">
    <div class="app-content content">
        <div class="content-wrapper">
             <div class="content-header row">
                  <div class="content-header-left col-md-8 col-12 mb-2 breadcrumb-new">
                    <h3 class="content-header-title mb-0 d-inline-block">Wallet</h3>
                    <div class="row breadcrumbs-top d-inline-block">
                      <div class="breadcrumb-wrapper col-12">
                        <ol class="breadcrumb">
                          <li class="breadcrumb-item"><a href="default.aspx">Home</a>
                          </li>
                          <li class="breadcrumb-item"><a href="Wallet.aspx">Wallet Summary</a>
                          </li>
                        </ol>
                      </div>
                    </div>
                  </div>
          
                </div>



            <div class="content-body"><!-- eCommerce statistic --> 
      <!-- Basic Horizontal Timeline -->
      <div class="row match-height">

          <div class="col-sm-12">
          <div class="card">
            <div class="card-header">
              <h4 class="card-title"><i class="la la-google-wallet"></i>  Wallet Status</h4>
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


                  <div class="row">

                  <div class="col-sm-6">

                        <table class="table table-borderless table-font-dha">
                            <tbody>
                                 <tr>
                                   
                                    <th>Avl. Balance</th>
                                    <th><%=Session["CurrencySymbol"].ToString() %>&nbsp;<label class="label label-info" id="lbltotal" runat="server">0.00</label></th>
                                </tr>
                                
                               

                                
                            </tbody>
                        </table>
                    </div>


                  <div class="col-sm-6">
                      <table class="table table-borderless table-font-dha">
                                <tbody>
                                  <tr>
                                        <th>Ledger Balance</th>
                                        <th><%=Session["CurrencySymbol"].ToString() %>&nbsp;<label class="label label-info" id="lblledger" runat="server">0.00</label></th>

                                    </tr>
                            


                                </tbody>
                            </table>
                  </div>

                      </div>

                  <br />
                  <br />
                
                  <div class="row">

                  <div class="col-sm-6">

                        <table class="table table-borderless table-font-dha">
                            <tbody>
                                  <tr>
                                   
                                    <th> Credit</th>
                                    <th> </th>
                                </tr>
                               
                                <tr>
                                    <td class="span3">
                                        <label id="txtmpayout1" runat="server">
                                        </label>
                                    </td>
                                    <td>
                                        <%=Session["CurrencySymbol"].ToString() %>&nbsp;<label id="lbldirectincome" runat="server">
                                            0.00
                                        </label>
                                    </td>
                                </tr>
                               

                                <tr style="display:none">
                                    <td class="span3">
                                        <label id="txtpayout5" runat="server">
                                        </label>
                                    </td>
                                    <td>
                                        <%=Session["CurrencySymbol"].ToString() %>&nbsp;<label id="lblIndirectIncome" runat="server">
                                            0.00</label>
                                    </td>
                                </tr>

                                 <tr  style="display:none">
                                    <td class="span3">
                                        <label id="smb" runat="server">
                                        </label>
                                    </td>
                                    <td>
                                        <%=Session["CurrencySymbol"].ToString() %>&nbsp;<label id="lblbinaryIncome" runat="server">
                                            0.00</label>
                                    </td>
                                </tr>

                               <tr  style="display:none">
                                    <td class="span3">
                                        <label id="Rd" runat="server">
                                        </label>
                                    </td>
                                    <td>
                                        <%=Session["CurrencySymbol"].ToString() %>&nbsp;<label id="lblleadershipBonus" runat="server">
                                            0.00</label>
                                    </td>
                                </tr>
                                 <tr  style="display:none">
                                    <td class="span3">
                                        <label id="Lb" runat="server">
                                        </label>
                                    </td>
                                    <td>
                                        <%=Session["CurrencySymbol"].ToString() %>&nbsp;<label id="lblSalesBonus" runat="server">
                                            0.00</label>
                                    </td>
                                </tr>
                                <tr  style="display:none">
                                    <td class="span3">
                                        <label id="lblMerit" runat="server">
                                        </label>
                                    </td>
                                    <td>
                                        <%=Session["CurrencySymbol"].ToString() %>&nbsp;<label id="lblMeritBonus" runat="server">
                                            0.00</label>
                                    </td>
                                </tr>
                                <tr  style="display:none">
                                    <td class="span3">
                                        <label id="lblProduct" runat="server">
                                        </label>
                                    </td>
                                    <td>
                                        <%=Session["CurrencySymbol"].ToString() %>&nbsp;<label id="lblProductBonus" runat="server">
                                            0.00</label>
                                    </td>
                                </tr>
                                <tr  style="display:none">
                                    <td class="span3">
                                        <label id="lblLogistics" runat="server">
                                        </label>
                                    </td>
                                    <td>
                                        <%=Session["CurrencySymbol"].ToString() %>&nbsp;<label id="lblLogisticsBonus" runat="server">
                                            0.00</label>
                                    </td>
                                </tr>
                                <tr  style="display:none">
                                    <td class="span3">
                                        <label id="lblPartnership" runat="server">
                                        </label>
                                    </td>
                                    <td>
                                        <%=Session["CurrencySymbol"].ToString() %>&nbsp;<label id="lblPartnershipBonus" runat="server">
                                            0.00</label>
                                    </td>
                                </tr>
                                <tr  style="display:none">
                                    <td class="span3">
                                        <label id="lblRetirement" runat="server">
                                        </label>
                                    </td>
                                    <td>
                                        <%=Session["CurrencySymbol"].ToString() %>&nbsp;<label id="lblRetirementBonus" runat="server">
                                            0.00</label>
                                    </td>
                                </tr>

                            </tbody>
                        </table>
                    </div>


                  <div class="col-sm-6">
                      <table class="table table-borderless table-font-dha">
                                <tbody>
                                    <tr>
                                        <th> Debit</th>
                                        <th> </th>
                                    </tr>
                                    <tr>
                                        <td class="span3">
                                            <label id="txtDebitCap1" runat="server">
                                            </label>
                                        </td>
                                        <td>
                                            <%=Session["CurrencySymbol"].ToString() %>&nbsp;<label id="txtDebit1" runat="server">0.00</label>
                                        </td>
                                    </tr>                                    
                                    <tr  style="display:none">
                                        <td class="span3">
                                            <label id="txtDebitCap2" runat="server">
                                            </label>
                                        </td>
                                        <td>
                                            <%=Session["CurrencySymbol"].ToString() %>&nbsp;<label id="txtDebit2" runat="server">0.00</label>
                                        </td>
                                    </tr>
                                    <tr  style="display:none">
                                        <td class="span3">
                                            <label id="txtDebitCap3" runat="server">
                                            </label>
                                        </td>
                                        <td>
                                            <%=Session["CurrencySymbol"].ToString() %>&nbsp;<label id="txtDebit3" runat="server">0.00</label>
                                        </td>
                                    </tr>                                    
                                    <tr style="display:none">
                                        <td class="span3">
                                            <label id="txtDebitCap4" runat="server">
                                            </label>
                                        </td>
                                        <td>
                                            <%=Session["CurrencySymbol"].ToString() %>&nbsp;<label id="txtDebit4" runat="server">0.00</label>
                                        </td>
                                    </tr>
                                </tbody>
                            </table>
                          </div>
                      </div>
                    </div>
                </div>
            </div>
        </div>
          <div class="col-sm-4">
          <div class="card">
            <div class="card-header">
              <h4 class="card-title"><i class="ft-file-text"></i> Summary</h4>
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
                




                  <table class="table table-borderless table-font-dha">
                               <tbody>
                                   <tr>
                                       <th class="span3">
                                           <label id="Label1" runat="server">
                                               Monthly Payout
                                           </label>
                                       </th>
                                       <td>
                                           <%=Session["CurrencySymbol"].ToString() %>&nbsp;<label id="lblmonthlypayout" runat="server">0.00</label>
                                       </td>
                                   </tr>
                                   <tr>
                                       <th class="span3">
                                           <label id="aswee" runat="server">
                                               Yearly Payout
                                           </label>
                                       </th>
                                       <td><%=Session["CurrencySymbol"].ToString() %>&nbsp;<label id="lblyearly" runat="server">0.00</label>
                                       </td>
                                   </tr>
                                   <tr>
                                       <th class="span3">
                                           <label id="Label4" runat="server">
                                               Yearly Payout Locked
                                           </label>
                                       </th>
                                       <td>
                                           <%=Session["CurrencySymbol"].ToString() %>&nbsp;<label id="lblyearlyLocked" runat="server">0.00</label>
                                       </td>
                                   </tr>
                                   <tr>
                                       <th class="span3">
                                           <label id="Label6" runat="server">
                                               Recharged Amount
                                           </label>
                                       </th>
                                       <td>
                                           <%=Session["CurrencySymbol"].ToString() %>&nbsp;<label id="lblrechargeamt" runat="server">0.00</label>
                                       </td>
                                   </tr>
                                   <tr style="display:none;">
                                       <th class="span3">
                                           <label id="Label8" runat="server">
                                               TDS Locked Amount
                                           </label>
                                       </th>
                                       <td>
                                           <%=Session["CurrencySymbol"].ToString() %>&nbsp;<label id="lbllockedamt" runat="server">0.00</label>
                                       </td>
                                   </tr>
                               </tbody>
                           </table>


              </div>
            </div>
          </div>
        </div>


          <div class="col-sm-4">
          <div class="card">
            <div class="card-header">
              <h4 class="card-title"><i class="ft-credit-card"></i> Last 5 Credits</h4>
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
                

                  <table class="table table-borderless table-font-dha">
                               <thead>
                                   <tr>
                                       <th>
                                           <strong>#</strong>
                                       </th>
                                       <th>
                                           <strong>Date</strong>
                                       </th>
                                       <th>
                                           <strong>Particular</strong>
                                       </th>
                                       <th>
                                           <strong>Credits</strong>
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
           
       <div class="col-sm-4">
          <div class="card">
            <div class="card-header">
              <h4 class="card-title"><i class="ft-credit-card"></i> Last 5 Debits </h4>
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
                

                  <table class="table table-borderless table-font-dha">
                                   <thead>
                                       
                                       <tr>
                                           <th>
                                               <strong>#</strong>
                                           </th>
                                           <th>
                                               <strong>Date</strong>
                                           </th>
                                           <th>
                                               <strong>Particular</strong>
                                           </th>
                                           <th>
                                               <strong>Debits</strong>
                                           </th>
                                       </tr>
                                   </thead>
                                   <tbody id="repMsgDebit">
                                   </tbody>
                               </table>
              </div>
            </div>
          </div>
        </div>

          </div></div> </div></div>

</asp:Content>
<asp:Content ID="Content3" ContentPlaceHolderID="ContentPlaceHolder2" runat="Server">
    <script type="text/javascript">

        $(window).load(function () {
            $('.is-shown19').addClass('active');
            $('.nav-item').removeClass('active');
        });

    </script>
</asp:Content>    


