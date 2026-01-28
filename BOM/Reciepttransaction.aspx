<%@ Page Title="" Language="C#" MasterPageFile="~/BOM/newMaster.master" AutoEventWireup="true" EnableEventValidation="false" CodeFile="Reciepttransaction.aspx.cs" Inherits="BOM_newReciepttransaction" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="Server">
   <script type="text/javascript">

       $(window).load(function () {
           $('.is-shown17').addClass('active');
           $('.nav-item').removeClass('active');
       });

</script>
    <script>
        var CurrencyCode = '<%= Session["CurrencyCode"] %>';
        var CurrencyRate = '<%= Session["CurrencyRate"] %>';
        var CurrencySymbol = '<%= Session["CurrencySymbol"] %>';
        var type = '1';
        var regno = '<%= Session["Mloginid"] %>';
        var datefrom = '';
        var dateto = '';
        var refno = '';
        jQuery(document).ready(function () {
            $('#progressdiv').html('<img src="../img/progress_loading.GIF" />');
            FilterListEvoucher1(regno, datefrom, dateto,'');
        });

        function FilterListEvoucher() {

            refno = $('#txttransaction').val();
            datefrom = $('#datepicker').val();
            dateto = $('#datepicker1').val();
            if (datefrom > dateto) {
                $('html, body').animate({ scrollTop: 0 }, '0.2');
                $('#errorDiv').show();
                $('#errorDiv').removeClass().addClass('alert alert-error');
                $('#errorDiv').html("<button data-dismiss='alert' class='close'>×</button> <strong>Error,</strong> From Date should be less then or equal to To date..!! <br/>");
                return false;
            }
            $('#errorDiv').hide();

            $('#progressdiv').html('<img src="../img/progress_loading.GIF" />');
            FilterListEvoucher1(regno, datefrom, dateto, '');
        }

        function FilterListEvoucher1(loginid, fromdate, todate, tr_status) {
            $.ajax({
                type: "POST",
                url: "../BOA/getdata.asmx/PayoutRequested",
                data: "{loginid:'" + loginid + "', solddate_from : '" + fromdate + "',solddate_to : '" + todate + "',status:'" + tr_status + "'}",
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                success: BindListVoucher,
                error: function (xhr, status, error) {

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
               // row += '<td><a target="_blank" href="WDeatil.aspx?data=' + jsonData[iCount].Encrypacid + '"  disabled="' + jsonData[iCount].sCode + '" style="text-decoration:none;"><i class="icon-pencil"></i><span class="hidden-phone"> Approve</span> </a> | <a href="WDeatil.aspx?data=' + jsonData[iCount].Encrypacid + '"  disabled="' + jsonData[iCount].sCode + '" style="text-decoration:none;"><i class="icon-remove"></i><span class="hidden-phone"> Reject</span> </a></td>';
                row += '</tr>';
                table += row;
            }

            $('#repMsg').html(table);

            $('#example').dataTable().val(table);
            $('#progressdiv').html("");

        }
        function Free()
        {
            var free_v = $("#<%= Radio_free.ClientID%>").val();
            type = free_v;

        }
        function SoldBNJ() {
            var solbnj_v = $("#<%= Radio_soldbnj.ClientID%>").val();
            type = solbnj_v;



        }
        function Sold() {
            var sold_v = $("#<%= Radio_sold.ClientID%>").val();
            type = sold_v;



        }
        //_______________________________________________ Print _________________________________________

        function callPrint() {
            w = window.open("printwelcome.htm?name=Payout Received", "", "location=0,status=1,scrollbars=1,width=1300,height=650");
            w.moveTo(0, 0);
        }


    </script>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="Server">

    <div class="app-content content">
    <div class="content-wrapper">
        <div class="content-header row">
          <div class="content-header-left col-md-6 col-12 mb-2 breadcrumb-new">
           <h3 class="content-header-title mb-0 d-inline-block">Payout Received </h3>
            <div class="row breadcrumbs-top d-inline-block">
              <div class="breadcrumb-wrapper col-12">
                <ol class="breadcrumb">
				
                  <li class="breadcrumb-item"><a href="#"> Financial Report </a> </li>
                  <li class="breadcrumb-item active">Payout Received </li>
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
                <div class="card-header">
              <h4 class="card-title">Payout Received</h4>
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
                        <div id="errorDiv"></div>
                        <form class="form">
                    <div class="form-body">
                        <div class="row">
                            <div class="col-sm-3">
                                <div class="form-group mb-2">
                                    <label>Transaction No.</label>
                                        <input type="text" class="form-control square" placeholder="Transaction No." id="txttransaction"/>
                                    </div></div>
                                    <div class="col-sm-3">
                                <div class="form-group mb-2">

                                    <label>Pay Date From</label>
                                    <input type="date" class="form-control square" id="datepicker" placeholder="Pay Date From" name="datepicker" />
                                </div>
                            </div>
                            <div class="col-sm-3">

                                <div class="form-group mb-2">
                                    <label for="donationinput1">Pay Date To</label>
                                    <input type="date" class="form-control square" id="datepicker1" placeholder="Pay Date To" name="datepicker1" />
                                </div>
                            </div>
                            <div class="col-sm-3 p-0">

                                <div class="form-group mb-2">
                                    <label class=" mb-1">&nbsp; &nbsp; &nbsp; &nbsp; </label>
                                    <div class="input-group">
                                        <div class="d-inline-block custom-control custom-radio mr-1">
                                            <input value="1" type="radio" name="customer2" onclick="Free();" class="custom-control-input" checked runat="server" id="Radio_free" >
                                            <label class="custom-control-label" for="ctl00_ContentPlaceHolder1_Radio_free">Completed</label>
                                        </div>
                                        <div class="d-inline-block custom-control custom-radio  mr-1">
                                            <input value="0" type="radio" name="customer2" onclick="Sold();" class="custom-control-input" runat="server" id="Radio_sold" >
                                            <label class="custom-control-label" for="ctl00_ContentPlaceHolder1_Radio_sold">Under Process</label>
                                        </div>
                                        <div class="d-inline-block custom-control custom-radio">
                                            <input value="" type="radio" id="Radio_soldbnj" onclick="SoldBNJ();" runat="server" name="customer2" class="custom-control-input" >
                                            <label class="custom-control-label" for="ctl00_ContentPlaceHolder1_Radio_soldbnj">Total</label>
                                        </div>
                                    </div>
                                    </div>
                                    </div>

                                    <div id="progressdiv" style="text-align: center"></div>
                                    <div class="form-actions center w-100">
                                        <button type="button" class="btn btn-success btn-min-width box-shadow-2 mr-1 mb-1" data-original-title="" title="" onclick="return FilterListEvoucher();">
                                            <i class="la la-check"></i> Filter</button>
                                        <button class="btn btn-danger btn-min-width box-shadow-2 mr-1 mb-1" onclick="return Reset();" id="Button1" type="submit"><i class="la la-close"></i> Cancel</button>
                                    </div>

                          
                        </div>
                    </div>
                </form>
                    </div>
                </div>
          </div>
        </div>




        <div class="col-xl-12 col-lg-12">
          <div class="card">
            <div class="card-header">
              <h4 class="card-title">Payout Received</h4>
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
                                <div class="col-sm-12" id="printT">
                             <table class="table table-bordered table-hover" id="example">
                            <thead>
                                <tr style="background-color: #F0F0F0">
                                    <th>#
                                    </th>
                                    <th>Wallet Type
                                    </th>
                                    <th class="hidden-phone">Requested ID
                                    </th>
                                    <th>Requested Date
                                    </th>
                                    <th>Username
                                    </th>
                                    <th class="hidden-phone">Mobile
                                    </th>
                                    <th>Amount(<%= Session["A_CurrencySymbol"]%>)
                                    </th>
                                    <th class="hidden-phone">Remarks
                                    </th>
                                    <th>Status
                                    </th>
                                </tr>
                            </thead>
                            <tbody id="repMsg">
                            </tbody>
                        </table>
                            <!--/ Invoices table -->
                        </div>
                            </div>
                        </div>
                       </form>

                    </div>
                </div>
            </div>
          </div>
       </div>
  </div>
</div>
</div>

</asp:Content>
<asp:Content ID="Content3" ContentPlaceHolderID="ContentPlaceHolder2" runat="Server">
</asp:Content>

