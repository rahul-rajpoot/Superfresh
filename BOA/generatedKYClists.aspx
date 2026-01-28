<%@ Page Title="" Language="C#" MasterPageFile="~/BOA/AdminMaster.master" AutoEventWireup="true" CodeFile="generatedKYClists.aspx.cs" Inherits="BOA_generatedKYClists" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="Server">
    <script src="d_newdhr/js/jquery-2.1.3.js"></script>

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
        .widget-body {
            padding: 5px 15px !important;
        }
    </style>

    <!--- PAGE SPECIFIC SCRIPTS ENDS -->
    <%--    
    <script src="../Controler%20JS/trans_voucher.aspx.js" type="text/javascript"></script>--%>
    <script>

        //________________________________________________Document Ready _________________________________
        var CurrencyCode = '<%= Session["A_CurrencyCode"] %>';
        var CurrencyRate = '<%= Session["A_CurrencyRate"] %>';
        var CurrencySymbol = '<%= Session["A_CurrencySymbol"] %>';
        var memberRegno = '<%= Session["MaxReg"] %>';
        var mloginid = '<%=  Session["Mloginid"] %>';
        var type_value = 'Free';
        var sepinid = getQuery('id');
        jQuery(document).ready(function () {

            getKit('0');
            GetEVoucher(sepinid, '1', '', '', mloginid, 'SoldButNotJoin');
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


        function GetEVoucher(sepinid, kid, datefrom, dateto, loginid, type) {

            $.ajax({
                type: "POST",
                url: "../BOm/Getdata_member.asmx/ListEVouchers",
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
            for (var iCount = 0; iCount < jsonData.length; iCount++) {
                var row = '<tr>';

                row += '<td>' + (iCount + 1) + '</td>';
                row += '<td>' + jsonData[iCount].epinNumber + '</td>';
                row += '<td>' + jsonData[iCount].SDate + '</td>';

                row += '<td>' + jsonData[iCount].SName + '</td>';

                row += '<td>' + jsonData[iCount].SoldTo + '</td>';
                if (jsonData[iCount].SoldTo == '') {
                    row += '<td><input type="text" class="span10" id="amt' + jsonData[iCount].epinNumber + '" maxlength="10" onkeyup="return enterNumeric(' + jsonData[iCount].epinNumber + ',this)"></td>';
                }
                else {
                    row += '<td>  </td>';
                }
                if (jsonData[iCount].SoldTo == '') {
                    row += '<td><a href="javascript:;" onclick="return sendsms(' + jsonData[iCount].epinNumber + ',1)"><i    class="icon-envelope-alt"></i>Send</a> </td>';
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



        //_______________________________________________ Print _________________________________________

        function callPrint() {
            w = window.open("printwelcome.htm?name=E-pin List", "", "location=0,status=1,scrollbars=1,width=1300,height=650");
            w.moveTo(0, 0);
        }

        //________________________________________________Cancel   _________________________________

        function Cancel() {
            window.location.assign("list_kycvoucher.aspx")
        }

    </script>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="Server">
    <div class="main-content">
        <div class="breadcrumbs">
            <ul>
                <li><a href="#/" title="">Home</a></li>
                <li><a href="#/" title="">Dashboard</a></li>
            </ul>
        </div>
        <div class="heading-sec">
            <div class="row">
                <div class="col-md-4 column">
                    <div class="heading-profile">
                        <h2>Manage Brand</h2>
                        <span>Manage your Brand</span>
                    </div>
                </div>
                <div class="col-md-8 column">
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
                <div class="container-fluid">
                    <!-- start:breadcrumb -->
                    <div class="row-fluid">
                        <div class="span12">
                            <h3 class="page-title">List KYC Pin <small></small>
                            </h3>
                            <ul class="breadcrumb">
                                <li><a href="Default.aspx"><i class="icon-home"></i></a><span class="divider">&nbsp;</span></li>
                                <li><a href="#">KYC Manager</a> <span class="divider">&nbsp;</span></li>
                                <li><a href="genEpin.aspx">List KYC Pin</a><span class="divider-last">&nbsp;</span></li>
                                <li class="pull-right search-wrap">
                                    <form class="hidden-phone" action="MemberSearch.aspx" method="get">
                                        <div class="search-input-area">
                                            <input id="Quick_member_Serch" class="search-query" type="text" placeholder="Quick Member Search">
                                            <i class="icon-search" id="btn_QuickMemberSearch"></i>
                                        </div>
                                    </form>
                                </li>
                            </ul>
                        </div>
                    </div>


                    <!-- end:breadcrumb -->
                    <div class="row-fluid">
                        <div class="col-lg-12">

                            <div class="col-lg-12" style="font-size: 11px;">
                                <div class="row-fluid">
                                    <div class="span12">
                                        <div class="widget">
                                            <div class="widget-title">
                                                <h4>KYC-Pin List
                                                </h4>
                                                <span class="tools"><a href="#" class="icon-download-alt element" data-original-title="Download"
                                                    onclick="tableToExcel('example', 'Card List' , 'TABLE HEADER ALL LIST')" data-toggle="tooltip"
                                                    data-placement="top"></a><a href="javascript:;" class="icon-print element" data-original-title="Print"
                                                        onclick="callPrint();" data-toggle="tooltip" data-placement="top"></a><a href="javascript:;"
                                                            class="icon-chevron-down"></a>
                                                    <!--<a href="javascript:;" class="icon-remove"></a>-->
                                                </span>
                                            </div>
                                            <div class="widget-body" style="height: 348px !important;" id="printT">
                                                <table class="table table-bordered table-hover" id="example">
                                                    <thead>
                                                        <tr style="background-color: #F0F0F0">
                                                            <th>#
                                                            </th>
                                                            <th>KYC-Pin 
                                                            </th>




                                                            <th>Generated On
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
                                                </table>

                                            </div>
                                            <br clear="all" />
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

