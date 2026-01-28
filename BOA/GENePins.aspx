<%@ Page Title="" Language="C#" MasterPageFile="~/BOA/AdminMaster.master" AutoEventWireup="true" CodeFile="GENePins.aspx.cs" Inherits="BOA_GENePins" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="Server">
    <script src="d_newdhr/js/jquery-2.1.3.js"></script>
    <script src="d_newdhr/js/bootstrap.min.js"></script>

    <script>
        //---------------- Get data-------------------//
        jQuery(document).ready(function () {
            EvoucherCountDetails();
            getFreeEpin('0');
        });

        //________________________________________________Evoucher Cout Details _________________________________


        function EvoucherCountDetails() {
            $.ajax({
                type: "POST",
                url: "getData.asmx/CountEvoucherDetails",
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                success: BuildLabel,
                error: function (xhr, status, error) {

                }

            });
        }
        function BuildLabel(msg) {
            $('#<%= lbl_totalevoucher.ClientID%>').html(msg.d.TotalGenerated);
            $('#<%= lbl_freeevoucher.ClientID%>').html(msg.d.Free);
            $('#<%= lbl_soldevoucher.ClientID%>').html(msg.d.Sold);
        }


        function getFreeEpin(s) {
            $.ajax({
                type: "POST",
                url: "getData.asmx/GetRawpin",
                //Pass the "Count" parameter, via JSON object.
                data: "{sePinID:'1', count:'" + s + "'}",
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                success: BuildTable,
                error: function (xhr, status, error) {
                    alert(xhr.statusText);
                }

            });
        }

        function BuildTable(msg) {
            var table = '';
            var jsonData = msg.d;
            for (var iCount = 1; iCount <= jsonData.length; iCount++) {
                var row = '<tr>';
                row += '<td>' + iCount.toString() + '</td>';
                row += '<td>' + jsonData[iCount - 1].epinNumber + '</td>';
                row += '<td>' + jsonData[iCount - 1].epinCode + '</td>';
                row += '<td class="hidden-phone">' + jsonData[iCount - 1].gDate + '</td>';
                row += '</tr>';

                table += row;
            }

            $('#repMsg').html(table);
            $('#example').dataTable().val(table);
        }
        //----------VALIDATE FORM AND CALL ADD STUDENT FUNCTION------
        function insertEpin() {
            var valid = true;
            var popupMessage = "";
            var noOfEpin = $("#<%=txtEpin.ClientID%>").val();
            if (noOfEpin == "") {
                popupMessage = "" + '<%=  MSG.Show("Generate_Epin") %>' + "";
                valid = false;
            }
            else { valid = true; }

            if (parseInt(noOfEpin) < "1" || parseInt(noOfEpin) > "100") {
                popupMessage = "" + '<%=  MSG.Show("Valid_EpinNo") %>' + "";
                valid = false;
            }
            else { valid = true; }

            if (valid == false) {
                $('#errorDiv').html(popupMessage);
                $('#errorDiv').addClass("alert alert-error");
                $('#errorDiv').show();
                return false;
            }
            else {
                $('#errorDiv').hide();
            }
            if (AddEpin()) {
                return true;
            }
            else {
                return false;
            }
            return true;
        }
        function AddEpin() {

            $("#btSubmit").attr("disabled", "disabled");
            var AnnText = $("#<%=txtEpin.ClientID%>").val();

            $.ajax({
                type: "POST",
                contentType: "application/json; charset=utf-8",
                url: "getData.asmx/AddEpin",
                data: "{ Quantity: '" + AnnText + "'}",
                dataType: "json",
                success: AnnSuccess,
                failure: AnnFailed
            });
            function AnnSuccess(insertResult) {
                var AnnID = insertResult.d;
                if (AnnID != "") {
                    getFreeEpin(AnnText);
                    EvoucherCountDetails();
                }
                else {
                    $('#errorDiv').html("" + '<%=  MSG.Show("Technical_Error") %>' + "");
                    $('#errorDiv').addClass("alert alert-error");
                    $('#errorDiv').show();
                    $("#btSubmit").removeAttr("disabled");
                    window.location.reload();
                }
                return true;
            }
            function AnnFailed(result) {
                popup("Error : " + result);
                $("#btSubmit").removeAttr("disabled");
                return false;
            }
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
                        <h2>Generate e-Pin</h2>
                        <span>Generate e-Pin</span>
                    </div>
                </div>
                    <div class="col-md-8 column">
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
       <div class="inbox-sec">
                   
                    <form action="#" class="form-horizontal">
                                    <div class="widget-d-title">
                                        <div class="col-sm-4">
                                            <h4 align="center">
                                                <i class="fa fa-book"></i>Total KYC-Pin Generated :
                                    <asp:Label ID="lbl_totalevoucher" runat="server" Text=""></asp:Label>
                                            </h4>
                                        </div>
                                        <div class="col-sm-4">
                                            <h4>
                                                <i class="fa fa-tint"></i>Transferred KYC-Pin :
                                    <asp:Label ID="lbl_soldevoucher" runat="server" Text=""></asp:Label>
                                            </h4>
                                        </div>
                                        <div class="col-sm-4">
                                            <h4>
                                                <i class="fa fa-check"></i>Available KYC-Pin :
                                    <asp:Label ID="lbl_freeevoucher" runat="server" Text=""></asp:Label>
                                            </h4>
                                        </div>
                        </div>
                        <!-- PAYMENT DETAILS -->



                   
			<div class="inbox-sec">
				<div class="row">
					
					<div class="col-sm-12">
						<div class="inbox-lists">


                        
                                    <div class="inbox-action mainheading">
                                        <h4>
                                            <i class="fa fa-credit-card"></i> Generate KYC-Pin</h4>
                                    </div>



                                    <div class="mesages-lists">
								<div id="searchDir" class="stepsForm sf-theme-red">
                                            <div id="errorDiv"></div>
                                            <div class="control-group">
                                                <div class="col-sm-3">
                                                <label class="label-d-height">
                                                    Enter No. Between 1 to 100</label></div>
                                                <div class="col-sm-4">
                                                    
                                                        <input type="text" class="span10 " id="txtEpin" runat="server" name="txtEpin" />

                                                         </div>
                                                <div class="col-sm-3">
                                                        <button class="btn btn-9  sky-skin  sml-btn " type="button" id="btSubmit" onclick="return insertEpin();">
                                                            <i class="icon-cogs"></i><span class="hidden-phone">&nbsp;Generate</span></button>
                                                   
                                                </div>
                                            </div>
                                        </div>
                                    </div>
                            
                            
                            
                                </div>
                            </div>
                        </div>
                        </div>
                        
                        
                        
                        
                        
                        
                        
                        
                        
                        <!-- END PAYMENT DETAILS -->
                    </form>
                    <!-- END FORM-->


           </div>
















               


                <div class="inbox-sec">
                    <!-- EVOUCHER LIST  -->
                    <div class="row">
					
					<div class="col-sm-12">
						<div class="inbox-lists">
                                <div class="inbox-action mainheading">
                                    <h4><i class="fa fa-list">KYC-Pin List</i></h4>
                                </div>
                                 <div class="mesages-lists">
                                 <div class="row">
                            <div class="col-sm-12">
                            <div class="table-d">
                            <div class="table-responsive">
                                    <table class="table table-bordered table-hover" id="example">
                                        <thead>
                                            <tr style="background-color: #F0F0F0">
                                                <th width="5%">#
                                                </th>
                                                <th width="32%">KYC-Pin Number
                                                </th>
                                                <th width="33%">KYC-Pin Code
                                                </th>
                                                <th width="30%" class="hidden-phone">Date
                                                </th>
                                            </tr>
                                        </thead>
                                        <tbody id="repMsg">
                                        </tbody>
                                    </table>
                            
                            </div>
                        </div>
                    </div> </div>
                        </div>
                    </div> </div>
                    <!-- END EVOUCHER LIST -->
                    <!-- END PAGE CONTENT-->
               




                    </div>
                    </div>
            </div>
        </div>


    </div>
</asp:Content>

