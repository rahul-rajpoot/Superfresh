<%@ Page Title="" Language="C#" MasterPageFile="~/BOM/newMaster.master" AutoEventWireup="true" CodeFile="RequestEvoucher.aspx.cs" Inherits="BOA_sellEpin" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
    <!--- PAGE SPECIFIC SCRIPTS ENDS -->
               <script>

            jQuery(document).ready(function () {
                document.getElementById('<%= btSubmit2.ClientID %>').disabled = false;
                getKit('0');
                GetRequestedEvoucher('','','');
               $("#Filter_box").addClass("DisplayNone");
                //GetBanks();
                   });

                   /*function GetBanks() {
                       $.ajax({
                    type: "POST",
                    url: "Getdata_member.asmx/GetBanks",
                    //Pass the "Count" parameter, via JSON object.
                    data: "",
                    contentType: "application/json; charset=utf-8",
                    dataType: "json",
                    success: BuildBankTable,
                    error: function (xhr, status, error) {
                        alert(xhr.statusText);
                    }

                });
                   }
                   

                    function BuildTable(msg) {
                var JoinCtr = 0;
                var RechargeCtr = 0;
                var table = '<option  value="0" >--Select Bank--</option>';
                var jsonData = msg.d;
                for (var iCount = 0; iCount < jsonData.length; iCount++) {
                    table += '<option value=' + jsonData[iCount].kitCode + '>' + jsonData[iCount].kitCode + '</option>';
                }
                
                   }
                   */
            function getKit(s) {
                $.ajax({
                    type: "POST",
                    url: "Getdata_member.asmx/GetKit",
                    //Pass the "Count" parameter, via JSON object.
                    data: "{kid:'" + s + "', kitType:'1'}",
                    contentType: "application/json; charset=utf-8",
                    dataType: "json",
                    success: BuildTable,
                    error: function (xhr, status, error) {
                        alert(xhr.statusText);
                    }

                });
            }
            function BuildTable(msg) {
                var JoinCtr = 0;
                var RechargeCtr = 0;
                var table = '<option  value="0" >--Select Package--</option>';
                var jsonData = msg.d;
                for (var iCount = 0; iCount < jsonData.length; iCount++) {
                    if (jsonData[iCount].kitType == '0' && JoinCtr == '0') {
                        JoinCtr = JoinCtr + 1;
                       //table += '<optgroup label="----Joining Package----" />'
                    }
                    if (jsonData[iCount].kitType == '1' && RechargeCtr == '0') {
                        RechargeCtr = RechargeCtr + 1;
                       table += '<optgroup label="----Upgrade Package----" />'
                    }
                    else {
                    }
                    table += '<option value=' + jsonData[iCount].kID + '>' + jsonData[iCount].kitCode + '</option>';
                }
                $('#sel1').html(table);
            }
            function getKitPrice() {
             
                $.ajax({
                    type: "POST",
                    url: "Getdata_member.asmx/GetKit",
                    //Pass the "Count" parameter, via JSON object.
                    data: "{kid:'" + $('#sel1').val() + "', kitType:'-1'}",
                    contentType: "application/json; charset=utf-8",
                    dataType: "json",
                    success: bindKitDetails,
                    error: function (xhr, status, error) {
                        alert(xhr.statusText);
                    }

                });
            }
            function bindKitDetails(msg) {
                var jsonData = msg.d;
                   $("#<%=txtPrice.ClientID%>").val(jsonData[0].kitPrice.toFixed(2));
                    $("#<%=lblDisc.ClientID%>").val(jsonData[0].discount.toFixed(2));
            }
            function calAmount() {

                var noEpin = $("#<%=txtNoOfEpin.ClientID%>").val(); 
                var price = $("#<%=txtPrice.ClientID%>").val();
                var disc = $("#<%=lblDisc.ClientID%>").val() * parseFloat(noEpin).toFixed(2);

                $("#<%=txtAmount.ClientID%>").val((parseFloat(noEpin) * parseFloat(price) - disc).toFixed(2));
            }
                                     
            function calprice() {
                if ($('#sel1').val() == 24) {
                    if ($("#<%=txtPrice.ClientID%>").val() < 5000) {
                        $('#errorDiv').html("Price will be more then or equal to 5000");
                        $('#errorDiv').addClass("alert alert-error");
                        $('#errorDiv').show
                        return false;
                    }
                    else {
                        $('#errorDiv').html("");
                        $('#errorDiv').removeClass("alert alert-error");
                        $('#errorDiv').hide();
                    }
                }
            }
                      
            function SellEpin() {
                var errorText = '';             
                var uKid = $("#sel1").val();
                var parm =   document.getElementById("sel1");
                var kitcode_selected = parm.options[parm.selectedIndex].value;
                var noOfEpin = $("#<%=txtNoOfEpin.ClientID%>").val();

                var payMode = $("#<%=selPayMode.ClientID%>").val();
                var payDate = $("#<%=txtDate.ClientID%>").val();
                var payNo = $("#<%=txtRef.ClientID%>").val();
                var payBank = $("#<%=txtBank.ClientID%>").val();
                var price = $("#<%=txtAmount.ClientID%>").val();
                var disc = $("#<%=lblDisc.ClientID%>").val() * noOfEpin;

                if (kitcode_selected <= 0) {
                    errorText += "<strong>*</Strong>" + '<%=  MSG.Show("Valid_KitCode") %>' + "<br>";
                }
                else {
                    $("#<%=hfKitCode.ClientID%>").val(uKid);
                }

                if (noOfEpin == "") {
                    errorText += "<Strong>* </Strong> " + '<%=  MSG.Show("Valid_Evoucher") %>' + "<br>";
                }
                if (payMode == "") {
                    errorText += "<Strong>* </Strong>" + '<%=  MSG.Show("Valid_PaymentMode") %>' + "<br>";
                }
                if (payDate == "") {
                    errorText += "<Strong>* </Strong> " + '<%=  MSG.Show("Valid_PaymentDate") %>' + "<br>";
                }
                if (payMode != "Cash") {
                    if (payNo == "") {
                        errorText += "<Strong>* </Strong>" + '<%=  MSG.Show("Valid_ReferrenceNo") %>' + "<br>";
                    }
                    if (payBank == "0") {
                        errorText += "<Strong>* </Strong>" + '<%=  MSG.Show("Valid_BankDetail") %>' + "<br>";
                    }
                }
                
                if (price == "") {
                    errorText += "" + '<%=  MSG.Show("Fill_price") %>' + "<br>";
                }
                
                if (errorText != '') {
                    $('html, body').animate({ scrollTop: 0 }, '0.2');
                    $('#errorDiv').html(errorText);
                    $('#errorDiv').addClass("alert alert-error");
                    $('#errorDiv').show();
                    return false;
                }
                else {
                    $('#errorDiv').hide();
                }
           
             //   ***************** Save Details In database
               
                var request = {};
                request.RefRegNo = '<%= Session["MaxReg"] %>';
                request.kid = kitcode_selected;
                request.SEQty = noOfEpin;
                request.paymode = payMode
                request.refNo = payNo;
                request.bankName = payBank;
                request.comment = "None";
                request.netAmount = price;
                request.disc = disc;
                $.ajax({
                    type: "POST",
                    url: "Getdata_member.asmx/RequestEvoucher",
                    data: "{request:" + JSON.stringify(request) + "}",  
                    contentType: "application/json; charset=utf-8",
                    dataType: "json",
                    success: showSuccess,
                    error: function (xhr, status, error) {
                        $('html, body').animate({ scrollTop: 0 }, '0.2');
                        $('#errorDiv').html("" + '<%=  MSG.Show("Technical_Error") %>' + "");
                        $('#errorDiv').addClass("<button data-dismiss='alert' class='close'>×</button> alert alert-success");
                        $('#errorDiv').show();
                    }

                });
            }
            function showSuccess(msg) {
                document.getElementById('<%= btSubmit2.ClientID %>').disabled = true; 
                $('html, body').animate({ scrollTop: 0 }, '0.2');
                $('#errorDiv').html("" + '<%=  MSG.Show("Request_Succress") %>' + "");
                $('#errorDiv').removeClass().addClass("<button data-dismiss='alert' class='close'>×</button> alert alert-success");
                $('#errorDiv').show();
                $("#Filter_box").removeClass("DisplayNone");
                $("#printT").removeClass("DisplayNone");
                GetRequestedEvoucher('','','');
            }

    </script>

    <script>
 
    function GetRequestedEvoucher(datefrom, dateto, regno) {

        $.ajax({
            type: "POST",
            url: "Getdata_member.asmx/RequestedEvoucher",
                   data: "{ Datefrom:'" + datefrom + "', Dateto : '" + dateto + "' , regno : '" + '<%= Session["MaxReg"] %>' + "', mtype:'' }",
            contentType: "application/json; charset=utf-8",
            dataType: "json",
            success: BindRequestedEvoucher,
            error: function (xhr, status, error) {
                //alert(xhr.statusText);
            }

        });
    }
    function BindRequestedEvoucher(msg) {
       
        $("#Filter_box").removeClass("DisplayNone");
//        $("#printT").removeClass("DisplayNone");
        var table = '';
        var jsonData = msg.d;

        for (var iCount = 0; iCount < jsonData.length; iCount++) {
            var row = '<tr>';
            row += '<td>' + (iCount + 1) + '</td>';
            row += '<td>' + jsonData[iCount].RequestedCode + ' </td>';
            row += '<td  class="hidden-phone" > ' + jsonData[iCount].Username + '</td>';
            row += '<td>' + jsonData[iCount].Noofevoucher + '</td>';
            row += '<td>' + jsonData[iCount].Kittype + '</td>';
            row += '<td>' + jsonData[iCount].Date + '</td>';
            row += '<td  class="hidden-phone"  >' + jsonData[iCount].Paymode + '</td>';
            row += '<td><span id="status_span" class="' + jsonData[iCount].class_sp + '" >' + jsonData[iCount].status + '</span>  </td>';
            row += '</tr>';
            table += row;
        }
        <%--if (jsonData.length <= 0) {
            $('html, body').animate({ scrollTop: 0 }, '0.2');
            $('#errorDiv').html("<button data-dismiss='alert' class='close'>×</button>" + '<%=  MSG.Show("No_Record") %>' + "");
            $('#errorDiv').addClass("alert alert-warning");
            $('#errorDiv').show();
        }
        else {
            
            $('#errorDiv').hide();
        }--%>
        $('#repMsg').html(table);
        $('#example').dataTable().val(table);
        $('#progressdiv').html("");
    }


    //_______________________________________________ Filter On Requested Date   (Button Click) _________________________________________

    function GetRequestedEvoucherDateWise() {
//        var calender = $('#form-date-range').text();

        $('#progressdiv').html('<img src="../img/progressbar.gif" alt="Please Wait.." />');
        setTimeout(function GetRequestedEvoucherDateWise() { GetRequestedEvoucher($("#ui_date_picker_range_from").val(), $("#ui_date_picker_range_to").val(),'') }, 100);
    }

    function ViewRequestedButton() {
        $('#progressdiv').html('<img src="../img/progressbar.gif" alt="Please Wait.." />');
        setTimeout(function GetRequestedEvoucherDateWise() { GetRequestedEvoucher( '', '','') }, 100);
    }


    //_______________________________________________ Print _________________________________________


    function callPrint() {
        w = window.open("printwelcome.htm?name=Requested E-Voucher", "", "location=0,status=1,scrollbars=1,width=1000,height=650");
        w.moveTo(0, 0);
    }
</script>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">
<div class="app-content content">
        <div class="content-wrapper">
            <div class="content-header row">
                <div class="content-header-left col-md-6 col-12 mb-2 breadcrumb-new">
                    <h3 class="content-header-title mb-0 d-inline-block">Purchase E-Pin</h3>
                    <div class="row breadcrumbs-top d-inline-block">
                        <div class="breadcrumb-wrapper col-12">
                            <ol class="breadcrumb">
							<li class="breadcrumb-item"><a href="default.aspx">Home</a> </li>
                                <li class="breadcrumb-item"><a href="#">E-Pin Manager</a> </li>
                                <li class="breadcrumb-item active">Purchase E-Pin </li>
                            </ol>
                        </div>
                    </div>
                </div>
            </div>

             <div id="errorDiv"></div>
             <div id="errorT" runat="server"></div>
            
             <div class="content-body">
                <div class="row match-height">
                    <div class="col-xl-12 col-lg-12">
                        <div class="card">
                             <div class="card-header">
                                <h4 class="card-title"><i class="ft-bookmark"></i>Details</h4>
                                <a class="heading-elements-toggle"><i class="la la-ellipsis-v font-medium-3"></i></a>
                                <div class="heading-elements">
                                    <ul class="list-inline mb-0">
                                        <li><a data-action="collapse"><i class="ft-minus"></i></a></li>
                                        <li><a data-action="reload"><i class="ft-rotate-cw"></i></a></li>
                                        <li><a data-action="expand"><i class="ft-maximize"></i></a></li>
                                        <li><a data-action="close"><i class="ft-x"></i></a></li>
                                    </ul>
                                </div>
                            </div>

                             <div class="card-content collpase show">
                                <div class="card-body card-bodyother">
                                    <form class="form">
                                        <div class="form-body">
                                            <div class="row hidden">
                          
                                                 <div class="col-sm-6">
                                                    <div class="form-group">
                                                        <label>Discount Group</label>
                                                     <input id="lblUserGroup" class="form-control" runat="server" disabled="disabled" />
                                                 </div>
                                            </div>
                          
                                              <div class="col-sm-6">
                                                    <div class="form-group">
                                                        <label>Discount</label>                                                  
                                                         <input type="text" class="form-control" runat="server" id="lblDisc" disabled="disabled" />                       
                                                    </div>
                                              </div>
                                            </div>

                                            <div class="row">
                          
                                                 <div class="col-sm-6">
                                                    <div class="form-group">
                                                        <label>Package</label>
                                                     <select data-placeholder="-- Select Kit --"    class="form-control"   tabindex="-1" id="sel1"  onchange="return getKitPrice();" >
                                                     </select>                                                  
                                                 </div>
                                            </div>
                          
                                              <div class="col-sm-6">
                                                    <div class="form-group">
                                                        <label>No. of E-Pin</label>
                                                  
                                                         <input type="text" class="form-control" runat="server" id="txtNoOfEpin" onkeyup="return calAmount();" />                       
                                                    </div>
                                              </div>
                                            </div>

                                            <div class="row">
                                                  <div class="col-sm-6">
                                                        <div class="form-group">
                                                    <label>Price</label>
                                                         <div class="input-prepend input-append">
                    
                                                        <span class="add-on"><%= Session["CurrencySymbol"]%></span> 
                                                             <input type="text" class="form-control" runat="server" id="txtPrice" onkeyup="return calprice();" disabled="disabled" onkeypress="return IsNumeric(event);" ondrop="return false;" onpaste="return false;"  /> 
                                                
                                                         </div>                     
                                                      </div>
                                                  </div>

                                                  <div class="col-sm-6">
                                                    <div class="form-group">
                                                        <label>Amount</label>
                                                  
                                 
                                                     <div class="input-prepend input-append">
                                                     <span class="add-on"><%=  Session["CurrencySymbol"]%></span>  <input type="text" class="form-control" runat="server" id="txtAmount"  disabled="disabled" />    
                                                     </div>                      
                                                  </div>
                                              </div>
                          
                                            </div>

                                            <!--second row end-->
                                            
                                            <div class="row">
                          
                                              <div class="col-sm-6">
                                                  <label >Mode of Payment</label>
                                              
                                                     <select class="form-control" data-rel="chosen"  data-placeholder="--Choose a Category--" tabindex="-1" id="selPayMode" runat="server">
                                                        <option disabled="disabled" >-Select Mode--</option>
                                                        <option value="Cash">Cash</option>
                                                        <option value="Cheque">Cheque</option>
                                                        <option value="BankDeposit">Bank Deposit</option>
                                                        <option value="BankTransfer">Bank Transfer</option>
                                                     </select>
                                              </div>
                                           
                          
                                          <div class="col-sm-6">
                                            <label>Note</label>
                                                 <textarea class="form-control" runat="server" id="txtRef"></textarea>                     
                                              
                                          </div>
                                        </div>
                                        <div class="row">
                                              <div class="col-sm-6">
                                                <label>Payment Date</label>
                                                
                                                        <input class="m-ctrl-medium date-picker form-control" type="text" value="01-06-2013"  id="txtDate" runat="server" />
                                             </div>
                                                
                                            <div class="col-sm-6">
                                                <label>Bank Name</label>
                                                 <select class="form-control" id="txtBank" runat="server"></select>                       
                                              </div>
                                        </div>
                                            <!--row--->
                                            <div class="row" style="padding-top:20px">
             
                                              <p align="center">
                                                  <button class="btn btn-success" type="button" id="btSubmit2" runat="server" onclick="return SellEpin();"  ><i class="icon-ok icon-white"></i>Request E-Pin </button>
                                                  <button class="btn btn-danger" runat="server" id="btCancel"><i class="icon-ban-circle icon-white"></i> Cancel</button>
                                               </p>
                                            </div>

                                        </div>
                                    </form>
                                </div>
                            </div>
                        </div>

                        <div class="card">
                            <div class="card-header">
                                <h4 class="card-title"><i class="ft-filter"></i>Requested E-Pin</h4>
                                <a class="heading-elements-toggle"><i class="la la-ellipsis-v font-medium-3"></i></a>
                                <div class="heading-elements">
                                    <ul class="list-inline mb-0">
                                        <li><a data-action="collapse"><i class="ft-minus"></i></a></li>
                                        <li><a data-action="reload"><i class="ft-rotate-cw"></i></a></li>
                                        <li><a data-action="expand"><i class="ft-maximize"></i></a></li>
                                        <li><a data-action="close"><i class="ft-x"></i></a></li>
                                    </ul>
                                </div>
                            </div>

                            <div class="card-content collpase show">
                                <div class="card-body card-bodyother">
                                    <form class="form">
                                        <div class="form-body">

                                        <div class="row">
                                        <div class="col-sm-6">
                                            <label>From Date</label>
                                            <input class="form-control" size="16" type="text" value="" id="ui_date_picker_range_from"/>
                                            <span id="span1" class="input-warning "><i id="I1"></i></span>
                                            
                                        </div>
                                    
                                        
                                        <div class="col-sm-6">
                                        <label class="control-label">
                                          To Date</label>
                                        
                                        <input class="form-control" size="16" type="text" value="" id="ui_date_picker_range_to"/>
                                            <span id="form-control" class="input-warning "><i id="I2"></i></span>
                                            
                                        </div>
                                      </div>  

                                        <div class="row" style="padding-top:20px">
                                          <div class="col-sm-12">
                                          <label class="control-label">&nbsp;</label>
                                        
                                                 <button type="button" class="btn btn-success" onclick=" return GetRequestedEvoucherDateWise();"><i class="icon-search"></i> Search</button>
                                                <div  id="progressdiv" class="controls">
                                 
                                              </div>
                                           </div>
                                        </div>
                     
                                        </div>
                                    </form>
                               </div>
                            </div>
                        </div>
                        <!-- END REQUEST DETAILS -->
                        
                        <!-- EVOUCHER LIST  -->
            
                        <div class="card">
                            <div class="card-header">
                                <h4 class="card-title"><i class="ft-filter"></i>Requested E-Pin</h4>
                                <a class="heading-elements-toggle"><i class="la la-ellipsis-v font-medium-3"></i></a>
                                <div class="heading-elements">
                                    <ul class="list-inline mb-0">
                                        <li><a data-action="collapse"><i class="ft-minus"></i></a></li>
                                        <li><a data-action="reload"><i class="ft-rotate-cw"></i></a></li>
                                        <li><a data-action="expand"><i class="ft-maximize"></i></a></li>
                                        <li><a data-action="close"><i class="ft-x"></i></a></li>
                                    </ul>
                                </div>
                            </div>

                            <div class="card-content collpase show">
                                <div class="card-body card-bodyother">
                                    <form class="form">
                                        <div class="form-body" id="printT">
                    	  
                                            <table class="table table-striped table-bordered" id="example">
                                            <thead>
                                              <tr role="row">
                                               <th width="2%">#</th>
                                               <th width="10%">Request ID</th>
                                               <th width="10%"  class="hidden-phone" >User Name</th>
                                               <th width="9%">No. of E-Pin</th>
                                               <th width="9%"  >Package Type</th>
                                               <th width="9%">Date</th>
                                               <th width="8%" class="hidden-phone">Pay Mode</th>
                                               <th width="8%" >Status</th>
                                              </tr>
                                            </thead>
                                            <tbody id="repMsg">
                                    
                              
                                            </tbody>
                                        </table>
                                        </div>
                                    </form>
                                </div>
                            </div>
                            </div>
                       
                        <!-- END PAGE CONTAINER-->
                        <asp:HiddenField ID="hfKitCode" runat="server" />
                    </div>
                </div>
            </div>
</div>
    </div>
      <script type="text/javascript">

          $(window).load(function () {
              $('.is-shown1').addClass('active');
              $('.nav-item').removeClass('active');
          });

</script>
</asp:Content>
<asp:Content ID="Content3" ContentPlaceHolderID="ContentPlaceHolder2" runat="Server">
</asp:Content>
