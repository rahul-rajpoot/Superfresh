<%@ Page Title="" Language="C#" MasterPageFile="~/BOM/newMaster.master" EnableEventValidation="false" AutoEventWireup="true" CodeFile="List_kycvoucher.aspx.cs" Inherits="BOM_neWlist_kycvoucher" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="Server">
    <script>

        //________________________________________________Document Ready _________________________________
        var CurrencyCode = '<%= Session["A_CurrencyCode"] %>';
        var CurrencyRate = '<%= Session["A_CurrencyRate"] %>';
        var CurrencySymbol = '<%= Session["A_CurrencySymbol"] %>';
        var memberRegno = '<%= Session["MaxReg"] %>';
        var mloginid = '<%=  Session["Mloginid"] %>';
        var type_value = 'Free';
        var sepinid = 0;
        jQuery(document).ready(function () {

            getKit('0');
            GetEVoucher(sepinid, '', '', '', mloginid, 'SoldButNotJoin');
        });


        function getQuery(key) {
            var temp = location.search.match(new RegExp(key + "=(.*?)($|\&)", "i"));
            if (!temp) return;
            return temp[1];
        }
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

            var table = '';
            var jsonData = msg.d;
            for (var iCount = 0; iCount < jsonData.length; iCount++) {
                if (jsonData[iCount].kitType == '0' && JoinCtr == '0') {
                    JoinCtr = JoinCtr + 1;
                    table += ' ---- Select Pin E-Pin ----';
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


        function GetEVoucher(sepinid, kid, datefrom, dateto, loginid, type) {

            $.ajax({
                type: "POST",
                url: "Getdata_member.asmx/ListEVouchers",
                data: "{ sepinid:'" + sepinid + "', kid:'" + kid + "', solddate_from:'" + datefrom + "', solddate_to : '" + dateto + "',loginid:'" + mloginid + "',type:'" + type + "'}",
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
            $('#example').dataTable().fnDestroy();
            for (var iCount = 0; iCount < jsonData.length; iCount++) {
                var row = '<tr>';

                row += '<td>' + (iCount + 1) + '</td>';
                row += '<td style="text-align:right;">' + jsonData[iCount].epinNumber + '</td>';
                row += '<td style="text-align:right;">' + jsonData[iCount].kitCode + '</td>';
                row += '<td style="text-align:right;">' + jsonData[iCount].SDate + '</td>';

                row += '<td>' + jsonData[iCount].SName + '</td>';

                row += '<td>' + jsonData[iCount].SoldTo + '</td>';
                if (jsonData[iCount].SoldTo == '') {
                    row += '<td><input type="text" class="span10" id="amt' + jsonData[iCount].epinNumber + '" maxlength="10" onkeyup="return enterNumeric(' + jsonData[iCount].epinNumber + ',this)"></td>';
                }
                else {
                    row += '<td>  </td>';
                }
                if (jsonData[iCount].SoldTo == '') {
                    row += '<td><a href="javascript:;" onclick="return sendsms(' + jsonData[iCount].epinNumber + ',1)" class="btn btn-success" style="padding: 2px 8px;"><i class="icon-envelope"></i> Send</a> </td>';
                }
                else {
                    row += '<td>  </td>';
                }
                row += '</tr>';
                table += row;
            }

            $('#repMsg').html(table);

            $('#example').dataTable().val(table);
            $('#progressdiv').html("");
            $('#progressicon_text').html("");
        }

        function sendsms(epin) {
            var mobileno = $('#amt' + epin + '').val();

            $('html, body').animate({ scrollTop: 0 }, '0.2');
            $('#errorDiv').html("");
            $('#errorDiv').removeClass().addClass("<button data-dismiss='alert' class='close'>×</button> alert alert-error");
            $('#errorDiv').show();
            return false;

        }

        function enterNumeric(a, txt) {
            var sText = txt.value
            validText = sText.substring(0, sText.length - 1)
            var ValidChars = "0123456789";
            var Char;
            for (i = 0; i < sText.length; i++) {
                Char = sText.charAt(i);
                if (ValidChars.indexOf(Char) == -1) {
                    txt.value = validText

                }
            }
        }
        function FilterListEvoucher() {


            var calender = $('#form-date-range').text();

            var kid = 1;
            $('#progressdiv').html('<img src="../img/progress_loading.GIF" />');
            setTimeout(function FilterListEvoucher() { GetEVoucher(sepinid, kid, $("#datepicker").val(), $("#datepicker1").val(), mloginid, type_value) }, 100);

        }

        //_______________________________________________ Username Search on (TextChang) _________________________________________

        function Free() {
            var free_v = $("#<%= Radio_free.ClientID%>").val();
            type_value = free_v;
            GetEVoucher(sepinid, 1, '', '', mloginid, 'SoldButNotJoin');
        }
        function SoldBNJ() {
            var solbnj_v = $("#<%= Radio_soldbnj.ClientID%>").val();
            type_value = solbnj_v;

            GetEVoucher(sepinid, 1, '', '', mloginid, 'Sold');

        }
        function Sold() {
            var sold_v = $("#<%= Radio_sold.ClientID%>").val();
            type_value = sold_v;

            GetEVoucher(sepinid, 1, '', '', mloginid, 'Alloted');

        }

        //_______________________________________________ Kit E-Pin Search on (Kit Item Change) _________________________________________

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



        //_______________________________________________ Print _________________________________________

        function callPrint() {
            w = window.open("printwelcome.htm?name=E-Pin List", "", "location=0,status=1,scrollbars=1,width=1300,height=650");
            w.moveTo(0, 0);
        }

        //________________________________________________Cancel   _________________________________

        function Cancel() {
            window.location.assign("neWlist_kycvoucher.aspx")
        }


        function Reset() {
            window.location.assign("neWlist_kycvoucher.aspx");
        }
    </script>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="Server">
    <div class="app-content content">
        <div class="content-wrapper">
            <div class="content-header row">
                <div class="content-header-left col-md-6 col-12 mb-2 breadcrumb-new">
                    <h3 class="content-header-title mb-0 d-inline-block">List E-Pin</h3>
                    <div class="row breadcrumbs-top d-inline-block">
                        <div class="breadcrumb-wrapper col-12">
                            <ol class="breadcrumb">
							<li class="breadcrumb-item"><a href="default.aspx">Home</a> </li>
                                <li class="breadcrumb-item"><a href="#">E-Pin Manager</a> </li>
                                <li class="breadcrumb-item active">List E-Pin </li>
                            </ol>
                        </div>
                    </div>
                </div>
            </div>
            <div class="content-header row"></div>
            <div class="content-body">
                <!-- eCommerce statistic -->
                <!-- Basic Horizontal Timeline -->
                <div class="row match-height">
                    <div class="col-xl-12 col-lg-12">
                        <div class="card">
                            <div class="card-header">
                                <h4 class="card-title"><i class="ft-filter"></i>Filter</h4>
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
                                                <div class="col-sm-3 p-0">

                                                    <div class="form-group mb-2">
                                                        <label class="pt-1">&nbsp; &nbsp; &nbsp; &nbsp; </label>
                                                        <div class="input-group">
                                                            <div class="d-inline-block custom-control custom-radio mr-1">
                                                                <input type="radio" name="customer2" onclick="Free();" class="custom-control-input" checked runat="server" id="Radio_free" />
                                                                <label class="custom-control-label" for="ctl00_ContentPlaceHolder1_Radio_free">Available</label>
                                                            </div>
                                                            <div class="d-inline-block custom-control custom-radio  mr-1">
                                                                <input type="radio" name="customer2" onclick="Sold();" class="custom-control-input" runat="server" id="Radio_sold" />
                                                                <label class="custom-control-label" for="ctl00_ContentPlaceHolder1_Radio_sold">Used</label>
                                                            </div>
                                                            <div class="d-inline-block custom-control custom-radio">
                                                                <input type="radio" id="Radio_soldbnj" onclick="SoldBNJ();" runat="server" name="customer2" class="custom-control-input" />
                                                                <label class="custom-control-label" for="ctl00_ContentPlaceHolder1_Radio_soldbnj">Total</label>
                                                            </div>
                                                        </div>
                                                    </div>
                                                </div>


                                                <div class="col-sm-3">
                                                    <label class="w-100">&nbsp; &nbsp; &nbsp; &nbsp; </label>
                                                    <button onclick="return FilterListEvoucher();" id="btnlistvoucher" class="btn btn-success box-shadow-2 mr-1 mb-1" type="submit"><i class="la la-check"></i> Submit</button>
                                                    <button class="btn btn-danger box-shadow-2 mb-1" onclick="return Reset();" id="Button1" type="submit"><i class="fas fa-times"></i> Cancel</button>
                                                </div>
                                            </div>
                                        </div>
                                        <div id="progressdiv" style="text-align: center"></div>

                                    </form>
                                </div>
                            </div>
                        </div>
                    </div>
                    <div class="col-md-12 order-md-1">
                        <div class="card">
                            <div class="card-head">
                                <div class="card-header">
                                    <h4 class="card-title" id="hidden-label-square-controls"><i class="ft-file-text"></i>E-Pin List</h4>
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
                            <div class="card-content">
                                <div class="card-body card-bodyother">
                                    <!-- Invoices List table -->
                                    <div class="table-responsive">
                                        <div class="widget-body" id="printT">
                                            <table id="example" class="table table-striped table-bordered" style="width: 100%">
                                                <thead>
                                                    <tr role="row">
                                                        <th>#
                                                        </th>
                                                        <th>E-Pin 
                                                        </th>
                                                        <th>Package 
                                                        </th>
                                                        <th>Purchased On
                                                        </th>
                                                        <th>Allotted By 
                                                        </th>
                                                        <th>Registered By User ID
                                                        </th>
                                                        <th>Mobile No
                                                        </th>
                                                        <th>SMS
                                                        </th>
                                                    </tr>
                                                </thead>
                                                <tbody id="repMsg">
                                                </tbody>
                                                <tfoot>
                                                </tfoot>

                                            </table>
                                        </div>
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
    <!-- ////////////////////////////////////////////////////////////////////////////-->
    
</asp:Content>
<asp:Content ID="Content3" ContentPlaceHolderID="ContentPlaceHolder2" runat="Server">

      <script type="text/javascript">

          $(window).load(function () {
              $('.is-shownEL').addClass('active');
              $('.nav-item').removeClass('active');
          });

</script>
</asp:Content>

