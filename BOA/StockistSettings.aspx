<%@ Page Title="" Language="C#" MasterPageFile="~/BOA/AdminMaster.master" AutoEventWireup="true" CodeFile="StockistSettings.aspx.cs" Inherits="BOA_StockistSettings" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
    <link rel="stylesheet" type="text/css" href="../assets/gritter/css/jquery.gritter.css" />
    <link rel="stylesheet" type="text/css" href="../assets/uniform/css/uniform.default.css" />
    <link rel="stylesheet" type="text/css" href="../assets/chosen-bootstrap/chosen/chosen.css" />
    <link rel="stylesheet" type="text/css" href="../assets/bootstrap-daterangepicker/daterangepicker.css" />
    <link rel="stylesheet" href="../assets/data-tables/DT_bootstrap.css" />

    <script>
        //________________________________________________Document Ready _________________________________
        var CurrencyCode = '<%= Session["A_CurrencyCode"] %>';
        var CurrencyRate = '<%= Session["A_CurrencyRate"] %>';
        var CurrencySymbol = '<%= Session["A_CurrencySymbol"] %>';

        jQuery(document).ready(function () {
            GetEVoucher('0', '0');
        });

        //_______________________________________________Get All E- Voucher List _________________________________________

        function GetEVoucher(setid, kid) {
            $.ajax({
                type: "POST",
                url: "getData.asmx/GetStockistSettings",
                data: "{stid:'" + setid + "', kid : '" + kid + "'}",
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                success: BindListVoucher,
                error: function (xhr, status, error) {
                    alert(xhr.statusText);
                }
            });
        }
        function BindListVoucher(msg) {
            var table = '';
            var jsonData = msg.d;
            for (var iCount = 0; iCount < jsonData.length; iCount++) {
                var row = '<tr>';

                row += '<td>' + (iCount + 1) + '</td>';
                row += '<td>' + jsonData[iCount].GroupName + '</td>';
                row += '<td style="text-align:right" >' + jsonData[iCount].ProDiscountPer + '</td>';
                row += '<td >' + jsonData[iCount].kitCode + '</td>';
                row += '<td style="text-align:right">' + jsonData[iCount].PackDiscount + '</td>';
                row += '<td><a href="#!" onclick="return Edit(' + jsonData[iCount].KUG + ');" style="text-decoration:none;"><i class="icon-pencil"></i><span class="hidden-phone">Edit</span> </a></td>';
                row += '</tr>';
                table += row;
            }

            $('#repMsg').html(table);
            $('#example').dataTable().val(table);
            $('#DisableDiv').html("");
            $('#progressicon_text').html("");
        }
        var Kid = '0';

        function Edit(kid) {
            Kid = kid;
            $('#detailsDiv').removeClass('hidden');
            $('html, body').animate({ scrollTop: 0 }, '0.2');
            $('#<%=txtUserGroup.ClientID%>').val('sssssss');
            $('#<%=txtRepDisc.ClientID%>').val('RD');
            $('#<%=txtPackage.ClientID%>').val('P');
            $('#<%=txtPackageDisc.ClientID%>').val('PD');
            $.ajax({
                type: "POST",
                url: "getData.asmx/GetStockistSettingsByID",
                data: "{kug:'" + kid + "'}",
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                success: BindProductTextBox,
                error: function (xhr, status, error) {
            
                }

            });
        }

        function BindProductTextBox(productResult) {

            $("#btSubmit").show();
            $('#errorDiv').hide();
            var jsonData = productResult.d;

            $("#<%=txtPackage.ClientID%>").val(jsonData[0].kitCode);
            $("#<%=txtUserGroup.ClientID %>").val(jsonData[0].GroupName);
            $("#<%=txtRepDisc.ClientID %>").val(jsonData[0].ProDiscountPer);
            $("#<%=txtPackageDisc.ClientID %>").val(jsonData[0].PackDiscount);
        }

        function UpdateUserGroup() {
            var errortext = '';

            
            var GroupDisc = $("#<%=txtRepDisc.ClientID %>").val();
            var kitDisc = $("#<%=txtPackageDisc.ClientID %>").val();
            $.ajax({
                type: "POST",
                url: "getData.asmx/UpdateStockistSettingsByID",
                data: "{kug:'" + Kid + "',repDisc:'" + GroupDisc + "',Disc:'" + kitDisc +"'}",
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                success: showResult,
                error: function (xhr, status, error) {
                    alert(error);
                }
            });

        }
        function showResult(productResult) {

            $("#btSubmit").show();
            $('#errorDiv').show();
            var jsonData = productResult.d;
            if (productResult.d==0) {
                $('html, body').animate({ scrollTop: 0 }, '0.2');
                $('#errorDiv').html("Discount rate updated successfuly");
                $('#errorDiv').removeClass().addClass("<button data-dismiss='alert' class='close'>×</button> alert alert-success");
                $('#errorDiv').show();
            }
            if (productResult.d==1) {
                $('html, body').animate({ scrollTop: 0 }, '0.2');
                $('#errorDiv').html("Discount rate not updated");
                $('#errorDiv').removeClass().addClass("<button data-dismiss='alert' class='close'>×</button> alert alert-warning");
                $('#errorDiv').show();
            }
        }
         function callPrint() {
                 w = window.open("printwelcome.htm?name=Requested Payout", "", "location=0,status=1,scrollbars=1,width=1000,height=650");
                 w.moveTo(0, 0);
             }


        </script>

</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">
    <div class="main-content">
        <div class="breadcrumbs">
            <ul>
              <li><a href="Default.aspx" title="">Dashboard</a></li>
                <li><a href="#" title="">Settings</a></li>
              <li><a href="#" title="">Stockist Settings</a></li>
            </ul>
        </div>
        <div class="heading-sec">
            <div class="row">
                <div class="col-md-4 column">
                    <div class="heading-profile">
                        <h2>Stockist Settings</h2>
                    </div>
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

            <div id="detailsDiv" class="hidden">
                <div class="row">
                    <div class="col-md-12">
                            <div class="inbox-sec">
                                    <div class="row">
                                        <div class="col-sm-12">
                                            <div class="inbox-lists">
                                                <div id="errorDiv"></div>

                                                <div class="inbox-action mainheading">
                                                    <h4><i class="icon-money"></i>Details</h4>
                                                    <span class="tools">
                                                        <a href="javascript:;" class="icon-chevron-up"></a>
                                                    </span>
                                                </div>

                                                <div class="mesages-lists">
                                                    <div id="searchDir" class="stepsForm sf-theme-red">
                                                        <div class="row">
                                                            <div class="col-md-6">
                                                                <div class="control-group mb-15">
                                                                     <label class="control-label">User Group</label>
                                                                    <div class="controls input-icon">
                                                                        <input type="text" readonly="readonly" class="form-control" runat="server" id="txtUserGroup" />
                                                                    </div>
                                                                </div>
                                                            </div>
                                                            <div class="col-md-6">
                                                                 <div class="control-group mb-15">
                                                                     <label class="control-label">Repurchase Discount</label>
                                                                    <div class="controls input-icon">
                                                                        <input type="text" class="form-control" runat="server" id="txtRepDisc" />
                                                                    </div>
                                                                </div>
                                                            </div>
                                                        </div>
                                                        

                                                        <div class="row">
                                                            <div class="col-md-6">
                                                                <div class="control-group mb-15">
                                                                     <label class="control-label">Package</label>
                                                                    <div class="controls input-icon">
                                                                        <input type="text" readonly="readonly" class="form-control" runat="server" id="txtPackage" />
                                                                    </div>
                                                                </div>
                                                            </div>
                                                            <div class="col-md-6">
                                                                 <div class="control-group mb-15">
                                                                     <label class="control-label">Package Discount</label>
                                                                    <div class="controls input-icon">
                                                                        <input type="text" class="form-control" runat="server" id="txtPackageDisc" />
                                                                    </div>
                                                                </div>
                                                            </div>
                                                        </div>

                                                        <div class="row">
                                                            <div class="col-md-12">
                                                                <div class="control-group mb-15">
                                                                     <label class="control-label">&nbsp;</label>
                                                                    <div class="controls input-icon">
                                                                        <button type="button" id="btSubmit" onclick="return UpdateUserGroup();" class="btn btn-success">
                                                                    <i class="icon-ok icon-white"></i>Update</button>
                                                                    <button class="btn btn-danger" runat="server" id="btCancel">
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
                                </div>
                        </div>
                    </div>
            </div>
                   <div class="row">
                    <div class="col-md-12">
                            <div class="inbox-sec">
                                    <div class="row">
                                        <div class="col-sm-12">
                                        <div class="inbox-lists">
                                            <div class="inbox-action mainheading">
                                                <h4><i class="icon-money"></i>Settings</h4>
                                                <span class="tools">
                                                    <a href="javascript:;" class="icon-chevron-up"></a>
                                                </span>
                                            </div>

                                            <div class="mesages-lists">
                                                <div class="widget-body" id="printT">
                                                    <table class="table table-bordered table-hover" id="example">
                                                        <thead>
                                                            <tr style="background-color: #F0F0F0">
                                                                <th>#
                                                                </th>
                                                                <th class="hidden-phone">User Group
                                                                </th>
                                                                <th>Repurchase Dis.(%)
                                                                </th>
                                                                <th>Package
                                                                </th>
                                                                <th>Discount(<%= Session["A_CurrencySymbol"]%>)
                                                                </th>
                                                                <th>
                                                                    Option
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

