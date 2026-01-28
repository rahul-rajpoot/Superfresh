<%@ Page Title="" Language="C#" MasterPageFile="~/BOA/AdminMaster.master" AutoEventWireup="true" CodeFile="Payoutlist.aspx.cs" Inherits="BOA_list_voucher" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="Server">
    <!-- PAGE SPECIFIC SCRIPTS -->
    <link rel="stylesheet" type="text/css" href="../assets/gritter/css/jquery.gritter.css" />
    <link rel="stylesheet" type="text/css" href="../assets/uniform/css/uniform.default.css" />
    <link rel="stylesheet" type="text/css" href="../assets/chosen-bootstrap/chosen/chosen.css" />
    <link rel="stylesheet" type="text/css" href="../assets/bootstrap-daterangepicker/daterangepicker.css" />
    <link rel="stylesheet" type="text/css" href="../assets/bootstrap-datepicker/css/datepicker.css" />
    <link rel="stylesheet" href="../assets/data-tables/DT_bootstrap.css" />
    <script type="text/javascript" src="../assets/bootstrap-datepicker/js/bootstrap-datepicker.js"></script>
    <script type="text/javascript" src="../assets/bootstrap-daterangepicker/date.js"></script>
    <script type="text/javascript" src="../assets/bootstrap-daterangepicker/daterangepicker.js"></script>
    <script type="text/javascript" src="../assets/bootstrap-timepicker/js/bootstrap-timepicker.js"></script>
    <script src="../Controler%20JS/voucher_status.js" type="text/javascript"></script>
    <script src="../assets/bootstrap-inputmask/bootstrap-inputmask.min.js" type="text/javascript"></script>
    <!--- PAGE SPECIFIC SCRIPTS ENDS -->
    <script type="text/javascript">
        var today = new Date();
        var dd = today.getDate();
        var mm = today.getMonth() + 1; //January is 0!
        var yyyy = today.getFullYear();

        if (dd < 10) {
            dd = '0' + dd
        }

        if (mm < 10) {
            mm = '0' + mm
        }

        today = dd + '/' + mm + '/' + yyyy;
        var type = 0;
        var regno = '';
        var amount = '';
        jQuery(document).ready(function () {


            $("#<%= txttransactiondate.ClientID%>").val(today);

            var payid = getQuery('id');
            var status = getQuery('comment');
            if (status == 1) {

                $("#<%= btnpayment.ClientID%>").hide();
            }
            else {

                $("#<%= btnpayment.ClientID%>").show();
            }
            if (payid == undefined) {

                $('#progressdiv').html('<img src="../images/progress_loadings.GIF" />');
                setTimeout(function FilterListEvoucher() { getPayoutlist('0') }, 100);
            }
            else if (payid && status) {

                $('#progressdiv').html('<img src="../images/progress_loadings.GIF" />');
                setTimeout(function FilterListEvoucher() { getPayoutlist(payid) }, 100);
                getLotdetails(payid);
            }
            else {

                $('#progressdiv').html('<img src="../images/progress_loadings.GIF" />');
                setTimeout(function FilterListEvoucher() { getPayoutlist(payid) }, 100);
                getLotdetails(payid);
            }
            $("#<%= Button1.ClientID%>").hide();
            $("#<%= Button2.ClientID%>").hide();
            $("#<%= Button3.ClientID%>").hide();
            $("#<%= txttransaction.ClientID%>").hide();
            $("#<%= txtremark.ClientID%>").hide();
            $('#text').hide();
            $("#<%= txttransactiondate.ClientID%>").hide();
            $('#Label1').hide();
            $('#Label4').hide();

            $("#selectall").click(function () {
                var checkAll = $("#selectall").prop('checked');
                    if (checkAll) {
                        $(".case").prop("checked", true);
                    } else {
                        $(".case").prop("checked", false);
                    }
                });

            $(".case").click(function(){
                if($(".case").length == $(".case:checked").length) {
                    $("#selectall").prop("checked", true);
                } else {
                    $("#selectall").prop("checked", false);
                }

            });
        });
        function getQuery(key) {
            var temp = location.search.match(new RegExp(key + "=(.*?)($|\&)", "i"));
            if (!temp) return;
            return temp[1];
        }
        function getPayoutlist(payid) {
            $.ajax({
                type: "POST",
                url: "PayoutPayment.asmx/getPayoutlist",
                data: "{payid:" + payid + "}",
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                success: BindProductEvoucher,
                error: function (xhr, status, error) {
                    alert(error);
                }
            });
        }
        var iCount = 0;
        function BindProductEvoucher(msg) {
            var table = '';
            var jsonData = msg.d;
            for (var iCount = 0; iCount < jsonData.length; iCount++) {
                var row = '<tr>';
                row += '<td>' + (iCount + 1) + '</td>';
                row += '<td>' + jsonData[iCount].loginid + '</td>';
                row += '<td>' + jsonData[iCount].name + '</td>';
                row += '<td>' + jsonData[iCount].accountno + '</td>';
                row += '<td>' + jsonData[iCount].bankname + '</td>';
                row += '<td>' + jsonData[iCount].ifsccode + '</td>';
                if (jsonData[iCount].paysettlement == "Transfered") {
                    if (jsonData[iCount].refno == '' || jsonData[iCount].refno == null)
                    { row += '<td><input style="width:50px" type="text"  id="txt_dorder' + jsonData[iCount].regno + '" value=' + jsonData[iCount].refno + '></td>'; }
                    else { row += '<td><input style="width:50px" type="text" disabled id="txt_dorder' + jsonData[iCount].regno + '" value=' + jsonData[iCount].refno + '></td>'; }
                }
                else {
                    row += '<td>N/A</td>';
                }
                row += '<td>' + jsonData[iCount].paysettlement + '</td>';
                row += '<td>' + jsonData[iCount].totalamont + '</td>';
                row += '<td>' + jsonData[iCount].netpayable + '</td>';
                if (jsonData[iCount].paysettlement == "Transfered") {
                    if (jsonData[iCount].refno == '' || jsonData[iCount].refno == null)
                    { row += '<td><input type="checkbox" class="case" name="case" checked  value=' + jsonData[iCount].regno + ' id="chk' + iCount + '"></td>'; }
                    else { row += '<td><input type="checkbox" class="case" name="case" checked  value=' + jsonData[iCount].regno + ' id="chk' + iCount + '"></td>'; }

                }
                else {
                    row += '<td><input type="checkbox" class="case" name="case" checked  value=' + jsonData[iCount].regno + ' id="chk' + iCount + '"></td>';
                }
                row += '</tr>';
                table += row;
            }
            var row = '<tr class="hidden">';
            row += '<td></td>';
            row += '<td></td>';
            row += '<td></td>';
            row += '<td></td>';
            row += '<td class="col-md-6"></td>';
            // row += '<td></td>';
            row += '<td></td>';
            row += '<td></td>';
            row += '<td></td>';
            row += '<td></td>';
            row += '<td class="hidden-phone"><input type="text" class="span14"  name="Amount" value="0"></td>';
            row += '<td><input type="checkBox" name="check_list" checked value=0></td>';
            row += '</tr>';
            //table += row;
            $('#repMsg').html(table);
            $('#progressdiv').html('');
           // $('#example').dataTable().val(table);
        }
        function checkempty() {

            var remark = $("#<%= txtremark.ClientID%>").val();
            var transactionno = $('#ctl00_ContentPlaceHolder1_txttransaction').val();
            var transactiondate = $("#<%= txttransactiondate.ClientID%>").val();
            if (transactionno == "") {

                errorText = "Please Enter Transaction No. !!"
                $('html, body').animate({ scrollTop: 0 }, '-10.2');
                $('#errorDiv').html("<button data-dismiss='alert' class='close'>×</button>" + errorText);
                $('#errorDiv').removeClass().addClass("alert alert-error");
                $('#errorDiv').show();
                //return false;
            }
            if (transactiondate == "") {
                errorText = "Please Select Transaction Date !!"
                $('html, body').animate({ scrollTop: 0 }, '-10.2');
                $('#errorDiv').html("<button data-dismiss='alert' class='close'>×</button>" + errorText);
                $('#errorDiv').removeClass().addClass("alert alert-error");
                $('#errorDiv').show();
                //return false;
            }

        }
        var check = 0;
        function GetpaymentConfirm() {
            Checkpaymnetmode1();


        }
        function showSuccess(msg) {
            if (msg.d == "1") {

                updatetransactionno();
            }
        }
        function updatetransactionno() {

            var payid = getQuery('id');
            var remark = $("#<%= txtremark.ClientID%>").val();
            var transactionno = $("#<%= txttransaction.ClientID%>").val();
            var transactiondate = $("#<%= txttransactiondate.ClientID%>").val();
            $.ajax({
                type: "POST",
                url: "PayoutPayment.asmx/updatepaymenttransactionno",
                data: "{lid:" + payid + ",transactionno:'" + transactionno + "', transactiondate:'" + transactiondate + "', remark:'" + remark + "' }",
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                success: showSuccess1,
                error: function (xhr, status, error) {

                    $('html, body').animate({ scrollTop: 0 }, '0.2');
                    $('#errorDiv').html("" + '<%=  MSG.Show("Payment") %>' + "");
                    $('#errorDiv').addClass("<button data-dismiss='alert' class='close'>×</button> alert alert-success");
                    $('#errorDiv').show();
                }
            });
        }
        function showSuccess1(msg) {
            if (msg.d == "1") {

                window.location = "PayoutPaymentDetails.aspx";
                //                $('html, body').animate({ scrollTop: 0 }, '0.2');
                //                $('#errorDiv').html("" + '<%=  MSG.Show("Payment") %>' + "");
                //                $('#errorDiv').removeClass().addClass("<button data-dismiss='alert' class='close'>×</button> alert alert-success");
                //                $('#errorDiv').show();
            }
        }
        function callPrint() {
            w = window.open("PrintWelcome.aspx?name=Grahak List With Release Amount", "", "location=0,status=1,scrollbars=1,width=1000,height=650");
            w.moveTo(0, 0);
        }
        function getLotdetails(payid) {
            $.ajax({
                type: "POST",
                url: "PayoutPayment.asmx/getPayoutpaymentlist",
                data: "{payid:" + payid + "}",
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                success: bindDetail2,
                error: function (xhr, status, error) {

                }
            });
        }
        function bindDetail2(msg) {

            var jsonData = msg.d;
            if (jsonData.length > 0) {
                var lotno = document.getElementById("lbllotno");
                var paymode = document.getElementById("lblpaymentmode");
                var paidmember = document.getElementById("lblpaidmember");
                var createon = document.getElementById("lblcreateon");
                var bank = document.getElementById("lblbank");
                var doc = document.getElementById("lbldoc");
                var transdate = document.getElementById("Label2");
                var status1 = document.getElementById("Label3");
                $('#errorDiv').hide();
                for (var iCount = 0; iCount < jsonData.length; iCount++) {
                    lotno.innerHTML = (jsonData[0].batchno);
                    paymode.innerHTML = (jsonData[0].paymentmode);
                    paidmember.innerHTML = (jsonData[0].noofmember);
                    createon.innerHTML = (jsonData[0].batchdate);
                    bank.innerHTML = (jsonData[0].bankname);
                    doc.innerHTML = (jsonData[0].batchconfdate);
                    transdate.innerHTML = (jsonData[0].transdate);
                    status1.innerHTML = (jsonData[0].paysettlement);
                }
            }
            else {
                lotno.innerHTML = "";
                paymode.innerHTML = "";
                paidmember.innerHTML = "";
                createon.innerHTML = "";
                bank.innerHTML = "";
                doc.innerHTML = "";
                transdate.innerHTML = "";
                status1.innerHTML = "";
                return false;
            }
        }
        //_______________________________________________ [Deactive]  Check Unchecked CheckBox _____________________________ 
        function Check(chk) {
            if (document.Activate.Check_ctr.checked == true) {
                for (i = 0; i < chk.length; i++)
                    chk[i].checked = true;
            } else {

                for (i = 0; i < chk.length; i++)
                    chk[i].checked = false;
            }
        }
        //_______________________________________________ {Active]  Check Unchecked CheckBox _____________________________
        var noofselectedMember2 = 0;
        function GetSelectedMember() {
            //for (i = 0; i < document.Activate.check_list.length; i++) {
            //    if (document.Activate.check_list[i].checked == true) {
            //        regno += document.Activate.check_list[i].value + ",";
            //        amount = 0;// += document.Activate.Amount[i].value + ",";
            //        noofselectedMember2 = noofselectedMember2 + 1;
            //    }
            //}
             $('#example > tbody  > tr').each(function (tr) {
                if ($("#chk" + tr + ":checked").length > 0) {
                    regno += $("#chk" + tr).val() + ",";
                    amount = 0;//+= $("#txtamt" + tr).val() + ",";
                    noofselectedMember2 = noofselectedMember2 + 1;
                }
                     $('#div4').html('<img src="../images/progress_loadings.GIF" />');

                });
            if (noofselectedMember2 >=0) {
                '<%Session["totalregnoP"] = "' + regno + '"; %>';
                '<%Session["totalamountP"] = "' + amount + '"; %>';
                $("#<%= Button1.ClientID%>").show();
                $("#<%= Button2.ClientID%>").show();
                $("#<%= Button3.ClientID%>").show();
                $("#<%= btnpayment.ClientID%>").hide();
                Checkpaymnetmode();
            }
            else {
                $('#errorDiv').html("<button data-dismiss='alert' class='close'>×</button> You have select  <strong>" + noofselectedMember2 + "</strong> Members please select at least one member. !!");
                $('#errorDiv').removeClass().addClass("alert alert-info");
                $('#errorDiv').show();
            }
        }
        function Checkpaymnetmode() {

            var payid = getQuery('id');
            $.ajax({
                type: "POST",
                url: "PayoutPayment.asmx/Checkpaymentmode",
                data: "{ lid:" + payid + " }",
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                success: statusPcodeResult,
                error: function (xhr, status, error) {
                    $('html, body').animate({ scrollTop: 0 }, '0.2');
                    $('#errorDiv').show();
                    $('#errorDiv').removeClass().addClass('alert alert-error');
                    $('#errorDiv').html("<button data-dismiss='alert' class='close'>×</button> <strong>Error , </strong>There are some technical error. Please Try Again.");
                }
            });
        }
        function statusPcodeResult(result) {
            var jsonResult = result.d;
            if (jsonResult <= 0) {

                $("#<%= txttransaction.ClientID%>").show();
                $('#text').show();
                $("#<%= txttransactiondate.ClientID%>").show();
                $('#Label1').show();
                $('#Label4').show();
                $("#<%= txtremark.ClientID%>").show();
            }
            else {
                $("#<%= txttransaction.ClientID%>").hide();
                $('#text').hide();
                $("#<%= txttransactiondate.ClientID%>").hide();
                $('#Label1').hide();
                $('#Label4').hide();
                $("#<%= txtremark.ClientID%>").hide();
            }
        }
        function Checkpaymnetmode1() {
            var payid = getQuery('id');
            $.ajax({
                type: "POST",
                url: "PayoutPayment.asmx/Checkpaymentmode",
                data: "{ lid:" + payid + " }",
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                success: statusPcodeResult1,
                error: function (xhr, status, error) {
                    $('html, body').animate({ scrollTop: 0 }, '0.2');
                    $('#errorDiv').show();
                    $('#errorDiv').removeClass().addClass('alert alert-error');
                    $('#errorDiv').html("<button data-dismiss='alert' class='close'>×</button> <strong>Error, </strong>There are some technical error. Please Try Again.");
                }
            });
        }
        function statusPcodeResult1(result) {
            var jsonResult = result.d;
            $('#errorDiv').addClass().removeClass();
            $('#errorDiv').html('');
            
            if (jsonResult <= 0) {
                
                if (checkempty() != false) {

                    var payid = getQuery('id');
                    
                    $.ajax({
                        type: "POST",
                        url:"PayoutPayment.asmx/getpayconfirm",
                        data: "{payid:" + payid + ",regno:'" + regno + "', amt:'" + amount + "' }",
                        contentType: "application/json; charset=utf-8",
                        dataType: "json",
                        success: showSuccess,
                        error: function (xhr, status, error) {
                            $('html, body').animate({ scrollTop: 0 }, '0.2');
                            $('#errorDiv').html("" + '<%=  MSG.Show("Payment") %>' + "");
                            $('#errorDiv').addClass("<button data-dismiss='alert' class='close'>×</button> alert alert-success");
                            $('#errorDiv').show();
                        }
                    });
                }


            }
            else {
                
                var payid = getQuery('id');
                $.ajax({
                    type: "POST",
                    url: "PayoutPayment.asmx/getpayconfirm",
                    data: "{payid:" + payid + ",regno:'" + regno + "', amt:'" + amount + "' }",
                    contentType: "application/json; charset=utf-8",
                    dataType: "json",
                    success: showSuccess,
                    error: function (xhr, status, error) {
                        $('html, body').animate({ scrollTop: 0 }, '0.2');
                        $('#errorDiv').html("" + '<%=  MSG.Show("Payment") %>' + "");
                        $('#errorDiv').addClass("<button data-dismiss='alert' class='close'>×</button> alert alert-success");
                        $('#errorDiv').show();
                    }
                });
                $("#<%= txttransaction.ClientID%>").hide();
                $('#text').hide();
                $("#<%= txttransactiondate.ClientID%>").hide();
                $('#Label1').hide();
                $('#Label4').hide();
                $("#<%= txtremark.ClientID%>").hide();
            }
        }
        function SetSession(regno, amt) {
            $.ajax({
                type: "POST",
                url: "PayoutPayment.asmx/setRegnoAmt",
                data: "{regno:'" + regno + "',amt:'" + amt + "' }",
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                success: BindProductEvoucher2,
                error: function (xhr, status, error) {
                }
            });
        }
        function BindProductEvoucher2(msg11) {

        }
    </script>
    <script>
        function Reset() {
            window.location = "PayoutPaymentDetails.aspx";
        }
    </script>
    <script>
        function Remove1() {

            var checked_pid = "";
            $('#example tr').find(".clGroupStatuschk").each(function () {
                if ($(this).prop('checked') == true) {
                    // $('#progressdiv1').html('<img src="../img/progress_loadings.GIF" />');
                    checked_pid = $(this).val();
                    var val = $('#txt_dorder' + checked_pid + '').val();
                    var lid = getQuery('id');
                    $.ajax({
                        type: "POST",
                        url: "PayoutPayment.asmx/UpdateSelectedrerrenceno",
                        data: "{regno:" + checked_pid + ",refno:'" + val + "', lid:'" + lid + "' }",
                        contentType: "application/json; charset=utf-8",
                        dataType: "json",
                        success: citySucessInsertx,
                        error: function (xhr, status, error) {
                            alert("There are some technical error.");
                        }

                    });

                }
                // else { alert("Please select atleast one record");}
            });



        }

        function citySucessInsertx(statesuccessmsg) {
            var resultss = statesuccessmsg.d;
            if (resultss == 1) {
                //  $('html, body').animate({ scrollTop: 0 }, '0.2');
                $('#errorDiv').show();
                $('#errorDiv').removeClass().addClass('alert alert-success');
                $('#errorDiv').html("<button data-dismiss='alert' class='close'>×</button> <strong>Success, </strong>Trans No Updated Successfully");
                // $('#progressdiv1').html(' ');

            }

        }
    </script>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="Server">
    <div class="main-content">
        
        <div class="breadcrumbs">
            <ul>
                <li><a href="Default.aspx" title="">Dashboard</a></li>
                <li><a href="#" title="">Payment Details</a></li>                
            </ul>
        </div>

        <div class="row-fluid" id="divconfirmdispatch1">
                <div class="col-md-12">
                    <!-- BEGIN SAMPLE FORM widget-->
                    <div class="widget">
                        <div class="widget-title">
                            <h4>
                                <i class="icon-credit-card"></i>Lot Details :</h4>
                            <span class="tools"><a href="javascript:;" class="icon-chevron-down"></a></span>
                        </div>
                        <div class="widget-body">
                            <div action="#" class="form-horizontal">
                                <div class="row">
                                    <div class="col-md-6">
                                        <div class="col-md-4">
                                            Lot No.
                                        </div>
                                        <div class="col-md-8">
                                            <label class="control-label" id="lbllotno"></label>
                                        </div>
                                    </div>
                                    <div class="col-md-6">
                                        <div class="col-md-4">
                                            Created On
                                        </div>
                                        <div class="col-md-8">
                                            <label class="control-label" id="lblcreateon"></label>
                                        </div>
                                    </div>
                                </div>
                                <div class="row">
                                    <div class="col-md-6">
                                        <div class="col-md-4">
                                            Payment Mode
                                        </div>
                                        <div class="col-md-8">
                                            <label class="control-label" id="lblpaymentmode"></label>
                                        </div>
                                    </div>
                                        <div class="col-md-6">
                                        <div class="col-md-4">
                                            Payee Bank
                                        </div>
                                        <div class="col-md-8">
                                            <label class="control-label" id="lblbank"></label>
                                        </div>
                                    </div>
                                </div>
                                <div class="row">
                                    <div class="col-md-6">
                                        <div class="col-md-4">
                                            Paid Member
                                        </div>
                                        <div class="col-md-8">
                                            <label class="control-label" id="lblpaidmember"></label>
                                        </div>
                                    </div>
                                    <div class="col-md-6">
                                        <div class="col-md-4">
                                            Settlement Date
                                        </div>
                                        <div class="col-md-8">
                                            <label class="control-label" id="lbldoc"></label>
                                        </div>
                                    </div>
                                </div>
                                <div class="row">
                                    <div class="col-md-6">
                                        <div class="col-md-4">
                                            Transaction Date
                                        </div>
                                        <div class="col-md-8">
                                            <label class="control-label" id="Label2"></label>
                                        </div>
                                    </div>
                                    <div class="col-md-6">
                                        <div class="col-md-4">
                                            Lot Status
                                        </div>
                                        <div class="col-md-8">
                                            <label class="control-label" id="Label3"></label>
                                        </div>
                                    </div>
                                </div>
                                    
                             </div>
                                <div id="progressdiv" class="col-md-6"></div>
                                <br clear="all">
                            </div>
                        </div>
                 </div>
                    <!-- END SAMPLE FORM widget-->
        </div>
        
        <div class="row-fluid">
                <div class="col-md-12">
                    <div class="widget">
                        <div>
                            <h4>
                                <i class="icon-list-ol"></i>Customer List
                            </h4>
                            <span class="tools"><a href="#" onclick="tableToExcel('example', 'List Of Distributor' , 'Distributor List Of Payout Release')"
                                class="icon-download-alt element" data-original-title="Download" data-toggle="tooltip"
                                data-placement="top"></a><a href="javascript:;" class="icon-print element" data-original-title="Print"
                                    onclick="callPrint();" data-toggle="tooltip" data-placement="top"></a><a href="javascript:;"
                                        class="icon-chevron-down"></a></span>
                        </div>
                        <div class="widget-body" style="overflow-x: scroll; overflow-y: hidden" id="printT">
                                            <form name="Activate" class="form-horizontal">
                                            <table class="table table-bordered table-hover" style="width: 100%" id="example">
                                                <thead>
                                    <tr style="background-color: #F0F0F0">
                                        <th>
                                            #
                                        </th>
                                        <th>
                                            Mobile No
                                        </th>
                                        <th>
                                            Name
                                        </th>
                                        <th>
                                            Account No
                                        </th>
                                        <th>
                                            Bank Name
                                        </th>
                                        <%-- <th>
                                            Branch Name
                                        </th>--%>
                                        <th>
                                            IFSC Code
                                        </th>
                                        <%-- 
                                        <th>
                                            Confirm Date
                                        </th>--%>
                                        <th>
                                            Trans No.
                                        </th>
                                        <th>
                                            Status
                                        </th>
                                        <th>
                                            Current Balance
                                        </th>
                                        <th>
                                            Payable Amt.
                                        </th>
                                        <th class="hidden-phone">
                                            Settled <input type="checkbox" id="selectall" checked/>
                                        </th>
                                    </tr>
                                </thead>
                                <tbody id="repMsg">
                                </tbody>
                            </table>
                            </form>
                            <label id="Label4">Remark</label>&nbsp;<textarea class="span4 " rows="4" runat="server" id="txtremark"></textarea>&nbsp;<br />
                            <label id="text">Transaction No</label>&nbsp;<input type="text" id="txttransaction" class="span4" runat="server" />&nbsp;
							<label id="Label1">Transaction Date</label>&nbsp;<input type="text" id="txttransactiondate" class="m-ctrl-medium date-picker span4" runat="server" /><br />
                            <button class="btn btn-primary" runat="server" type="button" id="btnpayment" onclick="GetSelectedMember();">
                                <i class="icon-ok icon-white"></i>Proceed</button>
                            <button class="btn btn-success" runat="server" type="button" id="Button1" onclick=" GetpaymentConfirm();">
                                <i class="icon-ok icon-white"></i>Confirm</button>
                            <button class="btn btn-danger" runat="server" type="button" id="Button2" onclick=" Reset();">
                                <i class="icon-ban-circle icon-white"></i>Cancel</button>
                            <button class="btn btn-inverse" runat="server" type="button" visible="false" id="Button3" onclick=" Reset();">
                                <i class="icon-ban-circle icon-white"></i>Another Payment</button>
                            <button class="btn btn-info hidden" runat="server" type="button" id="Button4" href="#myModal2"
                                data-toggle="modal">
                                <i class="icon-ok icon-white"></i>Update Trans No.</button>
                            <div id="errorDiv">
                            </div>
                        </div>
                    </div>
                </div>
                <div id="myModal2" class="modal hide fade" tabindex="-1" role="dialog" aria-labelledby="myModalLabel2"
                    aria-hidden="true">
                    <div class="modal-header">
                        <button type="button" class="close" data-dismiss="modal" aria-hidden="true">
                            ×</button>
                        <h3>
                            Update Trans No.</h3>
                    </div>
                    <div class="modal-body">
                        <p id="myModalLabel2">
                           Are you sure want to update the transaction of selected member ??</p>
                    </div>
                    <div class="modal-footer">
                        <button data-dismiss="modal" class="btn btn-primary" onclick="Remove1();">
                            Yes</button>
                        <button type="button" class="btn btn-primary" data-dismiss="modal" aria-hidden="true">
                            NO</button>
                    </div>
                </div>
            </div>
        
    </div>       
    <script type="text/javascript" src="../assets/chosen-bootstrap/chosen/chosen.jquery.min.js"></script>
    <script type="text/javascript" src="../assets/uniform/jquery.uniform.min.js"></script>
    <script src="../js/scripts.js"></script>
</asp:Content>
