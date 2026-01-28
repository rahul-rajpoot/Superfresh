<%@ Page Title="" Language="C#" MasterPageFile="~/BOA/AdminMaster.master" AutoEventWireup="true" CodeFile="Voucher_Status.aspx.cs" Inherits="BOA_Voucher_Status" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="Server">
    <script src="../Controler%20JS/voucher_status.js" type="text/javascript"></script>
     <script src="d_newdhr/js/jquery-2.1.3.js"></script>

    <script>

        //________________________________________________ Button Click [Get E-Coucher Details]  _________________________________

        function GetEvoucherDetails() {
            var errorText = '';
            var EvoucherNo = $("#<%=txt_evoucherno.ClientID%>").val();
            var EvoucherCode = $("#<%=txt_evouchercode.ClientID%>").val();
            if (EvoucherNo == "") {
                errorText += " * " + '<%=  MSG.Show("Valid_EvoucherNo") %>' + "<br>";
            }

            if (errorText != '') {
                $('#errorDiv').html(errorText);
                $('#errorDiv').addClass("alert alert-error");
                $('#errorDiv').show();
                return false;
            }
            else {
                $('#errorDiv').hide();
            }

            GetEvoucherDetails(EvoucherNo, EvoucherCode);


            //________________________________________________Get E-Voucher Details _________________________________


            function GetEvoucherDetails(Evoucher_No, Evoucher_Code) {
                $.ajax({
                    type: "POST",
                    url: "getData.asmx/EvoucherStatusCheck",
                    data: "{ Evoucher_No:'" + Evoucher_No + "' ,Evoucher_Code:'" + Evoucher_Code + "'   }",
                    contentType: "application/json; charset=utf-8",
                    dataType: "json",
                    success: BindEvoucherStatus,
                    error: function (xhr, status, error) {

                        $('#errorDiv').html("" + '<%=  MSG.Show("Technical_Error") %>' + "");
                        $('#errorDiv').addClass("alert alert-error");
                        $('#errorDiv').show();
                    }

                });
                }

                function BindEvoucherStatus(Result) {
                    $('#progressbar').html("");
                    FillData(Result);
                }



            //________________________________________________Bind Label  _________________________________

                function FillData(Result) {
                    var jsonData = Result.d;

                    var Susername = document.getElementById("lbl_suderid");
                    var Sname = document.getElementById("lbl_susername");
                    var Jusername = document.getElementById("lbl_juserid");
                    var Jname = document.getElementById("lbl_jusername");
                    var eno = document.getElementById("lbl_eno");
                    var ecode = document.getElementById("lbl_ecode");
                    var Genreatedon = document.getElementById("lbl_gendate");
                    var status = document.getElementById("lbl_status");
                    var soldon = document.getElementById("lbl_soldon");
                    var joindate = document.getElementById("lbl_joindate");
                    if (jsonData.length > 0) {

                        $('#errorDiv').hide();
                        for (var iCount = 0; iCount < jsonData.length; iCount++) {
                            Susername.innerHTML = (jsonData[0].Sold_UserID);
                            Sname.innerHTML = (jsonData[0].Sold_Username);
                            Jusername.innerHTML = (jsonData[0].Join_UsreID);
                            Jname.innerHTML = (jsonData[0].Join_Username);
                            eno.innerHTML = (jsonData[0].EvoucherNo);
                            ecode.innerHTML = (jsonData[0].EvoucherCode);
                            Genreatedon.innerHTML = (jsonData[0].GeneratedDate);
                            status.innerHTML = (jsonData[0].Status);
                            soldon.innerHTML = (jsonData[0].Sold_date);
                            joindate.innerHTML = (jsonData[0].Join_Date);


                        }
                    }
                    else {

                        Susername.innerHTML = "";
                        Sname.innerHTML = "";
                        Jusername.innerHTML = "";
                        Jname.innerHTML = "";
                        eno.innerHTML = "";
                        ecode.innerHTML = "";
                        Genreatedon.innerHTML = "";
                        status.innerHTML = "";
                        soldon.innerHTML = "";
                        joindate.innerHTML = "";
                        $('#errorDiv').html("" + '<%=  MSG.Show("No_Record") %>' + "");
                        $('#errorDiv').addClass("alert alert-error");
                        $('#errorDiv').show();
                        return false;
                    }

                }


            }

            //________________________________________________Bind Label  _________________________________

            function cancel() {
                var Susername = document.getElementById("lbl_suderid");
                var Sname = document.getElementById("lbl_susername");
                var Jusername = document.getElementById("lbl_juserid");
                var Jname = document.getElementById("lbl_jusername");
                var eno = document.getElementById("lbl_eno");
                var ecode = document.getElementById("lbl_ecode");
                var Genreatedon = document.getElementById("lbl_gendate");
                var status = document.getElementById("lbl_status");
                var soldon = document.getElementById("lbl_soldon");
                var joindate = document.getElementById("lbl_joindate");
                Susername.innerHTML = "";
                Sname.innerHTML = "";
                Jusername.innerHTML = "";
                Jname.innerHTML = "";
                eno.innerHTML = "";
                ecode.innerHTML = "";
                Genreatedon.innerHTML = "";
                status.innerHTML = "";
                soldon.innerHTML = "";
                joindate.innerHTML = "";

            }

            //________________________________________________Bind Label  _________________________________

            $(function () {

                $('#SearchBtn').click(function () {
                    var EvoucherNo = $("#<%=txt_evoucherno.ClientID%>").val();
                var EvoucherCode = $("#<%=txt_evouchercode.ClientID%>").val();
                if (EvoucherNo == '' || EvoucherCode == '') {
                    return false;
                }
                else {
                    $('#progressbar').append('<img src="../img/progress_loading.GIF" />');

                    setTimeout(function () { GetEvoucherDetails(EvoucherNo, EvoucherCode) }, 2000)
                    return true;
                }

            })

        });

        //________________________________________________ Check Epin  Availbility _________________________________


        function EpinValidate() {
            EcodeValidate();
            var epinnumber = document.getElementById('<%= txt_evoucherno.ClientID%>').value

            $.ajax({
                type: "POST",
                url: "getData.asmx/Epinvalidornot",
                data: "{ epinnumber:'" + epinnumber + "' }",
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                success: EpinnumberSuccess2,
                error: function (xhr, status, error) {
                    alert(error);
                }

            });
        }
        function EpinnumberSuccess2(Result) {

            var jsonData = Result.d;
            switch (Result.d) {
                case "true":
                    $('#div_border_Epin').removeClass().addClass("control-group success");
                    $('#span_id_Epin').removeClass().addClass("input-success tooltips");
                    $('#icon_id_Epin').removeClass().addClass("icon-ok");
                    return false;
                    break;
                case "false":
                    $('#div_border_Epin').removeClass().addClass("control-group error");
                    $('#span_id_Epin').removeClass().addClass("input-error tooltips");
                    $('#icon_id_Epin').removeClass().addClass("icon-exclamation-sign");
                    return false;
                    break;
            }

        }

        //________________________________________________ Check Evoucher Code    _________________________________


        function EcodeValidate() {

            var epinnumber = document.getElementById('<%= txt_evoucherno.ClientID%>').value
            var ecode = document.getElementById('<%= txt_evouchercode.ClientID%>').value

            $.ajax({
                type: "POST",
                url: "getData.asmx/Ecodevalidornot",
                data: "{ epinnumber:'" + epinnumber + "' , epincode:'" + ecode + "'  }",
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                success: EvouchercodeStatus,
                error: function (xhr, status, error) {
                    alert(error);
                }

            });
        }
        function EvouchercodeStatus(Result) {

            var jsonData = Result.d;
            switch (Result.d) {
                case "true":
                    $('#div_border_Epin2').removeClass().addClass("control-group success");
                    $('#span_id_Epin2').removeClass().addClass("input-success tooltips");
                    $('#icon_id_Epin2').removeClass().addClass("icon-ok");
                    return false;
                    break;
                case "false":
                    $('#div_border_Epin2').removeClass().addClass("control-group error");
                    $('#span_id_Epin2').removeClass().addClass("input-error tooltips");
                    $('#icon_id_Epin2').removeClass().addClass("icon-exclamation-sign");
                    return false;
                    break;
            }

        }


    </script>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="Server">
    <div class="main-content">
        <div class="breadcrumbs">
            <ul>
              <li><a href="Default.aspx" title="">Dashboard</a></li>
                <li><a href="#" title="">E-Pin Manager</a></li>
              <li><a href="#" title="">E-Pin Status</a></li>
            </ul>
        </div>
        <div class="heading-sec">
    <div class="row">
      <div class="col-md-4 column">
        <div class="heading-profile">
          <h2>E-Pin Status </h2>
          <span>Check status of E-Pin</span> </div>
      </div>
      <div class="col-md-8 column hidden">
                    <div class="top-bar-chart">
                        <div class="quick-report">
                            <div class="quick-report-infos">
                                <p>Total Business</p>
                                <h3><%= Session["A_CurrencySymbol"]%>
                                    <asp:Label ID="lblTotalAmount" runat="server" Text="XXXXX"></asp:Label></h3>
                            </div>
                            <span class="bar2">5,7,4,6,9,10,13,6,5,4,7,6,5,3</span>
                        </div>
                        <div class="quick-report">
                            <div class="quick-report-infos">
                                <p>Amount Distributed</p>
                                <h3><%= Session["A_CurrencySymbol"]%>
                                    <asp:Label ID="lblAmountDistributed" runat="server" Text="XXXXX"></asp:Label></h3>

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
            
	<div class="row">
		<div class="col-md-12" >
			<div class="inbox-sec">
				<div class="row">
					
					<div class="col-sm-12">
						<div class="inbox-lists">
                                <div class="inbox-action mainheading">
                                    <h4><i class="fa fa-money"></i> Check E-Pin Status</h4>
                                </div>
                                <div id="errorDiv"></div>
                                <div id="errorT" runat="server"></div>


                                <div class="mesages-lists">
                                    <div id="searchDir" class="stepsForm sf-theme-red">
                                    <div class="ng-pristine ng-valid">

                                        <div class="row">

                                            <div id="div_border_Epin">
                                                <div class="col-sm-2">
                                                <label class="label-d-height">E-Pin No.</label>
                                                </div>
                                                <div class="col-sm-6">
                                                    <input type="text" class="span10" id="txt_evoucherno" onkeyup="EpinValidate();" runat="server" data-mask="999999999999999" data-placement="right" data-original-title="Enter Epin number"></input>
                                                    <span id="span_id_Epin" data-original-title="please write a valid Epin">
                                                        <!--Tooltip-->
                                                        <i id="icon_id_Epin"></i>
                                                    </span>
                                                    </div>
                                                
                                            </div>

                                        </div>







                                        <div class="span6 hidden">
                                            <div id="div_border_Epin2" class="control-group">
                                                <label class="control-label">E-Pin Code</label>
                                                <div class="controls input-icon">
                                                    <input type="text" class="span10" id="txt_evouchercode" onkeyup="EcodeValidate();" runat="server" data-placement="right" data-original-title="Enter Epin Code"></input>
                                                    <span id="span_id_Epin2" data-original-title="please write a valid Epin">
                                                        <!--Tooltip-->
                                                        <i id="icon_id_Epin2"></i>
                                                    </span>
                                                </div>
                                            </div>

                                        </div>
                                  

                                        <p align="center" id="progressbar">
                                        </p>
                                        <div align="center" class="text-center textbuttondiv">


                                            <button class="btn btn-success" type="button" id="SearchBtn" onclick="GetEvoucherDetails()"><i class="icon-ok icon-white"></i>Submit</button>
                                            <button class="btn btn-danger" onclick="javascript:cancel();"><i class="icon-ban-circle icon-white"></i>Cancel</button>
                                        </div>
                                    </div>
                                </div>
                                    </div>
                            </div>

                        </div>
                    </div>
                </div>
                    <!-- END Enter Evoucher -->


                    <!-- Evoucher Status CONTENT -->
           	<div class="inbox-sec">
				<div class="row">
					
					<div class="col-sm-12">
						<div class="inbox-lists">


                                <div class="inbox-action mainheading">
                                    <h4><i class="fa fa-list"></i> E-Pin Details</h4>
                                </div>
                                <div class="mesages-lists">
                                    <div class="slimScrollDiv" style="position: relative; overflow: hidden; width: 100%;">
                                        <div class="rowa">
                            <div class="col-sm-12">
                            <div class="table-d">
                            <div class="table-responsive">
                                    <table class="table table-striped table-bordered table-advance table-hover">
                                        <thead>
                                            <tr>
                                                <th colspan="4">E-Pin Status</th>
                                            </tr>
                                        </thead>
                                        <tbody>
                                            <tr>
                                                <td width="15%">E<strong> Pin No.</strong></td>
                                                <td width="35%">
                                                    <label class="control-label" id="lbl_eno"></label>
                                                </td>
                                                <td width="15%"><strong>Status</strong></td>
                                                <td width="35%">
                                                    <label class="control-label" id="lbl_status"></label>
                                                </td>

                                                <label class="control-label" id="lbl_ecode" style="display: none"></label>
                                            </tr>
                                            <tr>
                                                <td width="15%"><strong>Generated On</strong></td>
                                                <td width="35%">
                                                    <label class="control-label" id="lbl_gendate"></label>
                                                </td>
                                                <td width="15%"></td>
                                                <td width="35%"></td>
                                            </tr>
                                        </tbody>
                                    </table>
                                    <br>
                                    <br>
                                    <table class="table table-striped table-bordered table-advance table-hover">
                                        <thead>
                                            <tr>
                                                <th colspan="4"><i class="icon-tag"></i>Allotted to E-Pin </th>
                                            </tr>
                                        </thead>
                                        <tbody>
                                            <tr>
                                                <td width="15%"><strong>User Name</strong></td>
                                                <td width="35%">
                                                    <label class="control-label" id="lbl_suderid"></label>
                                                </td>
                                                <td width="15%"><strong>User Name</strong></td>
                                                <td width="35%">
                                                    <label class="control-label" id="lbl_susername"></label>
                                                </td>
                                            </tr>
                                            <tr>
                                                <td width="15%"><strong>Allotted On</strong></td>
                                                <td colspan="3">
                                                    <label class="control-label" id="lbl_soldon"></label>
                                                </td>
                                            </tr>
                                        </tbody>
                                    </table>
                                    <br>
                                    <br>
                                    <table class="table table-striped table-bordered table-advance table-hover">
                                        <thead>
                                            <tr>
                                                <th colspan="4"><i class="icon-pushpin"></i>Joining Details </th>
                                            </tr>
                                        </thead>
                                        <tbody>
                                            <tr>
                                                <td width="15%"><strong>User Name</strong></td>
                                                <td width="35%">
                                                    <label class="control-label" id="lbl_juserid"></label>
                                                </td>
                                                <td width="15%"><strong>User Name</strong></td>
                                                <td width="35%">
                                                    <label class="control-label" id="lbl_jusername"></label>
                                                </td>
                                            </tr>
                                            <tr>
                                                <td width="15%"><strong>Joinind Date</strong></td>
                                                <td colspan="3">
                                                    <label class="control-label" id="lbl_joindate"></label>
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

