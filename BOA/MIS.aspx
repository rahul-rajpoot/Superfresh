<%@ Page Title="" Language="C#" MasterPageFile="~/BOA/AdminMaster.master" AutoEventWireup="true" CodeFile="MIS.aspx.cs" Inherits="BOA_MIS" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="Server">
    <!-- PAGE SPECIFIC SCRIPTS -->
    <link href="../assets/fancybox/source/jquery.fancybox.css" rel="stylesheet" />
    <link rel="stylesheet" type="text/css" href="../assets/gritter/css/jquery.gritter.css" />
    <link rel="stylesheet" type="text/css" href="../assets/uniform/css/uniform.default.css" />
    <link rel="stylesheet" type="text/css" href="../assets/chosen-bootstrap/chosen/chosen.css" />
    <link rel="stylesheet" type="text/css" href="../assets/bootstrap-datepicker/css/datepicker.css" />
    <link rel="stylesheet" href="../assets/data-tables/DT_bootstrap.css" />
    <script type="text/javascript" src="../assets/bootstrap-datepicker/js/bootstrap-datepicker.js"></script>
    <script type="text/javascript" src="../assets/bootstrap-daterangepicker/date.js"></script>
    <script type="text/javascript" src="../assets/bootstrap-daterangepicker/daterangepicker.js"></script>
    <script type="text/javascript" src="../assets/bootstrap-timepicker/js/bootstrap-timepicker.js"></script>
    <script src="../Controler%20JS/voucher_status.js" type="text/javascript"></script>
    <script src="../assets/bootstrap-inputmask/bootstrap-inputmask.min.js" type="text/javascript"></script>
    <!--- PAGE SPECIFIC SCRIPTS ENDS -->
    <script>
        var CurrencyCode = '<%= Session["A_CurrencyCode"] %>';
        var CurrencyRate = '<%= Session["A_CurrencyRate"] %>';
        var CurrencySymbol = '<%= Session["A_CurrencySymbol"] %>';
        var type_value = 0;
        var ADID = '<%= Session["MaxReg"] %>';
        jQuery(document).ready(function () {
            getPendingdispatch(ADID);
        });

        function getPendingdispatch(loginid) {
            $.ajax({
                type: "POST",
                url: "../BOM/Getdata_member.asmx/getJoiningPackage",
                data: "{loginid:'" + loginid + "'}",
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
            
            for (var iCount = 0; iCount < jsonData.length; iCount++) {
                var row = '<tr>';
                    row += '<td>' + jsonData[iCount].ActBv + '</td>';
                    row += '<td><%=Session["A_CurrencySymbol"].ToString()%>' + jsonData[iCount].Activeclass + '</td>';
                row += '<td >' + jsonData[iCount].CashBack + '</td>';
                row += '<td >' + jsonData[iCount].states + '</td>';
                row += '</tr>';
                table += row;
            }
            $('#repMsg').html(table);
            $('#progressdiv').html("");
            //$('#example').dataTable().val(table);

            $('#repMsg1').html(table);
            //$('#example1').dataTable().val(table);
        }

    </script>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="Server">
<div class="main-content">
    
     <div class="breadcrumbs">
            <ul>
                <li><a href="Default.aspx" title="">Home</a></li>
                <li><a href="#" title="">Reports</a></li>
                <li><a href="#" title="">MIS</a></li>
            </ul>
        </div>

     <div class="heading-sec">
    <div class="row">
      <div class="col-md-4 column">
        <div class="heading-profile">
            <h2>MIS Report</h2>
        </div>
      </div>      
    </div>
  </div>  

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
                                        <div class="row">
                                            <div class="col-md-6">
                                                <i class="fa fa-list"></i> MIS Report
                                             </div>
                                            <div class="col-md-3 text-right">
                                               <i class="fa fa-calendar"></i> Date: <asp:Label ID="lblDate" runat="server"></asp:Label>
                                            </div>
                                        </div>
                                    </div>

                                    <div class="mesages-lists" style="padding-left:20px;">
                                        <div class="row" style="margin-bottom:20px; margin-top:25px">
                                            <div class="col-md-6">
                                                Total Joining
                                             </div>
                                            <div class="col-md-3 text-right">
                                                <asp:Label ID="lblJoining" runat="server" Text="0"></asp:Label>
                                            </div>
                                        </div>
                                        <div class="row"  style="margin-bottom:20px">
                                            <div class="col-md-6">
                                                Total Active Members
                                             </div>
                                            <div class="col-md-3 text-right">
                                                <asp:Label ID="lblActive" runat="server" Text="0"></asp:Label>
                                            </div>
                                        </div>
                                        <div class="row"  style="margin-bottom:20px">
                                            <div class="col-md-6">
                                                Total Not Active Members
                                             </div>
                                            <div class="col-md-3 text-right">
                                                <asp:Label ID="lblNotActive" Text="0" runat="server"></asp:Label>
                                            </div>
                                        </div>
                                        <div class="row"  style="margin-bottom:20px">
                                            <div class="col-md-6">
                                                Amount Collected
                                             </div>
                                            <div class="col-md-3 text-right">
                                                <%=Session["A_CurrencySymbol"].ToString() %> <asp:Label ID="lblCollection" Text="0.00" runat="server"></asp:Label>
                                            </div>
                                        </div>
                                        <div class="row"  style="margin-bottom:20px">
                                            <div class="col-md-6">
                                                Amount Distributed
                                             </div>
                                            <div class="col-md-3 text-right">
                                               <%=Session["A_CurrencySymbol"].ToString() %> <asp:Label ID="lblDistributed" Text="0.00" runat="server"></asp:Label>
                                            </div>
                                        </div>
                                        <div class="row"  style="margin-bottom:20px">
                                            <div class="col-md-6">
                                                Saved Amount
                                             </div>
                                            <div class="col-md-3 text-right">
                                               <%=Session["A_CurrencySymbol"].ToString() %> <asp:Label ID="lblSavedAmount" Text="0.00" runat="server"></asp:Label>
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
