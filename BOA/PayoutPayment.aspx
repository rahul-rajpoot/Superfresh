<%@ Page Title="" Language="C#" MasterPageFile="~/BOA/AdminMaster.master" AutoEventWireup="true"
    CodeFile="PayoutPayment.aspx.cs" Inherits="BOA_list_voucher" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="Server">
    
    <!--- PAGE SPECIFIC SCRIPTS ENDS -->
    <script type="text/javascript">
        var type = 0;
        jQuery(document).ready(function () {
            $('#user').show();
            $('#amount').hide();
            $('#totalbal').hide();
            $('#payout').hide();
            $("#<%= btnpayment.ClientID%>").hide();
            $("#<%= Button1.ClientID%>").hide();
            $("#<%= Button2.ClientID%>").hide();
            $('#bindbank').hide();

            //Searchuser();
            GetPayout();
            Getddlbank();
            
            
            // GetProductEvoucher('', '0', '0', '0', '3');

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
        function Searchuser() {
            $(".autosuggest1").autocomplete({
                source: function (request, response) {
                    $.ajax({
                        type: "POST",
                        contentType: "application/json; charset=utf-8",
                        url: "getdata.asmx/GetAutoCompleteData",
                        data: "{'customerid':'" + $("#<%= txtusename.ClientID%>").val() + "'}",
                        dataType: "json",
                        success: function (data) {
                            response(data.d);
                        },
                        error: function (result) {

                        }
                    });
                }
            });
        }
        function checkrelease(values) {
            var txtbal = $('#txtbal' + values).text();
            var txtamt = $('#txtamt' + values).val();
            if (parseFloat(txtamt) > parseFloat(txtbal)) {
                $('#txtamt' + values).val(txtbal)
            }
        }
        function GetProductEvoucher(loginid, payid, balance, release, type, totalbal, findbank) {
            $.ajax({
                type: "POST",
                url: "PayoutPayment.asmx/PayoutPaymentFee",
                data: "{loginid:'" + loginid + "',payid:'" + payid + "',balance:'" + balance + "',release:'" + release + "',type:'" + type + "' ,totalbalance:'" + totalbal + "',bank:'" + findbank + "'}",
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                success: BindProductEvoucher,
                error: function (xhr, status, error) {
                    alert('Error');
                }
            });
        }
        function BindProductEvoucher(msg) {

            var table = '';
            var jsonData = msg.d;
            var DisabledText = ''
            $("#<%= btnpayment.ClientID%>").show();
            $('#example').DataTable().clear();
            $('#example').DataTable().destroy();
            for (var iCount = 0; iCount < jsonData.length; iCount++) {
                DisabledText = parseFloat(jsonData[iCount].ReleaseAmt) <= 0 ? "disabled=disabled " : "";
                var row = '<tr>';
                row += '<td>' + (iCount + 1) + '</td>';
                row += '<td>' + jsonData[iCount].Username + '</td>';
                row += '<td>' + jsonData[iCount].Name + '</td>';
                row += '<td>' + jsonData[iCount].mempan + '</td>';
                row += '<td>' + jsonData[iCount].bankname + '</td>';
                if(jsonData[iCount].accountno=='')
                    row += '<td style="text-align:right;">' + jsonData[iCount].accountno + '</td>';
                else
                     row += '<td style="text-align:right;">AC' + jsonData[iCount].accountno + '</td>';
                row += '<td style="text-align:right;">' + jsonData[iCount].ifsccode + '</td>';

                row += '<td class="hidden-phone" style="text-align:right;"><span id="txtbal' + jsonData[iCount].regno + '">' + jsonData[iCount].CurrentBalance + '</span></td>';
                row += '<td class="hidden-phone" style="text-align:right;"><input type="text" class="span10" onchange="checkrelease(' + jsonData[iCount].regno + ');" id="txtamt' + iCount + '" ' + DisabledText + 'name="Amount" value=' + jsonData[iCount].ReleaseAmt + '></td>';
              if (parseFloat(jsonData[iCount].ReleaseAmt)>0)
                    row += '<td  style="text-align:right;"><input type="checkbox" class="case" checked name="case" value=' + jsonData[iCount].regno + ' id="chk' + iCount + '"></td>';
                else
                    row += '<td  style="text-align:right;"><input type="checkbox" class="case" disabled name="case" value=' + jsonData[iCount].regno + ' id="chk' + iCount + '"></td>';
                    
                row += '</tr>';
                table += row;
            }
            
           var row = '<tr class="hidden">';
            row += '<td></td>';
            row += '<td></td>';
            row += '<td></td>';
            row += '<td></td>';
            row += '<td class="col-md-6"></td>';
            row += '<td></td>';
            row += '<td></td>';
            row += '<td class="hidden-phone"><span id="txtbal0"></span></td>';
            row += '<td class="hidden-phone"><input type="text" id="txtamt0" class="span10" name="Amount" value="0"></td>';
            row += '<td><input type="checkBox" name="check_list" checked value=0></td>';
            row += '</tr>';
           // table += row;
           // alert(table);
            $('#repMsg').html(table);
            $('#progressdiv').html('');
            //$('#example').DataTable().val(table);

            //CheckedAlll(document.Activate.check_list);

        }
        function GetPayout() {

            $.ajax({
                type: "POST",
                url: "getData.asmx/GetPayid",
                 data: "{YearMonthType:'Month',YearString:'2020'}",
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                success: BuildCategoryDropDownList,
                error: function (xhr, status, error) {
                    $('html, body').animate({ scrollTop: 0 }, '0.2');
                    $('#errorDiv').show();
                    $('#errorDiv').removeClass().addClass('alert alert-error');
                    $('#errorDiv').html("<button data-dismiss='alert' class='close'>×</button> <strong>Error , </strong>There are some technical error. Please Try Again.");
                }

            });
        }
        function BuildCategoryDropDownList(result) {
            var JoinCtr = 0;
            var RechargeCtr = 0;
            var table = '<option value="0">-- Select Cycle ---</option>';
            var jsonData = result.d;
            for (var iCount = 0; iCount < jsonData.length; iCount++) {
                table += '<option value=' + jsonData[iCount].payid + '>' + jsonData[iCount].pay + '</option>';
            }
            $("#<%=ddlpayout.ClientID%>").html(table);
        }
        function Getddlbank() {

            $.ajax({
                type: "POST",
                url: "PayoutPayment.asmx/Getddlbank",
                data: "",
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                success: BuildCategoryDropDownList1,
                error: function (xhr, status, error) {
                    $('html, body').animate({ scrollTop: 0 }, '0.2');
                    $('#errorDiv').show();
                    $('#errorDiv').removeClass().addClass('alert alert-error');
                    $('#errorDiv').html("<button data-dismiss='alert' class='close'>×</button> <strong>Error , </strong>There are some technical error. Please Try Again.");
                }

            });
        }
        function BuildCategoryDropDownList1(result) {
            var JoinCtr = 0;
            var RechargeCtr = 0;
            var table = '<option value="0">-- Select Bank --</option>';
            var jsonData = result.d;
            for (var iCount = 0; iCount < jsonData.length; iCount++) {
                table += '<option value=' + jsonData[iCount].PayID + '>' + jsonData[iCount].pay + '</option>';
            }
            $("#<%=bankselect.ClientID%>").html(table);
        }
        function Free() {
            $("#<%= btnpayment.ClientID%>").show();
            $('#ErrorDive').hide();
            $("#ctl00_ContentPlaceHolder1_ddlpayout").val(0);
            //  Getddlbank();
            var free_v = $("#<%= Radio_free.ClientID%>").val();
            type = free_v;
            $('#user').show();
            $('#totalbal').hide();
            $('#amount').hide();
            $('#payout').hide();
            $('#bindbank').hide();

            $('#grid').hide();
        }
        function Pay() {
            $("#<%= btnpayment.ClientID%>").show();
            $('#ErrorDive').hide();
            $("#ctl00_ContentPlaceHolder1_txtusename").val('');
            $("#ctl00_ContentPlaceHolder1_ddlpayout").val(0);
            $("#amount").show();

            // Getddlbank();
            var pay_v = $("#<%= Radio2.ClientID%>").val();
            type = pay_v;
            $('#payout').show();
            $('#totalbal').hide();
            $('#user').hide();
            $('#amount').hide();
            $("#<%= btnpayment.ClientID%>").show();
            $('#bindbank').hide();
            $('#grid').hide();
        }
        function Sold() {
            $("#<%= btnpayment.ClientID%>").show();
            $('#ErrorDive').hide();
            $("#ctl00_ContentPlaceHolder1_txtusename").val('');
            $("#ctl00_ContentPlaceHolder1_ddlpayout").val(0);
            // Getddlbank();
            var sold_v = $("#<%= Radio_sold.ClientID%>").val();
            type = sold_v;

            $('#user').hide();
            $('#payout').hide();
            $('#totalbal').hide();
            $('#amount').show();
            $("#<%= btnpayment.ClientID%>").show();
            $('#bindbank').hide();
            $('#grid').hide();
        }
        function All() {
            $("#<%= btnpayment.ClientID%>").show();
            $('#ErrorDive').hide();
            $("#ctl00_ContentPlaceHolder1_txtusename").val('');
            $("#ctl00_ContentPlaceHolder1_ddlpayout").val(0);
            // Getddlbank();
            var all_v = $("#<%= Radio1.ClientID%>").val();
            type = all_v;
            $('#user').hide();
            $('#totalbal').show();
            $('#amount').hide();
            $('#payout').hide();
            $("#<%= btnpayment.ClientID%>").show();
            $('#bindbank').hide();
            $('#grid').show();
        }
        function bank() {
            $("#<%= btnpayment.ClientID%>").show();
            $('#ErrorDive').hide();
            $("#ctl00_ContentPlaceHolder1_txtusename").val('');
            $("#ctl00_ContentPlaceHolder1_ddlpayout").val(0);
            //Getddlbank();
            var all_v = $("#<%= rdbbank.ClientID%>").val();
            type = all_v;
            $('#user').hide();
            $('#totalbal').hide();
            $('#amount').show();
            $('#payout').hide();
            $("#<%= btnpayment.ClientID%>").show();
            $('#bindbank').show();
            $('#grid').show();
            //   location.reload();
        }
        function FilterListEvoucher()
        {

            var loginid11 = $("#<%=txtusename.ClientID%>").val().split('/');
            var loginid = $("#<%=txtusename.ClientID%>").val();//loginid11[0];
            if (loginid == '')
                loginid = '0';

            var payid = $("#<%= ddlpayout.ClientID%>").val();

            if (payid == null) {
                payid = 0;
            }
            if (payid == '') {
                payid = 0;
            }
            var balance = $("#<%= txtbalance.ClientID%>").val();

            if (balance == '') {
                balance = 0;
            }
            var release = $("#<%= txtbalance2.ClientID%>").val();

            if (release == '') {
                release = 0;
            }
            var totalbal = $("#<%= txttotalbal.ClientID%>").val();

            if (totalbal == '') {
                totalbal = 0;
            }
            var parm = document.getElementById('<%= bankselect.ClientID %>')
            var findbank = parm.options[parm.selectedIndex].text;
            if (findbank == '')
                findbank = '0';

            if (type == "4") {

                if ($('#ctl00_ContentPlaceHolder1_bankselect').val() == '0') {

                    $('#ErrorDive').html("<button data-dismiss='alert alert-error' class='close'>×</button> Select Bank Name  <strong>");
                    $('#ErrorDive').removeClass().addClass('alert alert-error');
                    $('#ErrorDive').show();
                    return;
                }
                else {

                    $('#ErrorDive').html("");
                    $('#ErrorDive').removeClass();
                    $('#ErrorDive').hide();
                }

            }

            if (type == "1") {

                if ($('#ctl00_ContentPlaceHolder1_txtbalance').val() == 0 && $('#ctl00_ContentPlaceHolder1_txtbalance2').val() == 0) {

                    $('#ErrorDive').html("<button data-dismiss='alert alert-error' class='close'>×</button> Please enter Amount !!  <strong>");
                    $('#ErrorDive').removeClass().addClass('alert alert-error');
                    $('#ErrorDive').show();
                    return;
                }
                else {

                    $('#ErrorDive').html("");
                    $('#ErrorDive').removeClass();
                    $('#ErrorDive').hide();
                }

            }

            if (findbank == '-- Select Bank --') {
                findbank = '';
            }
            $('#progressdiv').html('<img src="../images/progress_loadings.GIF" />');
            setTimeout(function FilterListEvoucher() {
                GetProductEvoucher(loginid, payid, balance, release, type, totalbal, findbank)
            }, 100);
            $('#grid').show();
        }
        function callPrint() {
            w = window.open("Print-Welcome?name=Payout Payment List", "", "location=0,status=1,scrollbars=1,width=1000,height=650");
            w.moveTo(0, 0);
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
        function CheckedAlll(chk) {
            for (i = 0; i < chk.length; i++) {
                if (chk[i].hasAttribute('disabled') == false) {
                    chk[i].checked = true;
                }
            }
        }
        //_______________________________________________ {Active]  Check Unchecked CheckBox _____________________________
        var noofselectedMember2 = 0;
        function GetSelectedMember() {
            $('#div4').html('<img src="../images/progress_loadings.GIF" />');
            var ts;
            var regno = '';
            var amount = '';
            //for (i = 0; i < document.Activate.check_list.length; i++) {
            //    if (document.Activate.check_list[i].checked == true) {
            //        regno += document.Activate.check_list[i].value + ",";
            //        amount += document.Activate.Amount[i].value + ",";
            //        noofselectedMember2 = noofselectedMember2 + 1;
            //        $('#div4').html('<img src="../img/progress_loadings.GIF" />');
            //    }
            //}
            $('#example > tbody  > tr').each(function (tr) {
                if ($("#chk" + tr + ":checked").length > 0) {
                    regno += $("#chk" + tr).val() + ",";
                    amount += $("#txtamt" + tr).val() + ",";
                    noofselectedMember2 = noofselectedMember2 + 1;
                }
                $('#div4').html('');

                });
            if (noofselectedMember2 <= 0) {
                alert('Please select atlease one user');
                return;
            }
            if (noofselectedMember2 > 0) {
                '<%Session["totalregnoP"] = "' + regno + '"; %>';
                '<%Session["totalamountP"] = "' + amount + '"; %>';
                $("#<%= Button1.ClientID%>").show();
                $("#<%= Button2.ClientID%>").show();
                $("#<%= btnpayment.ClientID%>").hide();
                SetSession(regno, amount);
            }
            else {
                $('#errorDiv').html("<button data-dismiss='alert' class='close'>×</button> You have select  <strong>" + noofselectedMember2 + "</strong> Members please select at least one member. !!");
                $('#errorDiv').removeClass().addClass("alert alert-info");
                $('#errorDiv').show();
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
            $('#div4').html('');
        }
        function view() {
            $('#div4').html('');
        }
       
    </script>
    <script>
        function Reset() {
            window.location = "PayoutPayment.aspx";
        }
    </script>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="Server">
    <div class="main-content">
          <div class="breadcrumbs">
            <ul>
                <li><a href="Default.aspx" title="">Dashboard</a></li>
                <li><a href="#" title="">Payment</a></li>                
            </ul>
        </div>
          <!--Filter Panel-->
          <div class="panel-content ng-scope">
            <div id="main-content">

                <div class="row" id="txtsearch">
                    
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
                                            <div id="errorDiv" runat="server" class="alert alert-error">
                                                <button data-dismiss="alert" class="close">×</button>
                                                <asp:Label ID="lblmsg" runat="server"></asp:Label>
                                            </div>
                                            <div id="ErrorDive"></div>
                                            <div class="widget-body">                   
                                                <div class="col-sm-12">
                                                    <div class="col-sm-2" style="padding-top:10px">Select</div>
                                                        <div class="col-sm-2">
                                                            <label class="radio">
                                                                <div class="radio" id="Div1">                                                    
                                                                        <input onclick="Free();" runat="server" id="Radio_free" type="radio" name="optionsRadios1" value="0" checked="" />
                                                                </div>
                                                                Single
                                                            </label>
                                                        </div>
                                                        <div class="col-sm-2">
                                                            <label class="radio">
                                                                <div class="radio" id="Div2">                                                    
                                                                        <input onclick="Sold();" runat="server" id="Radio_sold" type="radio" name="optionsRadios1" value="1" />
                                                                </div>
                                                                Balance Wise
                                                            </label>
                                                        </div>
                                                        <div class="col-sm-2">
                                                            <label class="radio">
                                                                <div class="radio" id="Div6">                                                    
                                                                        <input onclick="Pay();" runat="server" id="Radio2" type="radio" name="optionsRadios1" value="2" />
                                                                </div>
                                                                Cycle Wise
                                                            </label>
                                                        </div>
                                                        <div class="col-sm-2 hidden">
                                                            <label class="radio">
                                                                <div class="radio" id="bankdiv">                                                    
                                                                        <input onclick="bank();" runat="server" id="rdbbank" type="radio" name="optionsRadios1" value="4" />
                                                                </div>
                                                                Bank Wise
                                                            </label>
                                                        </div>
                                                        <div class="col-sm-2">
                                                            <label class="radio">
                                                                <div class="radio" id="Div5">                                                    
                                                                        <input onclick="All();" runat="server" id="Radio1" type="radio" name="optionsRadios1" value="3" />
                                                                </div>
                                                                Total Bal.
                                                            </label>
                                                        </div>
                                                      </div>
                                             </div>
                                         
                                            <div id="user" class="widget-body"  style="margin-top:60px">
                                                <div class="col-md-2">
                                                        <label class="control-label">User Name</label>
                                                </div>
                                                <div class="col-md-4">
                                                    <div class="control-group">
                                                        <div class="controls">
                                                            <input type="text" class="autosuggest1 span10  classic-search" runat="server" id="txtusename"
                                                                tabindex="1" />
                                                        </div>
                                                    </div>
                                                </div>
                                            </div>
                                            <div id="totalbal" class="widget-body"   style="margin-top:60px">
                                                <div class="col-md-2">
                                                    <label class="control-label">Total Balance&nbsp;>=</label>
                                                    </div>
                                                <div class="col-md-4">
                                                    <div class="control-group">
                                                        <div class="controls">
                                                            <input type="text" class="span8" runat="server" id="txttotalbal" tabindex="1" />
                                                        </div>
                                                    </div>
                                                </div>                                                
                                            </div>
                                            <div id="payout" class="widget-body"   style="margin-top:60px">
                                                <div class="col-md-2">
                                                        <label class="control-label">Cycle No</label>
                                                </div>
                                                <div class="col-md-4">
                                                    <div class="control-group">
                                                        <div class="controls">
                                                            <select data-placeholder="-- Select Company --" class="span8" runat="server" id="ddlpayout"
                                                                tabindex="-1">
                                                            </select>
                                                        </div>
                                                    </div>
                                                </div>                                                
                                            </div>
                                            <div id="bindbank" class="widget-body"   style="margin-top:60px">
                                                <div class="col-md-2">
                                                     <label class="control-label">Bank Name</label>
                                                </div>        
                                                <div class="col-md-4">
                                                        <div class="control-group">                                                        
                                                            <div class="controls">
                                                                <select data-placeholder="-- Select Bank --" class="span8" runat="server" id="bankselect"
                                                                    tabindex="-1">
                                                                </select>
                                                            </div>
                                                        </div>
                                                    </div>                                                
                                            </div>
                                            <div id="amount" class="widget-body"   style="margin-top:60px">
                                                <div class="col-md-2">
                                                    <label class="control-label">Balance Amount&nbsp;>=</label>
                                                </div>
                                                <div class="col-md-4">
                                                    <div class="control-group">
                                                        <div class="controls">
                                                            <input type="text" class="span8" runat="server" id="txtbalance" tabindex="1" />
                                                        </div>
                                                    </div>
                                                </div>
                                                <div class="col-md-2"   style="margin-top:30px">
                                                     <label class="control-label">Max. Release Amt.&nbsp;=</label>
                                                </div>
                                                <div class="col-md-4"   style="margin-top:30px">
                                                    <div id="amount2" class="control-group">
                                                        <div class="controls">
                                                            <input type="text" class="span8" runat="server" id="txtbalance2" tabindex="1" />
                                                        </div>
                                                    </div>
                                                </div>
                                            </div>
                                            <div class="widget-body">
                                                <div class="">
                                                    <div class="controls right">
                                                        <div class="controls right">
                                                            <div id="progressdiv">
                                                            </div>
                                                            <button type="button" id="btnlistvoucher" onclick="return FilterListEvoucher();"
                                                                class="btn btn-success">
                                                                <i class="icon-list"></i>Search</button>
                                                        </div>
                                                    </div>
                                                </div>
                                                <div>
                                                    <div id="Div3" class="control-group">
                                                        <div class="controls left">
                                                            Previous Payment Lot:&nbsp;<asp:LinkButton ID="LinkButton3" runat="server" OnClick="lnkshow_Click">Commit Payment</asp:LinkButton>;&nbsp;&nbsp;<asp:LinkButton
                                                                ID="LinkButton4" runat="server" OnClick="lnkshow_Click">Rollback Payment</asp:LinkButton>;&nbsp;&nbsp;<asp:LinkButton
                                                                    ID="LinkButton5" runat="server" OnClick="lnkshow_Click">Details</asp:LinkButton>
                                                        </div>
                                                    </div>
                                                </div>
                                            </div>
                                            <br clear="all">
                                        </div>
                                    </div>
                                </div>
                                <!-- END EVOUCHER DETAILS -->
                            </div>
                            <!-- END FORM-->
                            <!-- EVOUCHER LIST  -->
                            <div class="row" id="grid">
                                <div class="col-md-12">
                                    <div class="inbox-sec">
                                        <div class="row">
                                            <div class="col-sm-12">
                                                <div class="inbox-lists">
                                                    <div class="inbox-action mainheading">
                                                        <h4><i class="icon-money"></i>User List</h4>
                                                        <span class="tools">
                                                            <a href="javascript:;" class="icon-chevron-up"></a>
                                                        </span>
                                                    </div>
                                                    <div class="mesages-lists">

                                                        <div class="widget-body" style="overflow-x: scroll; overflow-y: hidden" id="printT">
                                            <form name="Activate" class="form-horizontal">
                                            <table class="table table-bordered table-hover" style="width: 100%" id="example">
                                                <thead>
                                                    <tr style="background-color: #F0F0F0">
                                                        <th style="width: 3%">
                                                            #
                                                        </th>
                                                        <th style="width: 10%">
                                                            Mobile No
                                                        </th>
                                                        <th style="width: 20%">
                                                            Name
                                                        </th>
                                                        <th style="width: 10%">
                                                            Pan No.
                                                        </th>
                                                        <th style="width: 10%">
                                                            Bank Name
                                                        </th>
                                                        <th style="width: 10%">
                                                            Account No.
                                                        </th>
                                                        <th style="width: 10%">
                                                            IFSC Code
                                                        </th>
                                                        <%-- <th style="width: 30%">
                                                            Address
                                                        </th>--%>
                                                        <th style="width: 10%">
                                                            Current Balance
                                                        </th>
                                                        <th class="hidden-phone" style="width: 10%">
                                                            Release Amt.
                                                        </th>
                                                        <th class="hidden-phone" style="width: 7%">
                                                            Select <input type="checkbox" id="selectall" checked/>
                                                        </th>
                                                    </tr>
                                                </thead>
                                                <tbody id="repMsg">
                                                </tbody>
                                            </table>
                                            </form>
                                            <div id="div4"></div>
                                            <button class="btn btn-primary" runat="server" type="button" id="btnpayment" onclick="GetSelectedMember();">
                                                <i class="icon-ok icon-white"></i>Proceed</button>
                                            <button class="btn btn-success" runat="server" type="button" id="Button1" onclick="view();"
                                                onserverclick="btnpayment_Click">
                                                <i class="icon-ok icon-white"></i>Confirm & Proceed</button>
                                            <button class="btn btn-danger" runat="server" type="button" id="Button2" onclick="Reset();">
                                                <i class="icon-ban-circle icon-white"></i>Cancel</button>
                                       </div>
                                                    </div>
                                                </div>
                                            </div>
                                         </div>
                                    </div>
                                </div>
                            </div>
                        </div>
                        <!-- END PAGE CONTAINER-->
                    </div>
                 </div>
              </div>
           </div>
    </div>
    
    <style>

        .controls.left {
    text-align: center !important;
    margin-left: 0px !important;
    clear: both;
        margin-top: 20px;
}.controls.right {
    margin-left: 0px;
    text-align: center !important;
    clear: both !important;
}
 label.control-labela {
    display: inline-table;
}
 .controlsa{   display: inline-table;}
 .controlsa label.radio {
    margin-right: 25px;
}
        table th {
        text-align:center !important;
        }
    </style>
    <script type="text/javascript" src="../assets/chosen-bootstrap/chosen/chosen.jquery.min.js"></script>
    <script type="text/javascript" src="../assets/uniform/jquery.uniform.min.js"></script>
    <script type="text/javascript" src="../assets/bootstrap-datepicker/js/bootstrap-datepicker.js"></script>
    <script type="text/javascript" src="../assets/bootstrap-daterangepicker/date.js"></script>
    <script type="text/javascript" src="../assets/bootstrap-daterangepicker/daterangepicker.js"></script>
    <script src="../js/scripts.js"></script>
</asp:Content>
