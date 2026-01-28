<%@ Page Title="" Language="C#" MasterPageFile="~/BOM/newMaster.master" AutoEventWireup="true" CodeFile="Dispatchreport.aspx.cs" Inherits="BOM_newDisapatchreport" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="Server">
    <script type="text/javascript">

        $(window).load(function () {
            $('.is-shown5').addClass('active');
            $('.nav-item').removeClass('active');
        });

</script>
    <script type="text/javascript">
        var type_value = 0;
        var ADID = '<%= Session["MaxReg"] %>';
        jQuery(document).ready(function () {

            var orderno = getUrlVars()["id"];
            if (orderno == undefined) {
                $('#progressdiv').html('<img src="../img/progress_loadings.GIF" />');
                setTimeout(function FilterListProductOrder() { getPendingdispatch(ADID, '', '', '', '') }, 100);

                getYearMonth('0');
                getMonth('0');

            }

        });

        function confirmed() {
            var free_v = $("#<%= radioWithout.ClientID%>").val();
            type_value = free_v;

        }
        function Rejected() {
            var linkto = $("#<%= radioAll.ClientID%>").val();
            type_value = linkto;
        }
        function pending() {
            var linkto1 = $("#<%= radioAtleast.ClientID%>").val();
            type_value = linkto1;
        }
        function getPendingdispatch(loginid, orderno, DateTo, datefrom, ostatus) {

            $.ajax({
                type: "POST",
                url: "../BOM/Getdata_member.asmx/getProductOrderTodayDispatch",
                data: "{loginid:'" + ADID + "',orderno:'" + orderno + "',status:'" + ostatus + "',datefrom:'" + datefrom + "' ,DateTo:'" + DateTo + "'}",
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
            $('#example').dataTable().fnDestroy();
            for (var iCount = 0; iCount < jsonData.length; iCount++) {
                var row = '<tr>';
                row += '<td>' + (iCount + 1) + '</td>';
                row += '<td class="hidden-phone"><a target="_blank" href="PrintProductInvoice.aspx?id=' + jsonData[iCount].mpoid + '&n=O" >' + jsonData[iCount].orderno + '</a></td>';
                row += '<td>' + jsonData[iCount].orderdate + '</td>';
                row += '<td> <a target="_blank" href="PrintProductInvoice.aspx?id=' + jsonData[iCount].mpoid + '&n=O" > ' + jsonData[iCount].Invoice + '</a> </td>';
                row += '<td>' + jsonData[iCount].Paydate + '</td>';
                row += '<td class="hidden-phone">' + jsonData[iCount].GBP + '</td>';
                row += '<td>' + jsonData[iCount].noofitems + ' </td>';

                row += '<td class="hidden-phone">' + jsonData[iCount].LRP + '</td>';

                row += '</tr>';
                table += row;
            }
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
            window.location.assign("DispatchReport.aspx");
        }

        function callPrint() {
            w = window.open("printwelcome.htm?name=Dispatch Report", "", "location=0,status=1,scrollbars=1,width=1300,height=650");
            w.moveTo(0, 0);
        }




        function FilterListProductOrder() {
            var YearValue = '';
            var MonthValue = '';
            var Invoice = '';
            $('#progressdiv').html('<img src="../img/progress_loadings.GIF" />');
            setTimeout(function FilterListProductOrder() { getPendingdispatch(ADID, $("#ctl00_ContentPlaceHolder1_txtorderno").val(), $("#datepicker1").val(), $("#datepicker").val(), type_value) }, 100);
        }

    </script>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="Server">

    <div class="app-content content">
  <div class="content-wrapper">
    <div class="content-header row">
      <div class="content-header-left col-md-6 col-12 mb-2 breadcrumb-new">
                    <h3 class="content-header-title mb-0 d-inline-block">Delivery Report </h3>
        <div class="row breadcrumbs-top d-inline-block">
          <div class="breadcrumb-wrapper col-12">
            <ol class="breadcrumb">
              <li class="breadcrumb-item"><a href="#"> Shopping</a> </li>
              <li class="breadcrumb-item active">Delivery Report </li>
            </ol>
          </div>
        </div>
      </div>
    </div>

       <div class="content-header row"> </div>
    <div class="content-body"><!-- eCommerce statistic --> 
      <!-- Basic Horizontal Timeline -->
      <div class="row match-height">
          <div class="col-xl-12 col-lg-12">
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


<div class="form-body">
                    <div class="row">
            
                        <div class="col-sm-2">
                <div class="form-group">
                    <input class="form-control" type="text" id="txtorderno" runat="server" placeholder="Order No." />
                </div>
                            </div>
                        <div class="col-sm-3">
                <div class="form-group">
                    <input type="date" class="form-control" placeholder="Invoice Date From" id="datepicker">
                </div>
                            </div>
                        <div class="col-sm-3">
                <div class="form-group">
                    <input type="date" class="form-control" placeholder="Invoice Date To" id="datepicker1">
                </div>
                            </div>
                        <div class="col-sm-4">

                <div class="form-group  pt-1">
                    <div class="input-group">
                    <div class="d-inline-block custom-control custom-radio mr-1">
                                        		 <input runat="server" id="radioAtleast" type="radio" name="optionsRadios1"
                                        onclick="pending();" value="0" class="custom-control-input" />
                                                <label class="custom-control-label" for="ctl00_ContentPlaceHolder1_radioAtleast">Pending</label>
                                            </div>
                        <div class="d-inline-block custom-control custom-radio mr-1">
                                        		 <input runat="server" checked id="radioWithout" type="radio" name="optionsRadios1" onclick="confirmed();"
                                        value="1" class="custom-control-input" />
                                                <label class="custom-control-label" for="ctl00_ContentPlaceHolder1_radioWithout">Dispatched</label>
                                            </div>
                        <div class="d-inline-block custom-control custom-radio mr-1">
                                        		 <input runat="server" id="radioAll" type="radio" name="optionsRadios1" onclick="Rejected();"
                                        value="2" class="custom-control-input" />
                                                <label class="custom-control-label" for="ctl00_ContentPlaceHolder1_radioAll">Rejected</label>
                                            </div>




                        </div>

                   
                </div>
                            </div>
                         </div>
                    <div id="progressdiv" class="span6">
                    </div>
                <div class="form-actions center">
                    <button type="button" class="btn btn-success btn-min-width box-shadow-2 mr-1 mb-1" data-original-title="" title="" onclick="return FilterListProductOrder();">
                        <i class="la la-check"></i> Apply Filter</button>
                    <button type="button" class="btn btn-danger btn-min-width box-shadow-2 mr-1 mb-1" data-original-title="" title="" onclick="return Reset();" id="Button1">
                        <i class="la la-refresh"></i> Reset</button>
               
            </div>
        </div>
    </div>
                  </div>

          </div>

          </div>

                    <div class="col-xl-12 col-lg-12">
          <div class="card">
          <div class="card-header">
              <h4 class="card-title"><i class="ft-list"></i> Delivery List</h4>
              <a class="heading-elements-toggle"><i class="la la-ellipsis-v font-medium-3"></i></a>
              <div class="heading-elements">
                <ul class="list-inline mb-0">
                   <li><a data-action="collapse"><i class="ft-minus"></i></a></li>
                                            <li><a data-action="reload"><i class="ft-rotate-cw"></i></a></li>
                                            <li><a data-action="expand"><i class="ft-maximize"></i></a></li>
                                            <li><a data-action="download" onclick="tableToExcel('example', 'KYC-PIN List' , 'ALL LIST of KYC-PIN List ');"><i class="ft-download-cloud"></i></a></li>
                                            <li><a data-action="printer" onclick="return callPrint();"><i class="ft-printer"></i></a></li>
                                            <li><a data-action="close"><i class="ft-x"></i></a></li>
                </ul>
              </div>
            </div>

              <div class="card-content collpase show">
              <div class="card-body card-bodyother">

    <div>
        <div class="widget-body" id="printT">
        <table class="table table-bordered table-hover" id="example" >
            <thead>
                <tr style="background-color: #F0F0F0">
                    <th>#
                    </th>
                    <th>Order No.
                    </th>
                    <th>Order Date.
                    </th>
                    <th>INV No.
                    </th>
                    <th>INV Date
                    </th>
                    <th>Amount
                    </th>
                    <th>Qty.
                    </th>

                    <th class="hidden-phone">PV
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

                    </div>

      </div>

    </div>

  </div>

    </div>


</asp:Content>
<asp:Content ID="Content3" ContentPlaceHolderID="ContentPlaceHolder2" runat="Server">
</asp:Content>

