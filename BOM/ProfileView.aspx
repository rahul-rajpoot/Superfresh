<%@ Page Title="" Language="C#" MasterPageFile="~/BOM/newMaster.master" AutoEventWireup="true" CodeFile="~/BOM/Profileview.aspx.cs" Inherits="BOM_newProfileview" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="Server">
    <script>

        jQuery(document).ready(function () {
            

            Profile_caption();
        });

        function Profile_caption() {
            $.ajax({
                type: "POST",
                url: "../BOA/Getdata.asmx/GetprofileCation",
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

            if (jsonData[6].keyword == "Personal") {
                $('#personalheader_details').html(jsonData[6].headername);
            }

            

            if (jsonData[6].keyword == "Personal") {
                $('#header_login').html(jsonData[6].headername);
            }
            


            if (jsonData[11].keyword == "gender") {
                $('#label_gender').html(jsonData[11].headername + ":");

            }
            if (jsonData[12].keyword == "Mobile") {
                $("#lb_mobile_No").html(jsonData[12].headername + ":");

            }
            if (jsonData[7].keyword == "Email") {
                $('#lbl_email_address').html(jsonData[7].headername + ":");
            }
            //if (jsonData[8].keyword == "Pan") {
            //    $('#lab_pan_NO').html(jsonData[8].headername + ":");

            //}

            

            if (jsonData[14].keyword == "username") {
                $('#lbl_usernamelogin').html(jsonData[14].headername + ":");

            }
            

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

            
            if (jsonData[11].sponserlbl == "Deactive") {


                document.getElementById("div_gender").style.display = "none";

            }
            if (jsonData[12].sponserlbl == "Deactive") {


                document.getElementById("div1_mo").style.display = "none";

            }
           
            if (jsonData[14].sponserlbl == "Deactive") {

                
                document.getElementById("div1_username").style.display = "none";

            }
            if (jsonData[15].sponserlbl == "Deactive") {

                $('#div1_pass').addClass("hidden");

            }
            if (jsonData[7].sponserlbl == "Deactive") {

               
                document.getElementById("div1_email").style.display = "none";

            }
         if (jsonData[8].sponserlbl == "Deactive") {

            
             document.getElementById("div1_pan").style.display = "none";

            }

            
            
            
            if (jsonData[6].keyword == "Personal") {
               
                document.getElementById("div_personal_whole").style.display = "none";

            }
            
            





        }
    </script>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="Server">
    <div class="app-content content">
        <div class="content-wrapper">
            <div class="content-header row">
                <div class="content-header-left col-md-6 col-12 mb-2 breadcrumb-new">
                    <h3 class="content-header-title mb-0 d-inline-block">View Profile </h3>
                    <div class="row breadcrumbs-top d-inline-block">
                        <div class="breadcrumb-wrapper col-12">
                            <ol class="breadcrumb">
								<li class="breadcrumb-item"><a href="default.aspx">Home</a>
								</li>
                                <li class="breadcrumb-item"><a href="#">Profile Manager </a>
                                </li>
                                <li class="breadcrumb-item active"><a href="#">View Profile  </a>
                                </li>
                            </ol>
                        </div>
                    </div>
                </div>

            </div>
            <div class="content-body">
                <!-- Basic form layout section start -->
                <section>
                    <div class="row">
                        <div class="col-md-6">
                            <div class="card">
                                <div class="card-header">
                                    <h4 class="card-title ft-user" id="header_login">
                                         Details</h4>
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
                                <div class="card-content collapse show">
                                    <div class="card-body card-bodyother">

                                        <div class="profile-overview">
                                            <div class="avtar text-center">

                                                <asp:Image ID="profile_long_Image" AlternateText="No Image Found" runat="server"></asp:Image>
                                                <h3><asp:Label ID="lbl_headername" runat="server"></asp:Label> </h3>
                                                <hr>
                                                <ul class="socials list-inline">
                                                    <li class="btn btn-secondary btn-glow mr-0 mb-1"><a href="ProfileEdit.aspx"><i class="fa fa-edit"></i>Profile</a></li>
                                                    <li class="btn btn-light btn-glow mr-0 mb-1"><a href="#"><a role="button" data-toggle="modal" href="#myModal3"><i class="fa fa-edit"></i> Change Profile Image</a></a></li>
                                                   <%-- <li class="btn btn-dark btn-glow mb-1"><a id="addnew" target="_blank" runat="server" href="#"><i class="fa fa-plus"></i>Introduce New</a></li>--%>
                                                </ul>
                                                <hr>
                                            </div>
                                            <table class="table profile-detail table-condensed table-hover">
                                            <tbody>                                             
                                                <tr >
                                                    <td class="span2">Bank Name :</td>
                                                    <td>
                                                        <asp:Label ID="lbl_bankname" runat="server"></asp:Label>
                                                    </td>
                                                </tr>
                                                <tr>
                                                    <td class="span2">Account Number :</td>
                                                    <td>
                                                        <asp:Label ID="lbl_accountno" runat="server"></asp:Label>
                                                    </td>
                                                </tr>                                                
                                                <tr>
                                                    <td class="span2">IFSC Code :</td>
                                                    <td>
                                                        <asp:Label ID="lbl_ifsccode" runat="server" Style="text-transform: uppercase;"></asp:Label>
                                                    </td>
                                                </tr>
                                                <tr>
                                                    <td class="span2">Bank Address :</td>
                                                    <td>
                                                        <asp:Label ID="lbl_branchaddress" runat="server"></asp:Label></td>
                                                </tr>
                                                <tr id="div1_pan">
                                                    <td class="span2" id="lab_pan_NO">Pan No. :</td>
                                                    <td>
                                                        <asp:Label ID="lbl_pan" runat="server" Style="text-transform: uppercase;"></asp:Label></td>
                                                </tr>
                                                <tr>
                                                    <td class="span2">Current Package :</td>
                                                    <td>
                                                        <asp:Label ID="lblCurrentPackage" runat="server"></asp:Label></td>
                                                </tr>                                                
                                                <tr>
                                                        <td>Registration Date&nbsp; :</td>
                                                        <td>
                                                            <asp:Label ID="lbl_regname" runat="server"></asp:Label>

                                                        </td>
                                                    </tr>
                                            </tbody>
                                        </table>    


                                        </div>
                                    </div>
                                </div>
                            </div>
                        </div>

                        <div class="col-md-6">
                            <div class="card" id="div_personal_whole">
                                <div class="card-header">
                                    <h4 class="card-title ft-lock" id="personalheader_details">Personal</h4>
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
                                <div class="card-content collapse show">
                                    <div class="card-body card-bodyother pt-0">

										<table class="table profile-detail table-condensed table-hover">
                                                <tbody>
												<tr id="div1_username">
                                                    <td class="span2" id="lbl_usernamelogin">Username :</td>
                                                    <td>
                                                        <asp:Label ID="lbl_username" runat="server"></asp:Label></td>
													</tr>
												
                                                    <tr>
                                                        <td class="span2" style="width: 50%">Name :</td>
                                                        <td>
                                                            <asp:Label ID="lbl_fullname" runat="server"></asp:Label>
                                                        </td>
                                                    </tr>
                                                    <tr style="display:none">
                                                        <td>Spouse :</td>
                                                        <td>
                                                            <asp:Label ID="lbl_fhname" runat="server"></asp:Label>
                                                        </td>
                                                    </tr>
                                                    <tr id="div_gender">
                                                        <td id="label_gender">Gen :</td>
                                                        <td>
                                                            <asp:Label ID="lbl_gender" runat="server"></asp:Label>
                                                        </td>
                                                    </tr>
                                                    <tr  style="display:none">
                                                        <td>Date of Birthday :</td>
                                                        <td>
                                                            <asp:Label ID="lbl_birthDate" runat="server"></asp:Label>
                                                        </td>
                                                    </tr>
                                                    <tr  style="display:none">
                                                        <td>Place of Birthday :</td>
                                                        <td>
                                                            <asp:Label ID="lbl_birthplace" runat="server"></asp:Label>
                                                        </td>
                                                    </tr>
                                                    <tr style="display:none">
                                                        <td>TIN :</td>
                                                        <td>
                                                            <asp:Label ID="lblTin" runat="server"></asp:Label>
                                                        </td>
                                                    </tr>
                                                    <tr style="display:none">
                                                        <td>SSS :</td>
                                                        <td>
                                                            <asp:Label ID="lblSSS" runat="server"></asp:Label>
                                                        </td>
                                                    </tr>
                                                    <tr style="display:none">
                                                        <td>Nationality :</td>
                                                        <td>
                                                            <asp:Label ID="lblNationality" runat="server"></asp:Label>
                                                        </td>
                                                    </tr>
                                                    <tr  style="display:none">
                                                        <td>Mother's Maiden Name :</td>
                                                        <td>
                                                            <asp:Label ID="lblMothersName" runat="server"></asp:Label>
                                                        </td>
                                                    </tr>
                                                    <tr  id="div1_email">
                                                        <td id="lbl_email_address">Ema :</td>
                                                        <td>
                                                            <asp:Label ID="lbl_email" runat="server"></asp:Label>
                                                        </td>
                                                    </tr>
                                                    <tr id="div1_mo">
                                                        <td id="lb_mobile_No">Mob :</td>
                                                        <td>+<asp:Label ID="lbl_mobile" runat="server"></asp:Label></td>
                                                    </tr>


                                                    <tr  style="display:none">
                                                        <td>Nominee Name :</td>
                                                        <td>
                                                            <asp:Label ID="lblNominee" runat="server" Text="Label"></asp:Label>
                                                        </td>
                                                    </tr>


                                                    <tr style="display:none">
                                                        <td >Nominee Relation :</td>
                                                        <td>
                                                            <asp:Label ID="lblRelation" runat="server" Text="Label"></asp:Label></td>
                                                    </tr>
                                                </tbody>
                                            </table>
											
									
									
                                        



                                    </div>
                                </div>


                               
                            </div>
                                                        <div class="card">
                         <div class="card-header">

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
                                <div class="card-content collapse show">
                                    <div class="card-body card-bodyother pt-0">
                                        <h4 class="card-title"><i class="ft-file-text"></i>Address</h4>
                                        <address>
                                            <strong>
                                                <asp:Label ID="lbl_add_fullname" runat="server"></asp:Label></strong><br>
                                            <a href="mailto:#"><span style="color: #0099CC">
                                                <asp:Label ID="lbl_emailID" runat="server"></asp:Label>
                                            </span></a>
                                        </address>



                                        <table class="table profile-detail table-condensed table-hover">

                                            <tbody>
                                                <tr>
                                                    <td>Address</td>
                                                    <td>
                                                        <asp:Label ID="lbl_address" runat="server"></asp:Label> 
                                                     <asp:Label ID="landmark" runat="server"></asp:Label>
                                                    </td>
                                                </tr>



                                                <tr>
                                                    <td>City </td>
                                                    <td>
                                                        <asp:Label ID="lbl_city" runat="server"></asp:Label>
                                                    </td>
                                                </tr>

                                                <tr>
                                                    <td>State</td>
                                                    <td>
                                                        <asp:Label ID="lbl_state" runat="server"></asp:Label>
                                                    </td>
                                                </tr>

                                                
                                                <tr>
                                                    <td>Country </td>
                                                    <td>
                                                        <asp:Label ID="lbl_country" runat="server"></asp:Label>
                                                    </td>
                                                </tr>
                                                <tr>
                                                    <td>Pin Code   </td>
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
                        <div class="col-md-6">

                            </div>
                    </div>




                    <div id="myModal3" class="modal fade bs-example-modal-sm" tabindex="-1" role="dialog"
                        aria-labelledby="myModalLabel2" aria-hidden="true" aria-hidden="true" style="display: none;">
                        <div class="modal-dialog">
                            <div class="modal-content">
                                <div class="modal-header">
                                    <h4 id="H1">Change Profile Image</h4>

                                </div>
                                <div class="modal-body">
                                    <div id="ErrorDiv_Popup2">
                                    </div>

                                    <div class="form-horizontal">

                                        <div id="div1_repassword2" class="control-group">
                                            <!--Border Color-->
                                            <label class="control-label">Select Image </label>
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
                                    <asp:Label ID="lblMessage" runat="server" ForeColor="Red"
                                        EnableViewState="False"></asp:Label>

                                    <asp:Button ID="button1" runat="server" Text="submit" class="btn btn-success"
                                        OnClick="button1_Click" />
                                    <button class="btn btn-danger" data-dismiss="modal" runat="server" type="button" id="Button4"><i class="icon-ban-circle icon-white"></i>Cancel</button>
                                </div>
                </section>
                <!-- // Basic form layout section end -->
            </div>
        </div>
    </div>
    <!-- ////////////////////////////////////////////////////////////////////////////-->


</asp:Content>
<asp:Content ID="Content3" ContentPlaceHolderID="ContentPlaceHolder2" runat="Server">
          <script type="text/javascript">

              $(window).load(function () {
                  $('.is-shown8').addClass('active');
                  $('.nav-item').removeClass('active');
              });

          </script>

</asp:Content>

