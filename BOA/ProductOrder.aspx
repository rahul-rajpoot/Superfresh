<%@ Page Title="" Language="C#" MasterPageFile="~/BOA/adminDynamic.master" AutoEventWireup="true" CodeFile="ProductOrder.aspx.cs" Inherits="BOA_ProductOrder" %>

<%--/* 
All Logic Created By Mr. Devendra Sir 
Developed By : Fida husain
Updated by :  ----
Date : 10 Nov 2014

*/--%>
<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
    <!-- PAGE SPECIFIC SCRIPTS -->
    <link rel="stylesheet" type="text/css" href="../assets/gritter/css/jquery.gritter.css" />
    <link rel="stylesheet" type="text/css" href="../assets/uniform/css/uniform.default.css" />
    <link rel="stylesheet" type="text/css" href="../assets/chosen-bootstrap/chosen/chosen.css" />
    <link rel="stylesheet" type="text/css" href="../assets/bootstrap-daterangepicker/daterangepicker.css" />
    <link rel="stylesheet" href="../assets/data-tables/DT_bootstrap.css" />
    <!--- PAGE SPECIFIC SCRIPTS ENDS -->

    <style>
        .DisplayNone
        {
            display: none;
        }
     
 
    </style>
  

    <script>
        var CurrencyCode = '<%= Session["A_CurrencyCode"] %>';
        var CurrencyRate = '<%= Session["A_CurrencyRate"] %>';
        var CurrencySymbol = '<%= Session["A_CurrencySymbol"] %>';
        //________________________________________________Document Ready _________________________________
      
        jQuery(document).ready(function () {

            ProductOrderList('', '', '', '', '', '', '', '', '', '', '','');

        });


        function ProductOrderList(regno, username, name, orderdate, orderno, paymentdate, paymode, totalamoun, paymentstatus, ordertype, orderstatus, invNo) {
            var NewRegno = '';
            var ordersearch = {};
            ordersearch.regno = NewRegno;
            ordersearch.username = username;
            ordersearch.name = name;
            ordersearch.orderdate_F = orderdate;
            ordersearch.orderno = orderno;
            ordersearch.paymentdate_F = paymentdate;
            ordersearch.paymode = paymode;
            ordersearch.totalamount_S = totalamoun;
            ordersearch.paymentstatus = paymentstatus;
            ordersearch.ordertype = ordertype;
            ordersearch.orderstatus = orderstatus;
            ordersearch.invNo = invNo; 
            $.ajax({
                type: "POST",
                url: "getdata.asmx/ProductOrder",
                data: "{orderparam:" + JSON.stringify(ordersearch) + "}",
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                success: OrderListSuccess,
                error: function (xhr, status, error) {
                    alert("error" + xhr);
                }

            });

        }

        function OrderListSuccess(OrderResult) {
            var Regno = "3";
            var table = '';
            var jsonData = OrderResult.d;

            for (var iCount = 0; iCount < jsonData.length; iCount++) {
             
                var row = '<tr>';
                row += '<td>' + (iCount + 1) + '</td>';
                row += '<td>' + jsonData[iCount].UserName + '</td>';
                  row += '<td>' + jsonData[iCount].OrderNo + '</td>' ;
                  
                 row += '<td><a  href="CheckStatus.aspx?orderno=' + jsonData[iCount].OrderNo + '"><span class="label label-' + jsonData[iCount].orderactiveclass + '">' + jsonData[iCount].orderstatus + '</span></a></td>'; 
                row += '<td>' + jsonData[iCount].OrderDate + '</td>';
                row += '<td> <a href="ProInvoice.aspx?id=' + jsonData[iCount].OrderNo + '" >' + jsonData[iCount].invNo + '</a></td>';
                row += '<td>' + jsonData[iCount].paymentmode + '</td>';
                row += '<td>' + (parseFloat(jsonData[iCount].totamt) * parseFloat(CurrencyRate)).toFixed(2) + '</td>';
                row += '<td>' + jsonData[iCount].productType + '</td>';
                row += '<td><a  href="CheckStatus.aspx?orderno=' + jsonData[iCount].OrderNo + '"><span class="label label-' + jsonData[iCount].activeclass + '">' + jsonData[iCount].paymentStatus + '</span></a></td>'; 
              
                row += '</tr>';
                table += row;
         
            }
           
            $('#RepMsg').html(table);
            $('#example').dataTable().val(table);
            $('#progressicon_text').html('');
            $('#progressicon_text_Name').html('');
            $('#selectProgreeImage').html('');
            $('#progressdiv').html('');
           
        }


        function GetMemberWise() {
            if ($("#<%=txtUserName.ClientID%>").val().length >= 0) {

                $('#progressicon_text').html('<img src="../assets/pre-loader/Textpreloader.GIF"   />');
                setTimeout(function GetMemberWise() { ProductOrderList('', $("#<%=txtUserName.ClientID%>").val(), '', '', '', '', '', '', '', '','','') }, 100);
            }
        }
        function GetName() {
            if ($("#<%=txtname.ClientID%>").val().length >= 0) {

                $('#progressicon_text_Name').html('<img src="../assets/pre-loader/Textpreloader.GIF"   />');

                setTimeout(function GetName() { ProductOrderList('', '', '', '', $("#<%=txtname.ClientID%>").val(), '', '', '', '', '', '','') }, 100); 
            }

        }

        function callPrint() {
            w = window.open("printwelcome.htm?name=Product Order List", "", "location=0,status=1,scrollbars=1,width=1000,height=650");
            w.moveTo(0, 0);
        }
    </script>

    <script>
    //, Name:'" + Name + "', OrderDate : '" + OrderDate + "',OrderNo:'" + OrderNo + "',PaymentDate:'" + PaymentDate + "',PaymentMode:'" + PaymentMode + "', TotalAmount:'" + TotalAmount + "', PaymentStatus : '" + PaymentStatus + "'


        //_______________________________________________ Username Search on (TextChang) _________________________________________

      
        //_______________________________________________ Name Search on (TextChang) _________________________________________
 


      



 
        function FilterListEvoucher() {
        
            var calender = $('#form-date-range').text();
            var name = $('#<%=txtname.ClientID%>').text();
            var newstatus = '';
            var status = '';
                status = $('#DdlStatus').val();

                                                    if (status == "0" || status == "1" || status === "2") {
                                                          status;
                                                    }
                                                    if (status == "P0" || status == "P1" || status === "P2") {
                                                        
                                                        var paystatus = '';
                                                        if (status == "P0") {

                                                            paystatus = 0;
                                                            newstatus = paystatus;
                                                        }
                                                        if (status == "P1") {
                                                            newstatus = paystatus;
                                                        }
                                                        if (status == "P2") {
                                                            newstatus = paystatus;
                                                        }
                                                    

                                                    }
            $('#progressdiv').html('<img src="../img/progress_loading.GIF" />');

           // $('#selectProgreeImage').html('<img src="../assets/pre-loader/Textpreloader.GIF"   />');
            setTimeout(function GetStatuswise() { ProductOrderList('', $("#<%=txtUserName.ClientID%>").val(), '', calender, $("#<%=txtname.ClientID%>").val(), '', '', '', paystatus, '', status,'') }, 100);


        } 




    </script>

      <script>
          function GetOrderType(order_type) {


              $('#progressdiv').html('<img src="../img/progress_loading.GIF" />');
              setTimeout(function GetOrderType() { ProductOrderList('', '', '', '', '', '', '', '', '', order_type, '','') }, 100);


          }
                                </script>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">
    <!-- BEGIN PAGE -->
 <div id="main-content">
        <!-- BEGIN PAGE CONTAINER-->
        <div class="container-fluid">
            <!-- BEGIN PAGE HEADER-->
            <div class="row-fluid">
                <div class="span12">
                    <!-- BEGIN THEME CUSTOMIZER
                   <div id="theme-change" class="hidden-phone">
                       <i class="icon-cogs"></i>
                        <span class="settings">
                            <span class="text">Theme:</span>
                            <span class="colors">
                                <span class="color-default" data-style="default"></span>
                                <span class="color-gray" data-style="gray"></span>
                                <span class="color-purple" data-style="purple"></span>
                                <span class="color-navy-blue" data-style="navy-blue"></span>
                            </span>
                        </span>
                   </div>-->
                    <!-- END THEME CUSTOMIZER-->
                    <h3 class="page-title">
                        Order List <small>order list</small>
                    </h3>
                    <ul class="breadcrumb">
                      
                          <li><a href="Default.aspx"><i class="icon-home"></i></a><span class="divider">&nbsp;</span><a href="#">Sales Report</a><span class="divider">&nbsp;</span><a href="ProductOrder.aspx">Order List</a><span class="divider-last">&nbsp;</span></li>
                           <li class="pull-right search-wrap">
                                <form class="hidden-phone" action="MemberSearch.aspx" method="get">
                                	<div class="search-input-area">
                                        <input  id="Quick_member_Serch" class="search-query" type="text" placeholder="Quick Member Search">
                                        <i class="icon-search"  id="btn_QuickMemberSearch" ></i>
                                    </div>
                                </form>
                            </li> 
                    </ul>
                </div>
            </div>
            <!-- END PAGE HEADER-->
            <!-- BEGIN PAGE CONTENT-->
            <!-- BEGIN FORM-->
            <%-- <form action="#"   class="form-horizontal">--%>
            <div class="form-horizontal">
                <!-- EVOUCHER DETAILS -->
                <div class="row-fluid">
                    <div class="span12">
                        <div class="widget">
                            <div class="widget-title">
                                <h4>
                                    <i class="icon-credit-card"></i>Search Order</h4>
                                <span class="tools"><a href="javascript:;" class="icon-chevron-down"></a></span>
                            </div>
                            <div id="errorDiv">
                            </div>
                            <div class="widget-body">
                               <div class="span6">
                               <div class="control-group">
                                        <label class="control-label">
                                            Order No</label>
                                        <div class="controls input-icon">
                                            <input type="text" id="txtname" class="span8" onkeyup="return GetName();" runat="server" />
                                            <span id="span_id_name" class="input-warning "><i id="progressicon_text_Name"></i></span>
                                        </div>
                                    </div>
                                    
                                </div>
                                <div class="span6">
                                    <div class="control-group">
                                        <label class="control-label">
                                           Select Date
                                        </label>
                                        <div class="controls">
                                            <div id="form-date-range" class="btn">
                                                <i class="icon-calendar"></i>&nbsp;<span></span> <b class="caret"></b>
                                            </div>
                                        </div>
                                    </div>
                                </div>
                            </div>
                            <div class="widget-body">
                                <div class="span6">
                                    <div class="control-group">
                                        <label class="control-label">
                                           User Name</label>
                                        <div class="controls input-icon">
                                            <input type="text" id="txtUserName" class="span8" onkeyup="return GetMemberWise();" runat="server" />
                                            <span id="span_id_fname" class="input-warning "><i id="progressicon_text"></i></span>
                                        </div>
                                    </div>
                                </div>
                                <div class="span6">
                                   <div class="control-group">
                                        <label class="control-label">
                                            Select Status
                                        </label>
                                        <div class="controls">
                                            <script>
                                                function GetStatuswise() {
                                                    var status = $('#DdlStatus').val();

                                                    if (status == "0" || status == "1" || status === "2") {
                                                       
                                                        $('#selectProgreeImage').html('<img src="../assets/pre-loader/Textpreloader.GIF"   />');
                                                        setTimeout(function GetStatuswise() { ProductOrderList('', '', '', '', '', '', '', '', '', '', status) }, 100);
                                                       
                                                      
                                                    }
                                                    if (status == "P0" || status == "P1" || status === "P2") {
                                                       
                                                        var paystatus = '';
                                                        if (status == "P0") {

                                                            paystatus = 0;
                                                           
                                                        }
                                                        if (status == "P1") {
                                                            paystatus = 1;
                                                        }
                                                        if (status == "P2") {
                                                            paystatus = 2;
                                                        }
                                                        $('#selectProgreeImage').html('<img src="../assets/pre-loader/Textpreloader.GIF"   />');
                                                        setTimeout(function GetStatuswise() { ProductOrderList('', '', '', '', '', '', '', '', paystatus, '', '') }, 100);

                                                    }
                                                }
                                            </script>
                                                <span id="span1" class="input-warning "><i id="selectProgreeImage"></i></span>
                                 <select data-placeholder="   Select Status    " id="DdlStatus" onchange="GetStatuswise();" class="chosen span8" tabindex="-1"  >
                                    <option value=""></option>
                                    <optgroup label="Order Status">
                                    <option value="1">Confirmed</option>
                                       <option value="0">Pending</option>
                                       <option value="2">Reject</option>
                                    </optgroup>
                                    <optgroup label="Payment Status">
                                       <option value="P1">Confirmed</option>
                                       <option value="P0">Pending</option>
                                       <option value="P2">Reject</option>
                                    </optgroup>
                               
                                    </select>
                                 
                                        </div>
                                    </div>
                                </div>
                            </div>
                            <div class="widget-body">
                                <div class="span6">
                                 
                                    <div class="control-group">
                                        <label class="control-label">
                                       Invoice No.</label>
                                        <div class="controls input-icon">
                                            <input type="text" id="txtInvoiceno" class="span8" onkeyup="return GetListInvoice();" runat="server" />
                                            <span id="span2" class="input-warning "><i id="I1"></i></span>
                                        </div>
                                    </div>
                                 
                                </div>
                                <div class="span6">
                              
                                <div class="control-group">
                                        <label class="control-label">
                                            Evoucher Type</label>
                                        <div class="controls">
                                            <label class="radio">
                                                <div class="radio" id="Div1">
                                                    <span class="checked">
                                                        <input onclick="GetOrderType('A');" runat="server" id="r_Autoship" type="radio" name="optionsRadios1" value="Free"  style="opacity: 0;"></span></div>
                                                Autoship
                                            </label>
                                            <label class="radio">
                                                <div class="radio" id="Div2">
                                                    <span class="checked">
                                                        <input onclick="GetOrderType('R');" runat="server" id="R_Repurchase" type="radio" name="optionsRadios1" value="Sold" style="opacity: 0;"></span></div>
                                                Repurchase
                                            </label>
                                               <label class="radio">
                                                <div class="radio" id="Div3">
                                                    <span class="checked">
                                                        <input onclick="GetOrderType('');" runat="server" id="R_All" type="radio" name="optionsRadios1" value="Sold" checked=""  style="opacity: 0;"></span></div>
                                              All
                                            </label>
                                                
                                        </div>
                                    </div>
                                </div>
                            </div>
                           
                            <div class="widget-body">
                                <div class="span6" align="right">
                                    <div class="control-group">
                                        <div class="controls right">
                                            <button type="button" id="btnlistvoucher" onclick="return FilterListEvoucher();" class="btn btn-inverse">
                                                <i class="icon-search"></i>Search Order</button>
                                        </div>
                                    </div>
                                </div>
                                <div id="progressdiv" class="span6">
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
            <div class="row-fluid">
                    <div class="span12">
                        <div class="widget">
                            <div class="widget-title">
                                <h4>
                                    <i class="icon-list-ol"></i>Order List
                                </h4>
                                <span class="tools"><a href="javascript:;" class="icon-download-alt element" data-original-title="Download" data-toggle="tooltip" data-placement="top"></a><a href="javascript:;" class="icon-print element" data-original-title="Print" onclick="callPrint();" data-toggle="tooltip" data-placement="top"></a><a href="javascript:;" class="icon-chevron-down"></a>
                                    <!--<a href="javascript:;" class="icon-remove"></a>-->
                                </span>
                            </div>
                            <div class="widget-body" id="printT">
                                
                                <div class="space15">
                                </div>
                                <table class="table table-striped table-hover table-bordered" id="example"> 
                                    <thead>
                                        <tr style="background-color: #F0F0F0">
                                           <th>
                                                #
                                            </th>
                                            <th>Username</th>
                                              <th>
                                             OrderNo
                                            </th>
                                                                <th>Order Status</th>
                                                <th >
                                                OrderDate
                                            </th>
                                          
                                            <th>
                                               Invoice 
                                            </th>
                                            <th>
                                             PaymentMode
                                            </th>
                                            <th>
                                            TotalAmount(<%= Session["A_CurrencySymbol"]%>)
                                            </th>
                                            <th>
                                            Type
                                            </th>
                        
                                             <th>
                                            PaymentStatus
                                            </th>
                                        </tr>
                                    </thead>
                                    <tbody id="RepMsg">
                                    </tbody>
                                </table>
                            </div>
                        </div>
                    </div>
                </div>
            <!-- END EVOUCHER LIST -->
            <!-- END PAGE CONTENT-->
        </div>
        <!-- END PAGE CONTAINER-->
         <script type="text/javascript" src="../assets/data-tables/jquery.dataTables.js"></script>
           <script type="text/javascript" src="../assets/chosen-bootstrap/chosen/chosen.jquery.min.js"></script>
    <script type="text/javascript" src="../assets/uniform/jquery.uniform.min.js"></script>
<%--        <script type="text/javascript" src="../assets/data-tables/jquery.dataTables.js"></script>--%>
    <script type="text/javascript" src="../assets/data-tables/DT_bootstrap.js"></script>
    <script type="text/javascript" src="../assets/bootstrap-datepicker/js/bootstrap-datepicker.js"></script>
    <script type="text/javascript" src="../assets/bootstrap-daterangepicker/date.js"></script>
    <script type="text/javascript" src="../assets/bootstrap-daterangepicker/daterangepicker.js"></script>
    <script src="../js/scripts.js"></script>
    </div>
    </span></span></span>



</asp:Content>

