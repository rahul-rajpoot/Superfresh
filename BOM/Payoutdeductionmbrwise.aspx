<%@ Page Title="" Language="C#" MasterPageFile="~/BOM/newMaster.master" AutoEventWireup="true" CodeFile="Payoutdeductionmbrwise.aspx.cs" Inherits="BOM_newPayoutdeductionmbrwise" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="Server">
    <script type="text/javascript">

        var mloginid = '<%= Session["MloginiD"] %>';
        var regno = '<%= Session["MaxReg"] %>';

        jQuery(document).ready(function () {
            GetSponsorList();
            var payid = '0';
            if (payid == '0' && regno == 0) {
                $('#txtgrid').hide();

            }
            else {
                $('#txtgrid').show();

                getPayoutdeduct(payid, regno);
            }

        });


        //_______________________________________________Get All Sponsor List _________________________________________


        function GetSponsorList() {
            var username = '<%=  Session["Mloginid"] %>';

            $.ajax({
                type: "POST",
                url: "../BOA/getData.asmx/GetSponsorList",
                data: "{loginid:'" + username + "' }",
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                success: BindSponsorList,
                error: function (xhr, status, error) {

                }

            });
        }
        function BindSponsorList(ResultData) {
            var table = '';
            var jsonData = ResultData.d;
            for (var iCount = 0; iCount < jsonData.length; iCount++) {
                var row = '<tr>';
                row += '<td>' + (iCount + 1) + '</td>';
                row += '<td><a onclick="GetAnchorValue(this);"  href="#"  >' + jsonData[iCount].Loginid + '</a>  <span class="hidden-desktop hidden-tablet">on ' + jsonData[iCount].regDate + '</span></td>';
                row += '<td class="hidden-phone">' + jsonData[iCount].fullName + '</td>';
                row += '<td class="hidden-phone">' + jsonData[iCount].regDate + '</td>';
                row += '<td>' + jsonData[iCount].mobileNo + '</td>';
                //                row += '<td>' + jsonData[iCount].BoardName + '</td>';
                row += '<td>' + jsonData[iCount].kitcode + ' - ' + (parseFloat(jsonData[iCount].kitpv) * (parseFloat(CurrencyRate))).toFixed(2) + '</td>';
                row += '<td>' + jsonData[iCount].SponsorCount + '</td>';
                row += '<td><span class="label label-' + jsonData[iCount].colorclass + '">' + jsonData[iCount].statusconf + '</span></td>';
                row += '</tr>';
                table += row;
            }
            $('#repMsg').html(table);
            $('#example').dataTable().val(table);
            $('#DisableDiv').html("");
            // $('#progressicon_text').html("");

        }


        //_________________________Bind Grid_________________________
        function getPayoutdeduct(payid, regno) {

            $.ajax({
                type: "POST",
                url: "../BOA/getdata.asmx/getPayoutdeductionPayidWise",
                data: "{payid:'" + payid + "',regno:" + regno + "}",
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                success: BindActivetionRequest1,
                error: function (xhr, status, error) {

                }

            });
        }
        function BindActivetionRequest1(msg) {

            var table = '';
            var jsonData = msg.d;
            for (var iCount = 0; iCount < jsonData.length; iCount++) {
                var row = '<tr>';
                row += '<td >' + (iCount + 1) + '</td>';
                row += '<td>' + jsonData[iCount].Loginid + '</td>';
                row += '<td>' + jsonData[iCount].fullName + '</td>';
                row += '<td>' + jsonData[iCount].payid + '</td>';
                row += '<td style="text-align:right;">' + jsonData[iCount].totalincome + '</td>';
                row += '<td style="text-align:right;">' + jsonData[iCount].tdsrate + '</td>';
                row += '<td style="text-align:right;">' + jsonData[iCount].tdsamount + '</td>';
                row += '<td style="text-align:right;">' + jsonData[iCount].procesingrate + '</td>';
                row += '<td style="text-align:right;">' + jsonData[iCount].procesingamount + '</td>';
                //row += '<td style="text-align:right;">' + jsonData[iCount].totaldeduction + '</td>';
                row += '<td style="text-align:right;">' + jsonData[iCount].lockamount + '</td>';
                row += '<td style="text-align:right;">' + jsonData[iCount].totaldeduction + '</td>';
                row += '<td style="text-align:right;">' + jsonData[iCount].netpayable + '</td>';
                //  row += '<td><input type="checkBox" name="check_list2"  value=' + jsonData[iCount].Loginid + '></td>';
                row += '</tr>';
                table += row;
            }
            $('#repMsg').html(table);
            $('#example').dataTable().val(table);

        }

        function callPrint() {
            w = window.open("printwelcome.htm?name=Payout Report", "", "location=0,status=1,scrollbars=1,width=1000,height=650");
            w.moveTo(0, 0);
        }
        function Reset() {
            window.location = "Payoutdeductiomemberwise.aspx";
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
                    <div class="row breadcrumbs-top d-inline-block">
                        <div class="breadcrumb-wrapper col-12">
                            <ol class="breadcrumb">
                                <li class="breadcrumb-item"><a href="#">Financial Manager </a> </li>
                                <li class="breadcrumb-item active"> Payout Deduction  </li>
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
              <h4 class="card-title"><i class="ft-file-text"></i> Payout Deduction List</h4>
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
                    <div class="product-shop">
                        <div class="widget-body" id="printT">
                        <div class="table-responsive">
                            <table id="example" class="table table-striped table-bordered" style="width: 100%">
                            <thead>
                                <tr style="background-color: #F0F0F0">
                                    <th rowspan="2">#
                                    </th>
                                    <th rowspan="2">Username
                                    </th>
                                    <th rowspan="2" class="hidden-phone">Name
                                    </th>
                                    <th rowspan="2" class="hidden-phone">Payout No.
                                    </th>
                                    <th rowspan="2" class="hidden-phone">Total Amt. (Rs.)
                                    </th>
                                    <th rowspan="2" class="hidden-phone">TDS Rate (%)
                                    </th>
                                    <th rowspan="2" class="hidden-phone">TDS Amt. (Rs.)
                                    </th>
                                    <th rowspan="2" class="hidden-phone">Processing Rate (%)
                                    </th>
                                    <th rowspan="2" class="hidden-phone">Processing Amt. (Rs.)
                                    </th>
                                    <%--<th rowspan="2" class="hidden-phone">
                                               SLD (Rs.)
                                            </th>--%>
                                    <th rowspan="2" class="hidden-phone">Lock Amount (Rs.)
                                    </th>
                                    <th rowspan="2" class="hidden-phone">Total Deduction (Rs.)
                                    </th>
                                    <th rowspan="2" class="hidden-phone">Net Payable (Rs.)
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
    </div>

</asp:Content>
<asp:Content ID="Content3" ContentPlaceHolderID="ContentPlaceHolder2" runat="Server">
</asp:Content>

