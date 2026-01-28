<%@ Page Title="" Language="C#" MasterPageFile="~/BOA/AdminMaster.master" AutoEventWireup="true" CodeFile="Upgrade.aspx.cs" Inherits="BOA_Upgrade" %>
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
        var ADID = '<%= Session["urid"] %>';
        jQuery(document).ready(function () {
            getPendingdispatch(ADID);
        });

        function getPendingdispatch(loginid) {
            $.ajax({
                type: "POST",
                url: "../BOM/Getdata_member.asmx/getUpgradePackage",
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
                    row += '<td>€' + jsonData[iCount].Activeclass + '</td>';
                row += '<td >' + jsonData[iCount].CashBack + '</td>';
                row += '<td >' + jsonData[iCount].states + '</td>';
                row += '<td >€' + jsonData[iCount].gp1 + '</td>';
                row += '<td >€' + jsonData[iCount].Directmem + '</td>';
                row += '<td >' + jsonData[iCount].gp2 + '</td>';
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
                <li><a href="#" title="">User Manager</a></li>
                <li><a href="#" title="">Trial Account</a></li>
            </ul>
        </div>

     <div class="heading-sec">
    <div class="row">
      <div class="col-md-4 column">
        <div class="heading-profile">
          <h2>Pending Payment Account</h2>
          <span>Make account to active account</span> </div>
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
                                            <div class="col-md-12">
                                                <h4><i class="fa fa-briefcase"></i>Upgrade Package Information</h4>                                                    
                                            </div>
                                        </div>
                                    </div>

                                    <div class="mesages-lists">

                                         
                                        <div class="col-sm-12">

                                            <table class="table table-bordered table-hover" id="example1" style="max-height: 333px;  overflow-y: scroll;">
                                            <thead>
                                                <tr style="background-color: #F0F0F0">
                                                    <th>
                                                        Package
                                                    </th>
                                                    <th>
                                                        Price
                                                    </th>
                                                     
                                                    <th>
                                                        Contains
                                                    </th>                                                    
                                                    <th>
                                                        Payment Mode
                                                    </th>                                                    
                                                    <th>
                                                        Total Amount
                                                    </th>       
                                                    <th>
                                                        From Wallet
                                                    </th>       
                                                    <th>
                                                        No of Account
                                                    </th>       
                                                </tr>
                                            </thead>
                                            <tbody id="repMsg1">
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
    
	        <div class="row">
		        <div class="col-md-12" >
			        <div class="inbox-sec">
				        <div class="row">
					        <div class="col-sm-12">
						        <div class="inbox-lists">
                                    <div class="inbox-action mainheading">
                                        <h4>
                                            <i class="fa fa-user"></i> Personal Details</h4>
                                        <span class="tools"><a href="javascript:;" class="icon-chevron-down"></a><a href="javascript:;"
                                            class="icon-remove"></a></span>
                                    </div>

                                    <div class="mesages-lists">
						                <div id="searchDir" class="stepsForm sf-theme-red">
                                      
                                            <div class="col-sm-6">
                                                <table class="table table-borderless border-d-less">
                                                    <tbody>
                                                        <tr>
                                                            <td class="span2">
                                                             Sponsor Username :
                                                            </td>
                                                            <td>
                                                                <asp:Label ID="lblSPUser" runat="server"></asp:Label>
                                                            </td>
                                                        </tr>
                                                        <tr>
                                                            <td class="span2">
                                                             Username :
                                                            </td>
                                                            <td>
                                                                <asp:Label ID="lblUsername" runat="server"></asp:Label>
                                                            </td>
                                                        </tr>
                                                        <tr>
                                                            <td class="span2">
                                                                Name :
                                                            </td>
                                                            <td>
                                                                <asp:Label ID="lbl_fullname" runat="server"></asp:Label>
                                                            </td>
                                                        </tr>
                                                        <tr>
                                                            <td class="span2">
                                                                Birthday :
                                                            </td>
                                                            <td>
                                                                <asp:Label ID="lbl_birthday" runat="server"></asp:Label>
                                                            </td>
                                                        </tr>
                                                        <tr>
                                                            <td class="span2">
                                                                Gender :
                                                            </td>
                                                            <td>
                                                                <asp:Label ID="lbl_gender" runat="server"></asp:Label>
                                                            </td>
                                                        </tr>
                                                        <tr>
                                                            <td class="span2">
                                                                Spouse Name :
                                                            </td>
                                                            <td>
                                                                <asp:Label ID="lbl_fhname" runat="server"></asp:Label>
                                                            </td>
                                                        </tr>
                                            
                                                    </tbody>
                                                </table>
                                            </div>
                                           
                                            <div class="col-sm-6">
                                                <table class="table table-borderless border-d-less">
                                                <tbody>
                                                    <tr>
                                                            <td class="span2">
                                                             Sponsor Name :
                                                            </td>
                                                            <td>
                                                                <asp:Label ID="lblSPName" runat="server"></asp:Label>
                                                            </td>
                                                        </tr>
                                                        <tr>
                                                            <td class="span2">
                                                                Registration&nbsp; :
                                                            </td>
                                                            <td>
                                                                <asp:Label ID="lbl_regname" runat="server"></asp:Label>
                                                            </td>
                                                        </tr>
                                                        <tr>
                                                            <td class="span2">
                                                                Email :
                                                            </td>
                                                            <td>
                                                                <asp:Label ID="lbl_email" runat="server"></asp:Label>
                                                            </td>
                                                        </tr>
                                                        <tr>
                                                            <td class="span2">
                                                                Mobile :
                                                            </td>
                                                            <td>
                                                                <asp:Label ID="lbl_mobile" runat="server"></asp:Label>
                                                            </td>
                                                        </tr>
                                                    <tr>
                                                            <td class="span2">
                                                               
                                                            </td>
                                                            <td>
                                                               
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

            <div class="row">
		        <div class="col-md-12" >
			        <div class="inbox-sec">
				        <div class="row">
					        <div class="col-sm-12">
						        <div class="inbox-lists">
                                    <div class="inbox-action mainheading">
                                        <h4>
                                            <i class="fas fa-address-book"></i> Address</h4>
                                        <span class="tools"><a href="javascript:;" class="icon-chevron-down"></a><a href="javascript:;"
                                            class="icon-remove"></a></span>
                                    </div>

                                    <div class="mesages-lists">
                                        <div id="searchDir" class="stepsForm sf-theme-red">
                                        <div class="col-sm-4">
                                                <table class="table table-borderless border-d-less">
                                                    <tbody>
                                                        <tr>
                                                            <td class="span2">
                                                                Address
                                                            </td>
                                                            <td>
                                                                <asp:Label ID="lbl_address" runat="server"></asp:Label>
                                                            </td>
                                                        </tr>
                                                        <tr>
                                                            <td class="span2">
                                                             City
                                                            </td>
                                                            <td>
                                                                <asp:Label ID="lbl_city" runat="server"></asp:Label>
                                                            </td>
                                                        </tr>

                                                        </tbody>
                                                    </table>
                                        </div>


                                        <div class="col-sm-4">
                                                <table class="table table-borderless border-d-less">
                                                    <tbody>
                                                             
                                                        <tr>
                                                            <td class="span2">
                                                             Country
                                                            </td>
                                                            <td>
                                                               <asp:Label ID="lbl_country" runat="server"></asp:Label>
                                                            </td>
                                                        </tr>
                                                             <tr>
                                                            <td class="span2">
                                                             Zip Code
                                                            </td>
                                                            <td>
                                                               <asp:Label ID="lbl_pincode" runat="server"></asp:Label>
                                                            </td>
                                                        </tr>
                                                        </tbody>
                                                    </table>
                                        </div>

                                            <div class="col-sm-4">
                                                <table class="table table-borderless border-d-less">
                                                    <tbody>
                                                            <tr>
                                                            <td class="span2">
                                                             Province
                                                            </td>
                                                            <td>
                                                                <asp:Label ID="lbl_state" runat="server"></asp:Label>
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

            <div class="row hidden">
		        <div class="col-md-12" >
			        <div class="inbox-sec">
				        <div class="row">
					        <div class="col-sm-12">
						        <div class="inbox-lists">
                                    <div class="inbox-action mainheading">
                                        <h4>
                                            <i class="fa fa-bank"></i>Bank Details</h4>
                                        <span class="tools"><a href="javascript:;" class="icon-chevron-down"></a><a href="javascript:;"
                                            class="icon-remove"></a></span>
                                    </div>

                                    <div class="mesages-lists">
                                        <div id="searchbank" class="stepsForm sf-theme-red">
                                         <div class="col-sm-4">
                                                <table class="table table-borderless border-d-less">
                                                    <tbody>
                                                        <tr>
                                                            <td class="span2">Name on Account :</td>
                                                            <td><asp:Label ID="lbl_accname" runat="server"></asp:Label></td>

                                                        </tr>

                                                      <tr style="display:none;">
                                                            <td class="span2">
                                                                Bank Address :
                                                            </td>
                                                            <td>
                                                                <asp:Label ID="lbl_branchaddress" runat="server"></asp:Label>
                                                            </td>
                                                        </tr>
                                                        <tr>
                                                            <td class="span2">
                                                                IFSC Code :
                                                            </td>
                                                            <td>
                                                                <asp:Label ID="lbl_ifsccode" runat="server"></asp:Label>
                                                            </td>
                                                        </tr>
                                                   </tbody>
                                                </table>
                                            </div>


                                             <div class="col-sm-4">
                                                <table class="table table-borderless border-d-less">
                                                    <tbody>
                                                            <tr>
                                                              <td class="span2">
                                                                Bank Name :
                                                            </td>
                                                            <td>
                                                                <asp:Label ID="lbl_bankname" runat="server"></asp:Label>
                                                            </td>
                                                        </tr> 
                                                        
                                                        </tbody>
                                                    </table>
                                        </div>


                                      <div class="col-sm-4">
                                                <table class="table table-borderless border-d-less">
                                                    <tbody>
                                                            <tr>

                                                             <td class="span2">
                                                                Account No :
                                                            </td>
                                                            <td>
                                                                <asp:Label ID="lbl_accountno" runat="server"></asp:Label>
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

            <div class="row">
                <div class="col-md-12" >
			        <div class="inbox-sec">
				        <div class="row">
					        <div class="col-sm-12">
						        <div class="inbox-lists">
                                    <div class="mesages-lists">
                                        <div class="row" style="padding-top:20px;">
                                            <div class="col-md-12" style="text-align:center">
                                                <div id="lblE" runat="server" class="alert alert-success" visible="false">
                                                    <button data-dismiss='alert' class='close'>×</button>
                                                    <asp:Label ID="lblMsg" runat="server"></asp:Label>
                                                </div>
                                            </div>                
                                        </div>
                                        <div class="row" style="padding-top:20px; padding-bottom:20px;">
					                        <div class="col-md-12" style="text-align:center" >                
                                                <asp:Button ID="btUpdate" runat="server" Text="Upgrade account" CssClass="btn btn-success" OnClick="btUpdate_Click" />
                                                <asp:Button ID="Button1" runat="server" Text="Decline Request" CssClass="btn btn-danger" OnClick="Button1_Click" />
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
