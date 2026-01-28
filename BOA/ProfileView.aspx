<%@ Page Title="" Language="C#" MasterPageFile="~/BOA/AdminMaster.master" AutoEventWireup="true" CodeFile="ProfileView.aspx.cs" Inherits="BOA_ProfileView" %>


<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">

    <script>
            var type_value = 0;
        var ADID = '<%= Session["MaxReg"] %>';
            jQuery(document).ready(function () {
                getPendingdispatch(ADID, '', '', '', type_value);

                Profile_caption();
            });

            function getPendingdispatch(loginid, orderno, DateTo, datefrom, ostatus) {

                $.ajax({
                    type: "POST",
                    url: "../BOM/Getdata_member.asmx/getProductOrderToday",
                    data: "{loginid:'" + ADID + "',orderno:'" + orderno + "',status:'" + ostatus + "',datefrom:'" + datefrom + "' ,DateTo:'" + DateTo + "'}",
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
            $('#example').dataTable().fnDestroy();
            for (var iCount = 0; iCount < jsonData.length; iCount++) {
                var row = '<tr>';
                row += '<td>' + (iCount + 1) + '</td>';
                row += '<td class="hidden-phone"><a target="_blank" href="PrintProductInvoice.aspx?id=' + jsonData[iCount].mpoid + '&n=O" >' + jsonData[iCount].orderno +  '</a></td>';
                row += '<td class="hidden-phone"> ' + jsonData[iCount].Bvtype + '</td>';
                row += '<td>' + jsonData[iCount].orderdate + '</td>';
                if (jsonData[iCount].gp1 == "1") {
                    row += '<td> <a target="_blank" href="PrintProductInvoice.aspx?id=' + jsonData[iCount].mpoid + '&n=I" > ' + jsonData[iCount].Invoice + '</a> </td>';
                    row += '<td>' + jsonData[iCount].Paydate + '</td>';
                }
                else {
                    row += '<td>N/A</td>';
                    row += '<td>N/A</td>';
                }
                row += '<td class="hidden-phone">' + jsonData[iCount].GBP + '</td>';
                row += '<td>' + jsonData[iCount].noofitems + ' </td>';

                row += '<td class="hidden-phone">' + jsonData[iCount].LRP + '</td>';

                row += '<td>' + jsonData[iCount].states + ' </td>';
                row += '<td class="hidden-phone"><a href="PurchaseList.aspx?id=' + jsonData[iCount].mpoid + '"<span class="label label-' + jsonData[iCount].Activeclass + '">' + jsonData[iCount].CashBack + '</span></a></td>';
                row += '</tr>';
                table += row;
            }
            $('#repMsg').html(table);
            $('#progressdiv').html("");
            $('#example').dataTable().val(table);

            $('#repMsg1').html(table);
            $('#example1').dataTable().val(table);
        }


        function Profile_caption() {
            $.ajax({
                type: "POST",
                url: "getdata.asmx/GetprofileCation",
                data: "{username:''}",
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                success: BindProductTextBox,
                error: function (xhr, status, error) {

                    $('html, body').animate({ scrollTop: 0 }, '0.2');
                    $('#errorDiv').show();
                    $('#errorDiv').removeClass().addClass('alert alert-danger ');
                    $('#errorDiv').html("<button data-dismiss='alert' class='close'>×</button> <strong>Error , </strong>There are some technical error. Please Try Again.");
                }

            });
        }

        function BindProductTextBox(productResult) {
            //debugger;
            var jsonData = productResult.d;

            if (jsonData[0].keyword == "Sponsor") {
                $('#header_sponsor').html(jsonData[0].headername);
            }

            if (jsonData[2].keyword == "Sponsoruser") {
                $('#lbl_user').html(jsonData[2].headername + ":");

            }
            if (jsonData[3].keyword == "SponsorName") {
                $('#lblsponsor_username').html(jsonData[3].headername + ":");

            }
            if (jsonData[4].keyword == "Side") {
                $('#lbl_placement').html(jsonData[4].headername + ":");

            }

            if (jsonData[6].keyword == "Personal") {
                $('#header_login').html(jsonData[6].headername);
            }
            //if (jsonData[9].keyword == "fName") {
            //    $('#lblfname').html(jsonData[9].headername);
               

            //}
            //if (jsonData[10].keyword == "lName") {
            //    $('#lname').html(jsonData[10].headername);

            //}


            if (jsonData[11].keyword == "gender") {
                $('#label_gender').html(jsonData[11].headername + ":");

            }
            if (jsonData[12].keyword == "Mobile") {
                $("#lb_mobile_No").html(jsonData[12].headername);

            }
            if (jsonData[7].keyword == "Email") {
                $('#lbl_email_address').html(jsonData[7].headername + ":");
            }
            //if (jsonData[8].keyword == "Pan") {
            //    $('#lab_pan_NO').html(jsonData[8].headername);

            //}

            //if (jsonData[13].keyword == "Login") {
            //    $('#login_header').html(jsonData[13].headername);

            //}

            //if (jsonData[14].keyword == "username") {
            //    $('#lbl_usernamelogin').html(jsonData[14].headername);

            //}
            //if (jsonData[17].keyword == "SecurityPin") {
            //    $('#lbl_security').html(jsonData[17].headername);

            //}
            //if (jsonData[15].keyword == "password") {
            //    $('#lbl_password').html(jsonData[15].headername);

            //}

            //if (jsonData[6].sponserlbl == "Deactive") {

            //    $('#Div_personal_details').addClass("hidden");

            //}

            if (jsonData[0].sponserlbl == "Deactive") {


                document.getElementById("Div_Sponsor_details").style.display = "none";

            }
            if (jsonData[2].sponserlbl == "Deactive") {

              
                document.getElementById("div_user").style.display = "none";

            }
            if (jsonData[3].sponserlbl == "Deactive") {

                
                document.getElementById("div_sponsorusername").style.display = "none";


            }
            if (jsonData[4].sponserlbl == "Deactive") {

                
                document.getElementById("div_placement").style.display = "none";

            }

            //if (jsonData[9].sponserlbl == "Deactive") {

            //    $('#div_border_fname').addClass("hidden");
            

            //}
            //if (jsonData[10].sponserlbl == "Deactive") {

            //    $('#div_border_lname').addClass("hidden");

            //}
            if (jsonData[11].sponserlbl == "Deactive") {

               
                document.getElementById("div_gender").style.display = "none";

            }
            if (jsonData[12].sponserlbl == "Deactive") {

               
                document.getElementById("div1_mo").style.display = "none";

            }
           <%-- if (jsonData[13].sponserlbl == "Deactive") {

                $("#<%=Div_login_form.ClientID%>").addClass("hidden");

            }--%>
            if (jsonData[14].sponserlbl == "Deactive") {

                $('#div1_username').addClass("hidden");

            }
            if (jsonData[15].sponserlbl == "Deactive") {

                $('#div1_pass').addClass("hidden");

            }
            if (jsonData[7].sponserlbl == "Deactive") {

                $('#div1_email').addClass("hidden");

            }
          <%--  if (jsonData[8].sponserlbl == "Deactive") {

                $('#div1_pan').addClass("hidden");

            }

            
            
            
            if (jsonData[6].keyword == "Personal") {
                $("#<%=personal_header.ClientID%>").html(jsonData[6].headername);

            }
            
            
            
            
            
            
            if (jsonData[16].keyword == "confPassword") {
                $("#<%=lbl_repass.ClientID%>").html(jsonData[16].headername);

            }
            
            if (jsonData[18].keyword == "confSecurityPin") {
                $("#<%=lbl_confirmsecurity.ClientID%>").html(jsonData[18].headername);

            }
           
           
            
            
           
            if (jsonData[16].sponserlbl == "Deactive") {

                $('#div1_re').addClass("hidden");

            }
            if (jsonData[17].sponserlbl == "Deactive") {

                $('#div4').addClass("hidden");

            }
            if (jsonData[18].sponserlbl == "Deactive") {

                $('#div2').addClass("hidden");

            }--%>





        }

    </script>
    <style type="text/css">
        .auto-style1 {
            height: 110px;
            text-align:center;
            vertical-align:middle;
        }
    </style>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">
<div class="main-content">
     <div class="breadcrumbs">
            <ul>
                <li><a href="Default.aspx" title="">Home</a></li>
                <li><a href="#" title="">Profile Manager</a></li>
                <li><a href="#" title="">View Profile</a></li>
            </ul>
        </div>
     <div class="heading-sec">
    <div class="row">
      <div class="col-md-4 column">
        <div class="heading-profile">
          <h2>View Profile </h2>
          <span>View profile page</span> </div>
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
            <div class="row">
		        <div class="col-md-12" >
			        <div class="inbox-sec">
				        <div class="row">
					        <div class="col-sm-8">
						        <div class="inbox-lists" id="Div_Sponsor_details">
                                    <div class="inbox-action mainheading">
                                       <h4 id="header_sponsor" class="fa fa-user">
                                            Referral Information</h4>
                                        <span class="tools"><a href="javascript:;" class="icon-chevron-down"></a><a href="javascript:;"
                                            class="icon-remove"></a></span>
                                    </div>

                                    <div class="mesages-lists">

                                         <div class="col-sm-12">
                                                <table class="table table-borderless">
                                                    <tbody>
                                                        <tr id="div_user">
                                                            <td id="lbl_user">Sponsor:</td>
                                                            <td><asp:Label ID="lblSPUser" runat="server"></asp:Label></td>
                                                        </tr>
                                                        <tr id="div_sponsorusername">
                                                            <td id="lblsponsor_username">Sponsor:</td>
                                                            <td><asp:Label ID="lblSPName" runat="server"></asp:Label></td>
                                                        </tr>
                                                        <tr id="div_placement">
                                                            <td id="lbl_placement">Sponsor Group:</td>
                                                            <td><asp:Label ID="lblSPSide" CssClass="badge pink-skin" runat="server"></asp:Label></td>
                                                        </tr>
                                                        
                                                     </tbody>
                                                 </table>   
                                            </div>

                                         <div class="col-sm-12">
                                                <table class="table table-borderless">
                                                    <tbody>
                                                        <tr>
                                                            <td>Parent User Name:</td>
                                                            <td><asp:Label ID="lblPUser" runat="server">Not Set</asp:Label></td>
                                                        </tr>
                                                        <tr>
                                                            <td>Parent Name:</td>
                                                            <td><asp:Label ID="lblPName" runat="server">Not Set</asp:Label></td>
                                                        </tr>
                                                        <tr style="display:none;">
                                                            <td>Parent Group:</td>
                                                            <td><asp:Label ID="lblPSide" CssClass="badge red-skin" runat="server">Not Set</asp:Label></td>
                                                        </tr>                                                        
                                                     </tbody>
                                                 </table>   
                                            </div>

                                    </div>
                                 </div>
                             </div>

                            <div class="col-sm-4">
                                <div class="inbox-lists">
                                    <div class="inbox-action mainheading">
                                        <h4>
                                            <i class="fa fa-briefcase"></i>Wallet Balance</h4>
                                        <span class="tools"><a href="javascript:;" class="icon-chevron-down"></a><a href="javascript:;"
                                            class="icon-remove"></a></span>
                                    </div>

                                    <div class="mesages-lists">
                                        <div class="col-sm-12" style="padding-top:74px; padding-bottom:53px;">
                                               <table class="table table-borderless border-d-less">
                                                    <tbody>
                                                        <tr>
                                                            <td  style="vertical-align:middle"><i class="fa fa-money"></i> Commission :</td>
                                                            <td style="text-align:right;vertical-align:middle" ><asp:Label ID="lblWallet1" CssClass="badge green-skin" runat="server"></asp:Label></td>
                                                        </tr>                                                        
                                                     </tbody>
                                                 </table>   
                                            </div>
                                        <div class="col-sm-12 hidden"  style="padding-top:10px;">
                                               <table class="table table-borderless border-d-less">
                                                    <tbody>
                                                        <tr>
                                                            <td style="vertical-align:middle"><i class="fa fa-money"></i> Token :</td>
                                                            <td style="text-align:right; vertical-align:middle" ><asp:Label ID="lblWallet2" CssClass="badge sky-skin" runat="server"></asp:Label></td>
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
    
	        <div class="row">
		        <div class="col-md-12" >
			        <div class="inbox-sec">
				        <div class="row">
					        <div class="col-sm-12">
						        <div class="inbox-lists">
                                    <div class="inbox-action mainheading">
                                        <h5 id="header_login" class="fa fa-user">
                                            Personal </h5>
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
                                                        <tr id="div_gender">
                                                            <td id="label_gender" class="span2">
                                                                Gen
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
                                           <div class="col-sm-4">
                                                <table class="table table-borderless border-d-less">
                                                <tbody>
                                                        <tr>
                                                            <td class="span2">
                                                                Registration&nbsp; :
                                                            </td>
                                                            <td>
                                                                <asp:Label ID="lbl_regname" runat="server"></asp:Label>
                                                            </td>
                                                        </tr>
                                                        <tr>
                                                            <td id="lbl_email_address" class="span2">
                                                                Ema
                                                            </td>
                                                            <td>
                                                                <asp:Label ID="lbl_email" runat="server"></asp:Label>
                                                            </td>
                                                        </tr>
                                                        <tr id="div1_mo">
                                                            <td  id="lb_mobile_No" class="span2">
                                                                Mobile :
                                                            </td>
                                                            <td>
                                                                <asp:Label ID="lbl_mobile" runat="server"></asp:Label>
                                                            </td>
                                                        </tr>
                                                    <tr style="display:none">
                                                            <td class="span2">
                                                                TIN :
                                                            </td>
                                                            <td>
                                                                <asp:Label ID="lblTIN" runat="server"></asp:Label>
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
                                                                Place of Birth :
                                                            </td>
                                                            <td>
                                                                <asp:Label ID="lblPlaceOfBirth" runat="server"></asp:Label>
                                                            </td>
                                                        </tr>
                                                        <tr>
                                                            <td class="span2">
                                                                Nationality :
                                                            </td>
                                                            <td>
                                                                <asp:Label ID="lblNationality" runat="server"></asp:Label>
                                                            </td>
                                                        </tr>
                                                        <tr>
                                                            <td class="span2">
                                                                Mother's Maiden Name :
                                                            </td>
                                                            <td>
                                                                <asp:Label ID="lblMotherName" runat="server"></asp:Label>
                                                            </td>
                                                        </tr>
                                                    <tr style="display:none">
                                                            <td class="span2">
                                                             SSS :
                                                            </td>
                                                            <td>
                                                                <asp:Label ID="lblSSS" runat="server"></asp:Label>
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
                                            <i class="fa fa-address-card"></i> Address</h4>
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
                                                        <tr>
                                                            <td class="span2">
                                                             State
                                                            </td>
                                                            <td>
                                                                <asp:Label ID="lbl_state" runat="server"></asp:Label>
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
                                                             PIN Code
                                                            </td>
                                                            <td>
                                                               <asp:Label ID="lbl_pincode" runat="server"></asp:Label>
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
                                            <i class="fa fa-wallet"></i>Wallet Details</h4>
                                        <span class="tools"><a href="javascript:;" class="icon-chevron-down"></a><a href="javascript:;"
                                            class="icon-remove"></a></span>
                                    </div>

                                    <div class="mesages-lists">
                                        <div id="searchDir" class="stepsForm sf-theme-red">
                                         <div class="col-sm-12">
                                                <table class="table table-borderless border-d-less">
                                                    <tbody>
                                                        <tr>
                                                            <td class="span2">
                                                              BTC Wallet :
                                                            </td>
                                                            <td>
                                                                <asp:Label ID="lbl_bankname" runat="server"></asp:Label>
                                                            </td>
                                                        </tr>
                                                        <tr>
                                                            <td class="span2">
                                                                Token Wallet :
                                                            </td>
                                                            <td>
                                                                <asp:Label ID="lbl_accountno" runat="server"></asp:Label>
                                                            </td>
                                                        </tr>
                                                        <tr style="display:none;">
                                                            <td class="span2">
                                                                Bank Address :
                                                            </td>
                                                            <td>
                                                                <asp:Label ID="lbl_branchaddress" runat="server"></asp:Label>
                                                            </td>
                                                        </tr>
                                                        <tr style="display:none;">
                                                            <td class="span2">
                                                                Pan No. :
                                                            </td>
                                                            <td>
                                                                <asp:Label ID="lbl_pan" runat="server"></asp:Label>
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
                                            <i class="fa fa-list"></i>Bank Details</h4>
                                        <span class="tools"><a href="javascript:;" class="icon-chevron-down"></a><a href="javascript:;"
                                            class="icon-remove"></a></span>
                                    </div>

                                    <div class="mesages-lists">

                                         <div class="col-sm-6">
                                                <table class="table table-borderless border-d-less">
                                                    <tbody>
                                                        <tr>
                                                            <td class="span2">
                                                                Bank Name
                                                            </td>
                                                            <td>
                                                                <asp:Label ID="lblBankName" runat="server"></asp:Label>
                                                            </td>
                                                        </tr>
                                                        <tr>
                                                            <td class="span2">
                                                             Bank Code
                                                            </td>
                                                            <td>
                                                                <asp:Label ID="lblIFSC" runat="server"></asp:Label>
                                                            </td>
                                                        </tr>
                                                        <tr>
                                                            <td class="span2">
                                                             PAN 
                                                            </td>
                                                            <td>
                                                                <asp:Label ID="lblpan" runat="server"></asp:Label>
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
                                                                Account No
                                                            </td>
                                                            <td>
                                                                <asp:Label ID="lblAc" runat="server"></asp:Label>
                                                            </td>
                                                        </tr>
                                                        <tr>
                                                            <td class="span2">
                                                             Bank Address
                                                            </td>
                                                            <td>
                                                                <asp:Label ID="lblBankAddress" runat="server"></asp:Label>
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

            <div class="row hidden">
		        <div class="col-md-12" >
			        <div class="inbox-sec">
				        <div class="row">
					        <div class="col-sm-12">
						        <div class="inbox-lists">
                                    <div class="inbox-action mainheading">
                                        <h4>
                                            <i class="fa fa-list-ol"></i>Purchases</h4>
                                        <span class="tools"><a href="javascript:;" class="icon-chevron-down"></a><a href="javascript:;"
                                            class="icon-remove"></a></span>
                                    </div>

                                    <div class="mesages-lists">

                                         <div class="col-sm-12">
                                                        <table class="table table-bordered table-hover" id="example1" style="max-height: 333px;  overflow-y: scroll;">
                                            <thead>
                                                <tr style="background-color: #F0F0F0">
                                                    <th>
                                                        #
                                                    </th>
                                                    <th>
                                                        Order No.
                                                    </th>
                                                     <th>
                                                        Order Type
                                                    </th>
                                                    <th>
                                                        Order Date
                                                    </th>
                                                    <th>
                                                        INV No.
                                                    </th>
                                                    <th>
                                                        INV Date
                                                    </th>
                                                    <th>
                                                        Total Amount
                                                    </th>
                                                    <th>
                                                        Qty.
                                                    </th>
                                                    <th class="hidden-phone">
                                                        PV
                                                    </th>
                                            
                                                    <th class="hidden-phone">
                                                        Status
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


            <div id="myModal3" class="modal hide fade" tabindex="-1" role="dialog" aria-labelledby="myModalLabel2"
                                aria-hidden="true">
                                <div class="modal-header">
                                    <button type="button" class="close" data-dismiss="modal" aria-hidden="true">
                                        ×</button>
                                    <h4 id="H1">
                                        Change Profile Image</h4>
                                </div>
                                <div class="modal-body">
                                    <div id="ErrorDiv_Popup2">
                                    </div>
                                    <div class="form-horizontal">
                                        <div id="div1_repassword2" class="control-group">
                                            <!--Border Color-->
                                            <label class="control-label">
                                                Select Image
                                            </label>
                                            <div class="controls input-icon">
                                                <!--Icon put within Textbox-->
                                                <%--      <asp:TextBox ID="txt_p_re2" onkeyup="RepasswordP2();" CssClass="span6 tooltips" TextMode="Password" runat="server"     data-placement="right"  data-original-title="Enter Re-Password"  ></asp:TextBox>--%>
                                                <asp:FileUpload ID="FileUpload1" runat="server" />
                                                <span id="span1_repassword2" data-original-title="please write a valid Re-Password">
                                                    <!--Tooltip-->
                                                    <i id="i1_repassword2"></i>
                                                    <!--Icon-->
                                                </span>
                                            </div>
                                        </div>
                                    </div>
                                </div>
                                <div class="modal-footer">
                                    <asp:Label ID="lblMessage" runat="server" ForeColor="Red" EnableViewState="False"></asp:Label>
                                    <asp:Button ID="button1" runat="server" Text="submit" class="btn btn-success" OnClick="button1_Click" />
                                    <button class="btn btn-danger" data-dismiss="modal" runat="server" type="button"
                                        id="Button4">
                                        <i class="icon-ban-circle icon-white"></i>Cancel</button>
                                </div>
                            </div>
    
        </div>
    </div> 
</div>

</asp:Content>
