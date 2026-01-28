<%@ Page Title="" Language="C#" MasterPageFile="~/BOM/newMaster.master" AutoEventWireup="true" CodeFile="Reward.aspx.cs" Inherits="BOM_newReward" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="Server">
    <script type="text/javascript">
        var CurrencyCode = '<%= Session["CurrencyCode"] %>';
        var CurrencyRate = '<%= Session["CurrencyRate"] %>';
        var CurrencySymbol = '<%= Session["CurrencySymbol"] %>';
        //________________________________________________ Document ready _________________________________

        $(document).ready(function () {
            GetReward();
        });

        //_______________________________________________Get Orange grahak Reward List _________________________________________

        var username = '<%=Session["Mloginid"]%>';
        function GetReward() {
            $.ajax({
                url: "../BOM/Getdata_member.asmx/GetRewardList",
                type: "post",
                contentType: "application/json;charset=utf-8",
                datatype: "json",
                data: "{loginid:'" + username + "'}",
                error: function () {
                    alert('Error!!');
                },
                success: BindResult,
            });
        }
        var table = '';
        function BindResult(Memberresult) {
            var jsonData = Memberresult.d;
            for (var iCount = 0; iCount < jsonData.length; iCount++) {
                var row = '<tr>';
                row += '<td class="hidden-phone">' + (iCount + 1) + '</td>';
                row += '<td class="hidden-phone">' + jsonData[iCount].reqpvL + '</td>';
                row += '<td class="hidden-phone">' + jsonData[iCount].reqpvR + '</td>';
                row += '<td class="hidden-phone">' + jsonData[iCount].ActiveL + '</td>';
                row += '<td class="hidden-phone">' + jsonData[iCount].ActiveR + '</td>';
                row += '<td class="hidden-phone">' + jsonData[iCount].startDate + '</td>';
                row += '<td class="hidden-phone">' + jsonData[iCount].Gift + '</td>';
                row += '<td class="hidden-phone">' + jsonData[iCount].qualify + '</td>';
                row += '<td class="hidden-phone">' + jsonData[iCount].paidstatus + '</td>';
                row += '</tr>';
                table += row;
            }
            /*
			var row = '<tr>';
            row += '<td class="hidden-phone">1</td>';
            row += '<td class="hidden-phone" colspan="8">Our Reward will be open after Bonus Bonanza period (Bonus Bonanza will be calculated after 31st July 2018)</td>';
         
            row += '</tr>';
            
			table += row;
            */
            $('#repMsg').html(table);
            $('#example').dataTable().val(table);
            $('#DisableDiv').html("");
        }



        //_______________________________________________ Print _________________________________________

        function callPrint() {
            w = window.open("printwelcome.htm?name=E-pin List", "", "location=0,status=1,scrollbars=1,width=1300,height=650");
            w.moveTo(0, 0);
        }

        //________________________________________________Cancel   _________________________________

    </script>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="Server">

    <div class="app-content content">
  <div class="content-wrapper">
      <div class="content-header row">
      <div class="content-header-left col-md-6 col-12 mb-2 breadcrumb-new">
       <h3 class="content-header-title mb-0 d-inline-block">Reward</h3>
        <div class="row breadcrumbs-top d-inline-block">
          <div class="breadcrumb-wrapper col-12">
            <ol class="breadcrumb">
              <li class="breadcrumb-item active">Reward </li>
            </ol>
          </div>
        </div>
      </div>
    </div>
         <div class="content-header row"> </div>
    <div class="content-body"><!-- eCommerce statistic --> 
      <!-- Basic Horizontal Timeline -->
      <div class="row match-height">

    <div class="col-md-12 order-md-1">
        <div class="card">
            <div class="card-head">
                <div class="card-header">
                    <h4 class="card-title"><i class="la la-trophy"></i> Member Reward</h4>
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
            </div>
            <div>
                
            </div>
            <div class="card-content">
                <div class="card-body card-bodyother">
                    <h5 class="w-100 mb-2">Legends: <span style="color: Red">L-Left, R-Right </span></h5>


                    <!-- Invoices List table -->
                    <div class="table-responsive"  id="printT">
                        <table id="example" class="table table-striped table-bordered" style="width: 100%">
                            <thead>
                                <tr role="row">
                                    <th>#</th>
                                    <th>Left
                                    </th>
                                    <th>Right
                                    </th>
                                    <th>Points L
                                    </th>
                                    <th>Points R
                                    </th>
                                    <th>Start Date
                                    </th>
                                    <th>Gift
                                    </th>
                                    <th>Status
                                    </th>
                                    <th>Paid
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

      </div></div>   </div></div>   </div>
    <!--/ Basic Horizontal Timeline -->
</asp:Content>
<asp:Content ID="Content3" ContentPlaceHolderID="ContentPlaceHolder2" runat="Server">
</asp:Content>

