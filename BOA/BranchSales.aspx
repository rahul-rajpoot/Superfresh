<%@ Page Title="" Language="C#" MasterPageFile="~/BOA/AdminMaster.master" AutoEventWireup="true" CodeFile="BranchSales.aspx.cs" Inherits="BOA_Brand" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="Server">
    <script type="text/javascript" src="http://ajax.googleapis.com/ajax/libs/jqueryui/1.8.1/jquery-ui.min.js"></script>
    <link rel="stylesheet" type="text/css" href="../assets/bootstrap-daterangepicker/daterangepicker.css" />
    <link rel="stylesheet" type="text/css" href="../assets/bootstrap-datepicker/css/datepicker.css" />
    <script>
        $(function () {
            $("#ctl00_ContentPlaceHolder1_datepicker").datepicker();
        });
    </script>
    <script>
        $(function () {
            $("#ctl00_ContentPlaceHolder1_datepicker1").datepicker();
        });
    </script>
    <script>
        function filter() {
            var calender = $('#ctl00_ContentPlaceHolder1_datepicker').val();
            var calender1 = $('#ctl00_ContentPlaceHolder1_datepicker1').val();
            //if (calender == '' || calender1 == '') {
            //    $('html, body').animate({ scrollTop: 0 }, '0.2');
            //    $('#errorDiv').show();
            //    $('#errorDiv').removeClass().addClass('alert alert-danger ');
            //    $('#errorDiv').html("<button data-dismiss='alert' class='close'>×</button> <strong>Required, </strong>Please select date.!");
            //    return;
            //}
            GetProduct(calender, calender1)
        }
    </script>
    <script>

        //________________________ Document Ready
        $(document).ready(function () {

            GetProduct(val1, val2);

        });

        //____________________   Bind Product Details ____________________
        function GetProduct(val1, val2) {
            var _ProductParam = 0;
            //      _ProductParam.Productid = '0';
            $.ajax({
                type: "POST",
                url: "getSellerData.asmx/BranchSalesReport",
                data: "{fromdate:'" + val1 + "',todate:'" + val2 + "'}",
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                success: BindProductList,
                error: function (xhr, status, error) {
                    $('html, body').animate({ scrollTop: 0 }, '0.2');
                    $('#errorDiv').show();
                    $('#errorDiv').removeClass().addClass('alert alert-danger ');
                    $('#errorDiv').html("<button data-dismiss='alert' class='close'>×</button> <strong>Error, </strong>There are some technical error. Please Try Again.");
                }

            });
        }
        ////   brandid brandname active description images
        function BindProductList(result) {
            var table = '';
            var Totalamount = 0;
            var jsonData = result.d;
            for (var iCount = 0; iCount < jsonData.length; iCount++) {
                var row = '<tr>';
                row += '<td>' + (iCount + 1) + '</td>';
                row += '<td>' + jsonData[iCount].categoryname + '</td>';
                row += '<td>' + parseFloat(jsonData[iCount].brandname).toFixed(2) + '</td>';

                row += '</tr>';
                table += row;
                //Totalamount += parseFloat(jsonData[iCount].brandname).toFixed(2);// + parseFloat(jsonData[iCount].brandname).toFixed(2);

                Totalamount = parseInt(Totalamount) + parseInt(jsonData[iCount].brandname);
            }

            $("#lbltotalamount").text(parseFloat(Totalamount).toFixed(2));
            $('#RepMsg').html(table);
            $('#example').dataTable().val(table);
        }

        //____________________ Enter only Numeric_______________________

        var specialKeys = new Array();
        specialKeys.push(8); //Backspace
        function IsNumeric(e) {
            var keyCode = e.which ? e.which : e.keyCode
            var ret = ((keyCode >= 48 && keyCode <= 57) || specialKeys.indexOf(keyCode) != -1);
            document.getElementById("span_id_ifsccode").style.display = ret ? "none" : "inline";
            return ret;
        }
        //_____________________ Reset Button _______

        function Reset() {
            window.location = "BranchSales.aspx";
        }
        //_______________________________________________ Print _________________________________________

        function callPrint() {
            w = window.open("printwelcome.htm?name=Product Category List", "", "location=0,status=1,scrollbars=1,width=1000,height=650");
            w.moveTo(0, 0);
        }

        function btn_add_onclick() {

        }
    </script>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="Server">
    <div class="main-content">
        <div class="breadcrumbs">
            <ul>
                <li><a href="Default.aspx" title="">Home</a></li>
                <li><a href="#" title="">Report</a></li>
                <li><a href="#" title="">Branch Sales</a></li>
            </ul>
        </div>
        <div class="heading-sec">
            <div class="row">
                <div class="col-md-4 column">
                    <div class="heading-profile">
                        <h2>Branch Sales</h2>
                        <span>Branch Sales Report</span>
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

        <div id="errorT" runat="server">
        </div>

        <div class="panel-content ng-scope">
            <div class="row">

                <div class="col-md-12">
                    <div class="inbox-sec">
                        <div class="row">

                            <div class="col-sm-12">
                                <div id="errorDiv">
                                </div>
                                <div class="inbox-lists">
                                    <div class="inbox-action mainheading">
                                        <h4><i class="fa fa-filter"></i>Filter</h4>
                                    </div>
                                    <div class="mesages-lists">
                                        <div id="searchDir" class="stepsForm sf-theme-red">
                                            <form class=" ng-pristine ng-valid" action="#">
                                                <div class="row">
                                                    <div class=" col-sm-4">
                                                        <label class="control-label">
                                                            From Date
                                                        </label>
                                                        <div class="form-group span6" style="margin-bottom: 5px;">
                                                            <input type="text" class="form-control" placeholder="Date From"
                                                                id="datepicker" runat="server" />
                                                        </div>
                                                    </div>
                                                    <div class=" col-sm-4">
                                                        <label class="control-label">
                                                            To Date
                                                        </label>
                                                        <div class="form-group span6" style="margin-bottom: 5px;">
                                                            <input type="text" class="form-control" placeholder="Date From"
                                                                id="datepicker1" runat="server" />
                                                        </div>
                                                    </div>
                                                    <div class=" col-sm-4" style="margin-top: 20px;">

                                                        <button class="btn btn-info" type="button" id="btn_update" onclick="javascrip:filter();" tabindex="10">
                                                            <i class="fa fa-filter"></i>Filter</button>
                                                    </div>
                                                </div>
                                            </form>
                                        </div>
                                    </div>
                                </div>
                                <!-- Inbox lists -->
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
                                        <div class="row">
                                            <div class="col-sm-6">

                                                <h4><i class="fa fa-list"></i>Branch Sales Report</h4>
                                            </div>
                                        </div>
                                    </div>

                                    <div class="mesages-lists">

                                        <div class="slimScrollDiv" style="position: relative; overflow: hidden; width: 100%;">
                                            <ul class="message-list message-list2" style="overflow: hidden; width: 100%;">
                                                <div class="row">
                                                </div>

                                                <div class="row">
                                                    <div class="col-sm-12">
                                                        <div class="table-d">
                                                            <div class="table-responsive">
                                                                <table id="example" class="table table-striped table-bordered" style="width: 100%">
                                                                    <thead>
                                                                        <tr role="row">
                                                                            <th># </th>
                                                                            <th style="text-align: center;">Branch Name  </th>
                                                                            <th style="">Total Sales</th>
                                                                        </tr>
                                                                    </thead>
                                                                    <tbody id="RepMsg">
                                                                    </tbody>

                                                                    <tfoot>
                                                                        <tr>
                                                                            <td colspan="2"><strong>Total Amount</strong></td>
                                                                            <td><strong>
                                                                                <label id="lbltotalamount">0.00</label></strong></td>
                                                                        </tr>
                                                                    </tfoot>
                                                                </table>
                                                            </div>
                                                        </div>
                                                    </div>
                                                </div>
                                            </ul>
                                        </div>
                                    </div>
                                </div>
                                <!-- Inbox lists -->
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>
    <script type="text/javascript" src="../assets/bootstrap-datepicker/js/bootstrap-datepicker.js"></script>
    <script type="text/javascript" src="../assets/bootstrap-daterangepicker/date.js"></script>
    <script type="text/javascript" src="../assets/bootstrap-daterangepicker/daterangepicker.js"></script>
</asp:Content>