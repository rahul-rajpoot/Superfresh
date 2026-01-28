<%@ Page Title="" Language="C#" MasterPageFile="~/BOA/AdminMaster.master" AutoEventWireup="true" EnableEventValidation="false" CodeFile="PaymentRelease.aspx.cs" Inherits="BOA_ActivateM" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="Server">
    <script>
        var CurrencyCode = '<%= Session["A_CurrencyCode"] %>';
        var CurrencyRate = '<%= Session["A_CurrencyRate"] %>';
        var CurrencySymbol = '<%= Session["A_CurrencySymbol"] %>';
        var ADID = '<%= Session["ADID"] %>';
        //---------------- Get data-------------------//
        jQuery(document).ready(function () {
            
        });

        // bankbind
        function Getddlbank() {

            $.ajax({
                type: "POST",
                url: "PayoutPayment.asmx/Getddlcombank",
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
    </script>
    <script>


        function Reset() {
            window.location = "PayoutPayment.aspx";
        }

        function back() {
            window.location = "PayoutPayment.aspx";
        }
    </script>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="Server">
    <div class="main-content">
        <div class="breadcrumbs">
            <ul>
                <li><a href="Default.aspx" title="">Dashboard</a></li>
                <li><a href="#" title="">Payment Release</a></li>                
            </ul>
        </div>
            
        <div class="panel-content ng-scope">
            <div id="main-content">
                <div class="row" id="txtsearch">                    
                    <div class="col-md-12">
                        <div class="inbox-sec">
                            <div class="row">
                                <div class="col-sm-12">
                                    <div class="inbox-lists">
                                        <div class="inbox-action mainheading">
                                            <h4><i class="icon-user"></i>Payment Form</h4>
                                            <span class="tools"><a href="javascript:;" class="icon-chevron-down"></a></span>
                                        </div>
                                    </div>                                    
                                    <div class="mesages-lists">
                                        <div id="errorDiv"></div>

                                        <div id="successDiv" runat="server" visible="false" class="alert alert-success">
                                            <button data-dismiss="alert" class="close">×</button>
                                            <asp:Label ID="lblSuccessText" runat="server" EnableViewState="false"></asp:Label>
                                        </div>

                                        <div id="Errordiv" runat="server" visible="false" class="alert alert-important">
                                            <button data-dismiss="alert" class="close">×</button>
                                                <asp:Label ID="lblerror" runat="server" EnableViewState="false"></asp:Label>
                                        </div>

                                        <div class="widget-body">
                                            <div action="#" class="form-horizontal">
                                                <div class="col-md-6">
                                                    <div class="control-group">
                                                        <label class="control-label">
                                                            No. Of Person</label>
                                                        <div class="controls input-icon">
                                                            <div class="input-append">
                                                                <asp:TextBox ID="txtnomember" runat="server" Enabled="false" CssClass="form-control"></asp:TextBox>
                                                            </div>
                                                        </div>
                                                    </div>
                                                    <div class="control-group">
                                                        <label class="control-label">
                                                            Net Payble (Rs.)</label>
                                                        <div class="controls">
                                                            <asp:TextBox ID="txtnetpayble" runat="server" Enabled="false" CssClass="form-control"></asp:TextBox>
                                                        </div>
                                                    </div>
                                                    <div class="control-group">
                                                        <label class="control-label">
                                                          </label>
                                                        <div class="controls">
                                                          
                                                        </div>
                                                    </div>
                                                </div>
                                                <div class="col-md-6">
                                                    <div class="control-group">
                                                        <label class="control-label">
                                                            Total Amount (Rs.)</label>
                                                        <div class="controls">
                                                            <asp:TextBox ID="txtamount" runat="server" Enabled="false" CssClass="form-control"></asp:TextBox>
                                                        </div>
                                                    </div>
                                                </div>
                                                <br clear="all">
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

        <div class="panel-content ng-scope">
            <div id="main-content">
                <div class="row" id="txtsearch">                    
                    <div class="col-md-12">
                        <div class="inbox-sec">


                        <div class="row">
                            <div class="col-md-12">
                            <div class="inbox-lists">
                            <div class="inbox-action mainheading">
                                <h4><i class="icon-user"></i>Payment Details</h4>
                                <span class="tools"><a href="javascript:;" class="icon-chevron-down"></a></span>
                            </div>
                        </div>                                    
                            <div class="mesages-lists">
                                <div class="widget-body">
                                    <div action="#" class="form-horizontal">
                                        <div class="col-md-6">
                                            <div id="divPaymentmode" class="control-group">
                                                <label class="control-label">Mode of Payment</label>
                                                <div class="controls">
                                                    <asp:DropDownList ID="ddlmode" runat="server" CssClass="form-control">
                                                        <asp:ListItem Value="0">--Select--</asp:ListItem>
                                                        <asp:ListItem Value="1">Cash</asp:ListItem>
                                                        <asp:ListItem Value="2">Bank Transfer</asp:ListItem>
                                                        <asp:ListItem Value="3">Cheque</asp:ListItem>
                                                        <asp:ListItem Value="4">Draft</asp:ListItem>
                                                    </asp:DropDownList>
                                                </div>
                                            </div>
                                            <div id="Refdetails" class="control-group">
                                                <label class="control-label">Bank Name</label>
                                                <div class="controls">
                                                    <asp:DropDownList ID="bankselect" runat="server" CssClass="form-control"></asp:DropDownList>
                                                </div>
                                            </div>
                                        </div>
                                        <div id="payments" class="col-md-6">
                                            <div class="control-group">
                                                <label class="control-label">Payment Date</label>
                                                <div class="controls">
                                                    <asp:TextBox ID="txtdate" type="Date" CssClass="m-ctrl-medium date-picker form-control" runat="server"></asp:TextBox>
                                                </div>
                                            </div>
                                        </div>
                                        
                                        <div class="col-md-12 text-center" style="padding-top:20px; margin-bottom:20px">
                                                
                                            <asp:Button ID="Button1" runat="server" CssClass="btn btn-success" Text="Confirm"
                                                OnClick="Button1_Click" />
                                            <button class="btn btn-danger" runat="server" type="button" id="Button2" onclick="Reset();">
                                                <i class="icon-ban-circle icon-white"></i>Back</button>
                                            <button class="btn btn-success" runat="server" type="button" id="Button3" visible="false" onclick="back();">
                                                <i class="icon-ban-circle icon-white"></i>LOT</button>
                                        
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
