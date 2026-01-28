<%@ Page Title="" Language="C#" MasterPageFile="~/BOA/adminDynamic.master" AutoEventWireup="true"
    CodeFile="KYCStatuslist.aspx.cs" Inherits="BOA_KYCStatuslist" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="Server">
    <link rel="stylesheet" type="text/css" href="../assets/gritter/css/jquery.gritter.css" />
    <link rel="stylesheet" type="text/css" href="../assets/uniform/css/uniform.default.css" />
    <link rel="stylesheet" type="text/css" href="../assets/chosen-bootstrap/chosen/chosen.css" />
    <link rel="stylesheet" type="text/css" href="../assets/bootstrap-daterangepicker/daterangepicker.css" />
    <link rel="stylesheet" type="text/css" href="../assets/bootstrap-datepicker/css/datepicker.css" />
    <script type="text/javascript" src="../assets/bootstrap-datepicker/js/bootstrap-datepicker.js"></script>
    <script type="text/javascript" src="../assets/bootstrap-daterangepicker/date.js"></script>
    <script type="text/javascript" src="../assets/bootstrap-daterangepicker/daterangepicker.js"></script>
    <script type="text/javascript" src="../assets/bootstrap-timepicker/js/bootstrap-timepicker.js"></script>
    <script src="../Controler%20JS/voucher_status.js" type="text/javascript"></script>
    <script src="../assets/bootstrap-inputmask/bootstrap-inputmask.min.js" type="text/javascript"></script>
    <link href="http://ajax.googleapis.com/ajax/libs/jqueryui/1.8.1/themes/base/jquery-ui.css"
        rel="stylesheet" type="text/css" />
    <script type="text/javascript" src="http://ajax.googleapis.com/ajax/libs/jqueryui/1.8.1/jquery-ui.min.js"></script>
    <script>
        jQuery(document).ready(function () {
            // Searchuser();
            $('#progressdiv').fadeTo('slow', .6); //E6E6E6
            $('#progressdiv').html('<div   style="background-color:white;position: absolute;top:0;left:0;width: 100%;height:300%;z-index:100;-moz-opacity: 0.8;opacity:.80;filter: alpha(opacity=80);"><h3 style="background-color:#E6E6E6;position:fixed; top:50%; left:55%;">Downloading...</h3></div>');
           setTimeout(function FilterListEvoucher() { Searchuser() }, 100);

        });

        function Searchuser() {
            $.ajax({
                type: "POST",
                url: "Payoutreport.asmx/memberstatuslist",
                data: "{}",
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                success: BindProductEvoucher,
                error: function (xhr, status, error) {
                }
            });
        }

        function BindProductEvoucher(msg) {

            var table = '';
            var jsonData = msg.d;
            var slno = 1;
            for (var iCount = 0; iCount < jsonData.length; iCount++) {
                var row = '<tr>';
                row += '<td >' + (slno + iCount) + '</td>';
                row += '<td>' + jsonData[iCount].Loginid + '</td>';
                row += '<td>' + jsonData[iCount].fullName + '</td>';
                row += '<td style="text-align:right;">' + jsonData[iCount].SLB + '</td>';
                row += '<td style="text-align:right;">' + jsonData[iCount].RLBusername + '</td>';
                row += '<td style="text-align:right;">' + jsonData[iCount].paidpv + '</td>';
                row += '<td style="text-align:right;">' + jsonData[iCount].payid + '</td>';
                row += '<td style="text-align:right;">' + jsonData[iCount].PCLB + '</td>';
                row += '<td style="text-align:right;">' + jsonData[iCount].pclbincome + '</td>';
                row += '<td style="text-align:right;">' + jsonData[iCount].PCLBusername + '</td>';
                row += '<td style="text-align:right;">' + jsonData[iCount].qualifiedSTATUS + '</td>';
                row += '<td style="text-align:right;">' + jsonData[iCount].RLB + '</td>';
                row += '</tr>';
                table += row;
            }
            $('#repMsg').html(table);

            $('#progressdiv').html('');


            tableToExcel('example', 'KYC Status', 'KYC Status List');

        }
        function redirect() {

            window.location = "KYCForm1.aspx";
        }
        function callPrint() {
            w = window.open("printwelcome.htm?name=KYC Documents Details", "", "location=0,status=1,scrollbars=1,width=1000,height=650");
            w.moveTo(0, 0);
        }
    </script>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="Server">
    <!-- BEGIN PAGE -->
    <div id="main-content">
        <!-- BEGIN PAGE CONTAINER-->
        <div class="container-fluid">
            <!-- BEGIN PAGE HEADER-->
            <div class="row-fluid">
            </div>
            <div id="progressdiv" class="span6">
            </div>
            <div class="row-fluid" id="grid">
                <div class="span12">
                    <div class="widget">
                        <div class="widget-title">
                            <h4 class="span3">
                                <i class="icon-list-ol"></i>Member Status List
                            </h4>
                            <span class="span6" style="padding-top: 7px"><a href="KYCForm1.aspx" class="btn btn-success">
                                Back</a></span> <span class="tools"><a href="#" onclick="tableToExcel('example', 'KYC STATUS LIST' , 'TABLE HEADER ALL LIST')"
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
                                        <th style="width: 5%">
                                            #
                                        </th>
                                        <th style="width: 10%">
                                            Username
                                        </th>
                                        <th style="width: 20%">
                                            Name
                                        </th>
                                        <th style="width: 10%">
                                            Mobile No
                                        </th>
                                        <th style="width: 10%">
                                            E-mail Id
                                        </th>
                                        <th style="width: 10%">
                                            Pan No.
                                        </th>
                                        <th style="width: 10%">
                                            Pan Status
                                        </th>
                                        <th style="width: 10%">
                                            Account Details Status
                                        </th>
                                        <th style="width: 10%">
                                            Id Proof Status
                                        </th>
                                        <th style="width: 10%">
                                            Address Status
                                        </th>
                                        <th style="width: 10%">
                                            KYC Status
                                        </th>
                                        <th style="width: 10%">
                                            Payout Eligible Status
                                        </th>
                                    </tr>
                                </thead>
                                <tbody id="repMsg">
                                </tbody>
                            </table>
                            </form>
                        </div>
                             <asp:Label ID="lblmsg" runat="server"></asp:Label>
                        <asp:GridView ID="GridStateDetail" Visible="false" runat="server" ForeColor="#404040" GridLines="Horizontal" AllowPaging="True" AutoGenerateColumns="False" PageSize="100000" Width="100%" EmptyDataText="No Plot Found With Selected Parameteres" HorizontalAlign="Left" CellPadding="4" CellSpacing="2">
                                    <RowStyle CssClass="grdOdd"></RowStyle>
                                    <Columns>
                                        <asp:TemplateField HeaderText="#">
                                            <ItemTemplate>
                                                <asp:Label ID="Label1" runat="server" Text="<%# Container.DataItemIndex+1 %>"></asp:Label>
                                            </ItemTemplate>
                                        </asp:TemplateField>
                                       
                                        <asp:BoundField DataField="loginid" HeaderText=" Username"></asp:BoundField>
                                        <asp:BoundField DataField="fullname" HeaderText="Name"></asp:BoundField>
                                        <asp:BoundField DataField="mobile" HeaderText=" Mobile No"></asp:BoundField>
                                        <asp:BoundField DataField="emailid" HeaderText="E-mail Id" DataFormatString="{0:f}"></asp:BoundField>
                                        <asp:BoundField DataField="mempan" HeaderText=" Pan No." DataFormatString="{0:f}"></asp:BoundField>
                                        <asp:BoundField DataField="pancardstatus" HeaderText="Pan Status"></asp:BoundField>
                                        <asp:BoundField DataField="account_details_status" HeaderText="Account Details Status"></asp:BoundField>
                                        <asp:BoundField DataField="identity_status" HeaderText="Id Proof Status"  ></asp:BoundField>
                                        <asp:BoundField DataField="Address_status" HeaderText=" Address Status"></asp:BoundField>
                                        <asp:BoundField DataField="kyc_form_status" HeaderText="KYC Status" DataFormatString="{0:f}"></asp:BoundField>
                                        <asp:BoundField DataField="Payout_eligible" HeaderText="Payout Eligible Status" DataFormatString="{0:f}"></asp:BoundField>
                                       
                                      
                                    
                                     
                                    </Columns>
                                    <FooterStyle CssClass="grdFooter"></FooterStyle>
                                    <PagerSettings FirstPageText="First" LastPageText="Last" Mode="NumericFirstLast" NextPageText="Next" Position="TopAndBottom" PreviousPageText="Previouse" />
                                    <PagerStyle HorizontalAlign="Right" CssClass="grdPaging" ForeColor="DarkViolet"></PagerStyle>
                                    <HeaderStyle Wrap="false" CssClass="grdHeader"></HeaderStyle>
                                    <AlternatingRowStyle CssClass="grdEven"></AlternatingRowStyle>
                                </asp:GridView>
                    </div>
                </div>
            </div>
        </div>
    </div>
</asp:Content>
