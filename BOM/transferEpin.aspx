<%@ Page Title="" Language="C#" MasterPageFile="~/BOM/newMaster.master" AutoEventWireup="true" CodeFile="transferEpin.aspx.cs" Inherits="BOM_transferEpin" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
    <link rel="stylesheet" type="text/css" href="../assets/bootstrap-datepicker/css/datepicker.css" />
    <script>
           jQuery(document).ready(function () {
                document.getElementById('<%= btSubmit2.ClientID %>').disabled = false;
                getKit('0');
                GetTransferList();
               $("#Filter_box").addClass("DisplayNone");
            });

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
                       //table += '<optgroup label="----Upgrade Package----" />'
                    }
                    else {
                    }
                    table += '<option value=' + jsonData[iCount].kID + '>' + jsonData[iCount].kitCode + '</option>';
                }
                $('#sel1').html(table);
        }                      
            function getEpins() {
            var uKid = $("#sel1").val();
            var re = '<%= Session["MaxReg"] %>';
               $.ajax({
                   type: "POST",
                   url: "Getdata_member.asmx/GetKitEpins",
                   //Pass the "Count" parameter, via JSON object.
                   data: "{kid:'" + uKid + "', regNo:'" + re + "'}",
                   contentType: "application/json; charset=utf-8",
                   dataType: "json",
                   success: BindEpin,
                   error: function (xhr, status, error) {
                       alert(xhr.statusText);
                   }

               });
        }
            function BindEpin(msg) {
                $("#<%=txtNoOfEpin.ClientID%>").val(msg.d);
        }



            function CalA() {

            if ($("#<%=txtNoOfEpin.ClientID%>").val() <= 0)
            {   
                $('html, body').animate({ scrollTop: 0 }, '0.2');
                $('#errorDiv').html("You don't have E-pin in your account");
                $('#errorDiv').addClass("<button data-dismiss='alert' class='close'>×</button> alert alert-danger");
                $('#errorDiv').show();
                return false;
            }
            if ($("#<%=txtenterepin.ClientID%>").val() <= 0) {
                $('html, body').animate({ scrollTop: 0 }, '0.2');
                $('#errorDiv').html("Enter E-pin quantity you want to transfer");
                $('#errorDiv').addClass("<button data-dismiss='alert' class='close'>×</button> alert alert-danger");
                $('#errorDiv').show();
                return false;
                }
                if (parseInt($("#<%=txtenterepin.ClientID%>").val()) > parseInt( $("#<%=txtNoOfEpin.ClientID%>").val())) {
                $('html, body').animate({ scrollTop: 0 }, '0.2');
                $('#errorDiv').html("You can't transfer more E-pin available in your account");
                $('#errorDiv').addClass("<button data-dismiss='alert' class='close'>×</button> alert alert-danger");
                $('#errorDiv').show();
                return false;
                }
                $('html, body').animate({ scrollTop: 0 }, '0.2');
                $('#errorDiv').html("");
                $('#errorDiv').addClass("<button data-dismiss='alert' class='close'>×</button> alert alert-danger");
                $('#errorDiv').hide();

        }
            function TransferEpin() {
                var parm =   document.getElementById("sel1");
                var kitcode_selected = parm.options[parm.selectedIndex].value;
                var noOfEpin = $("#<%=txtNoOfEpin.ClientID%>").val();

                var payNo = $("#<%=txtRef.ClientID%>").val();
                
           
                if ($("#<%=txtNoOfEpin.ClientID%>").val() <= 0) {
                    $('html, body').animate({ scrollTop: 0 }, '0.2');
                    $('#errorDiv').html("You don't have E-pin in your account");
                    $('#errorDiv').addClass("<button data-dismiss='alert' class='close'>×</button> alert alert-danger");
                    $('#errorDiv').show();
                    return false;
                }
                if ($("#<%=txtenterepin.ClientID%>").val() <= 0) {
                    $('html, body').animate({ scrollTop: 0 }, '0.2');
                    $('#errorDiv').html("Enter E-pin quantity you want to transfer");
                    $('#errorDiv').addClass("<button data-dismiss='alert' class='close'>×</button> alert alert-danger");
                    $('#errorDiv').show();
                    return false;
                }
                if (parseInt($("#<%=txtenterepin.ClientID%>").val()) > parseInt($("#<%=txtNoOfEpin.ClientID%>").val())) {
                    $('html, body').animate({ scrollTop: 0 }, '0.2');
                    $('#errorDiv').html("You can't transfer more E-pin available in your account");
                    $('#errorDiv').addClass("<button data-dismiss='alert' class='close'>×</button> alert alert-danger");
                    $('#errorDiv').show();
                    return false;
                }

                
             //   ***************** Save Details In database
               
                
                var RefRegNo = '<%= Session["MaxReg"] %>';
                var kid = kitcode_selected;
                var comment = payNo;
                var SEQty = $("#<%=txtenterepin.ClientID%>").val();
                var refNo = $("#txtUser").val();
                var shiprateType = '<%=GetIpValue()%>';
                $.ajax({
                    type: "POST",
                    url: "Getdata_member.asmx/TransferEvoucher",
                    data: "{RefRegNo:'" + RefRegNo + "',kid:'" + kid + "',comment:'" + comment + "',SEQty:'" + SEQty + "',refNo:'" + refNo + "',shiprateType:'" + shiprateType + "',shiprateType:'" + shiprateType + "'}",  
                    contentType: "application/json; charset=utf-8",
                    dataType: "json",
                    success: showSuccess,
                    error: function (xhr, status, error) {
                        alert('Error');
                    }

                });
            }
        function showSuccess(msg) {
            if (msg.d == 0) {
                $('html, body').animate({ scrollTop: 0 }, '0.2');
                $('#errorDiv').html("There are some issue");
                $('#errorDiv').removeClass().addClass("<button data-dismiss='alert' class='close'>×</button> alert alert-danger");
                $('#errorDiv').show();
            }
            if (msg.d == 1) {
                $("#<%=txtNoOfEpin.ClientID%>").val(0);
                $("#txtUser").val('');
                $('html, body').animate({ scrollTop: 0 }, '0.2');
                $('#errorDiv').html("Epin transferred");
                $('#errorDiv').removeClass().addClass("<button data-dismiss='alert' class='close'>×</button> alert alert-success");
                $('#errorDiv').show();
            }
            if (msg == 2) {
                $('html, body').animate({ scrollTop: 0 }, '0.2');
                $('#errorDiv').html("User not exist");
                $('#errorDiv').removeClass().addClass("<button data-dismiss='alert' class='close'>×</button> alert alert-danger");
                $('#errorDiv').show();
            }
            if (msg == 3) {
                $('html, body').animate({ scrollTop: 0 }, '0.2');
                $('#errorDiv').html("You can't transfer E-Pin to Self");
                $('#errorDiv').removeClass().addClass("<button data-dismiss='alert' class='close'>×</button> alert alert-danger");
                $('#errorDiv').show();
            }
            if (msg == 4) {
                $('html, body').animate({ scrollTop: 0 }, '0.2');
                $('#errorDiv').html("You don't have E-Pins in your account");
                $('#errorDiv').removeClass().addClass("<button data-dismiss='alert' class='close'>×</button> alert alert-danger");
                $('#errorDiv').show();
            }
            
                GetRequestedEvoucher('','','');
        }

        function GetTransferList() {
			var a = '<%= Session["MaxReg"] %>';
			$.ajax({
                type: "POST",
                url: "Getdata_member.asmx/TransferedEvoucher",
                data: "{ Datefrom:'', Dateto : '' , regno :'"+ a +"' }",
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                success: BindRequestedEvoucher,
                error: function (xhr, status, error) {
                   alert(xhr.statusText);
                }
            });
        }
        function BindRequestedEvoucher(msg) {            
            var table = '';
            var jsonData = msg.d;
            for (var iCount = 0; iCount < jsonData.length; iCount++) {
                var row = '<tr>';
                row += '<td>' + (iCount + 1) + '</td>';
                row += '<td>' + jsonData[iCount].Date + '</td>';
                row += '<td  class="hidden-phone" > ' + jsonData[iCount].Username + '</td>';
                row += '<td>' + jsonData[iCount].Noofevoucher + '</td>';
                row += '<td>' + jsonData[iCount].Kittype + '</td>';                
                row += '</tr>';
                table += row;
            }
            $('#repMsg').html(table);
            $('#example').dataTable().val(table);
            $('#progressdiv').html("");
        }

    </script>

    <script>    
        function CheckusernameaAvailbilty() {
            var loginid = document.getElementById("txtUser").value;
            $.ajax({
                type: "POST",
                url: "../BOA/getdata.asmx/Checkusername_NEW",
                data: "{ username:'" + loginid + "' }",
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                success: Successfun1,
                error: function (xhr, status, error) {
                }
            });
        }
        function Successfun1(Result) {            
            var jsonData = Result.d;
            if (Result.d == "false") {               
                $("#<%=txtName.ClientID%>").val('Not Found');
                return false;
            }
            else {
                $("#<%=txtName.ClientID%>").val(jsonData);
                   return false;
               }
        }
        //________________________________________________
        function GetRequestedEvoucher(datefrom, dateto, regno) {
        $.ajax({
            type: "POST",
            url: "Getdata_member.asmx/TransferedEvoucher",
                   data: "{ Datefrom:'" + datefrom + "', Dateto : '" + dateto + "' , regno : '" + '<%= Session["MaxReg"] %>' + "'}",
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

        var table = '';
        var jsonData = msg.d;

        for (var iCount = 0; iCount < jsonData.length; iCount++) {
            var row = '<tr>';
            row += '<td>' + (iCount + 1) + '</td>';
            row += '<td>' + jsonData[iCount].Date + '</td>';
            
            row += '<td  class="hidden-phone" > ' + jsonData[iCount].Username + '</td>';
            row += '<td>' + jsonData[iCount].Noofevoucher + '</td>';
            row += '<td>' + jsonData[iCount].Kittype + '</td>';
            
            
            row += '</tr>';
            table += row;
        }

        $('#repMsg').html(table);
        $('#example').dataTable().val(table);
        $('#progressdiv').html("");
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
                    <h3 class="content-header-title mb-0 d-inline-block">Transfer E-Pin</h3>
                    <div class="row breadcrumbs-top d-inline-block">
                        <div class="breadcrumb-wrapper col-12">
                            <ol class="breadcrumb">
							<li class="breadcrumb-item"><a href="default.aspx">Home</a> </li>
                                <li class="breadcrumb-item"><a href="#">E-Pin Manager</a> </li>
                                <li class="breadcrumb-item active">Transfer E-Pin </li>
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
                                            <div class="row">
                          
                                                 <div class="col-sm-6">
                                                    <div class="form-group">
                                                        <label>Package</label>
                                                     <select data-placeholder="-- Select Kit --"    class="form-control"   tabindex="-1" id="sel1"  onchange="return getEpins();" >
                                                     </select>                                                  
                                                 </div>
                                            </div>
                          
                                              <div class="col-sm-3">
                                                    <div class="form-group">
                                                        <label>Available E-Pin</label>                                                  
                                                         
                                                        <asp:TextBox ID="txtNoOfEpin" ReadOnly="true" runat="server" CssClass="form-control"></asp:TextBox>
                                                    </div>
                                              </div>
                                                <div class="col-sm-3">
                                                    <div class="form-group">
                                                        <label>Transfer E-Pin</label>                                                  
                                                         <%--<input type="text" class="form-control" runat="server" id="Text1" onchange="ddddd();" /> --%>       
                                                        <asp:TextBox ID="txtenterepin" runat="server" CssClass="form-control" onkeyup="CalA();" ></asp:TextBox>
                                                    </div>
                                              </div>
                                            </div>

                                            <div class="row">
                                                  <div class="col-sm-6">
                                                        <div class="form-group">
                                                    <label>User Name</label>
                                                         <div class="input-prepend input-append">
                                                             <input type="text" class="form-control" id="txtUser" onkeyup="CheckusernameaAvailbilty();" onkeypress="CheckusernameaAvailbilty();" ondrop="return false;" onpaste="return false;"  />                                                 
                                                         </div>                     
                                                      </div>
                                                  </div>

                                                  <div class="col-sm-6">
                                                    <div class="form-group">
                                                        <label>Name</label>                                                  
                                                        <asp:TextBox ID="txtName" Enabled="false" CssClass="form-control" runat="server"></asp:TextBox>
                                                     </div>                      
                                                  </div>
                                              </div>
                          
                                            </div>

                                            <!--second row end-->                                            
                                            <div class="row">                                                                        
                                                  <div class="col-sm-12">
                                                    <label>Note</label>
                                                         <textarea class="form-control" runat="server" id="txtRef"></textarea>                                                                   
                                                  </div>
                                            </div>
                                        <div class="row" style="padding-top:20px">
                                            <div class="col-md-12" id="error1"></div>
                                            </div>
                                            <!--row--->
                                            <div class="row" style="padding-top:20px">
             
                                              <p align="center">
                                                  <button class="btn btn-success" type="button" id="btSubmit2" runat="server" onclick="return TransferEpin();"  ><i class="icon-ok icon-white"></i>Transfer E-Pin </button>
                                                  <button class="btn btn-danger" runat="server" id="btCancel"><i class="icon-ban-circle icon-white"></i> Cancel</button>
                                               </p>
                                            </div>

                                        
                                    </form>
                                </div>
                            </div>
                        </div>

            
                        <div class="card">
                            <div class="card-header">
                                <h4 class="card-title"><i class="ft-filter"></i>Transfered E-Pin</h4>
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
                                               <th width="5%">#</th>
                                               <th width="10%">Date</th>
                                               <th width="30%"  class="hidden-phone" >User Name</th>
                                               <th width="10%">No. of E-Pin</th>
                                               <th width="10%"  >Package Type</th>                                               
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
    
</div></div>

      <script type="text/javascript">

          $(window).load(function () {
              $('.is-shownET').addClass('active');
              $('.nav-item').removeClass('active');
          });

</script>
</asp:Content>
<asp:Content ID="Content3" ContentPlaceHolderID="ContentPlaceHolder2" runat="Server">

</asp:Content>
