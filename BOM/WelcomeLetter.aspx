<%@ Page Title="" Language="C#" MasterPageFile="~/BOM/newMaster.master" AutoEventWireup="true" CodeFile="WelcomeLetter.aspx.cs" Inherits="BOM_newWelcomeLetter" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="Server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="Server">
      <script type="text/javascript">

          $(window).load(function () {
              $('.is-shown9').addClass('active');
              $('.nav-item').removeClass('active');
          });

</script>
    <!-- Basic form layout section start -->
    <div class="app-content content">
  <div class="content-wrapper">

     <div class="content-header row">
      <div class="content-header-left col-md-6 col-12 mb-2 breadcrumb-new">
                   <h3 class="content-header-title mb-0 d-inline-block">Welcome Letter </h3>
        <div class="row breadcrumbs-top d-inline-block">
          <div class="breadcrumb-wrapper col-12">
            <ol class="breadcrumb">
              <li class="breadcrumb-item active">Welcome Letter  </li>
            </ol>
          </div>
        </div>
      </div>
    </div>
       <div class="content-header row"> </div>
    <div class="content-body"><!-- eCommerce statistic --> 
      <!-- Basic Horizontal Timeline -->
      <div class="row match-height">
    <section>
        <div class="row match-height">
            <div class="col-md-12">
                <div class="card">
                    <div class="card-header">
                        <h4 class="card-title" id="basic-layout-form"><i class="ft-file-text"></i>Welcome Letter</h4>
                        <span class="tools"><a href="javascript:;" class="icon-chevron-down"></a>
                           
                        </span>
                        <a class="heading-elements-toggle"><i class="la la-ellipsis-v font-medium-3"></i></a>
                        <div class="heading-elements">
                            <ul class="list-inline mb-0">
                                <li><a data-action="collapse"><i class="ft-minus"></i></a></li>
                                <li><a data-action="reload"><i class="ft-rotate-cw"></i></a></li>
                                <li><a data-action="expand"><i class="ft-maximize"></i></a></li>
                                <li><asp:HyperLink ID="hpPrint" runat="server" Text="Print" Target="_blank"><i class="ft-printer"></i></asp:HyperLink></li>
                                <li><a data-action="close"><i class="ft-x"></i></a></li>
                            </ul>
                        </div>
                    </div>
                    <div class="card-content collapse show">
                        <div class="card-body card-bodyother">

                            <div class="welcome">
                                <div class="row">
                                    <div class="col-sm-3">
                                        <div class="profilepic">
                                           <!-- <asp:Image AlternateText="Image Not Found" class="brand-logo" ID="logo" runat="server" />--> 
											<img id="logo" class="brand-logo" src="../image/Logo-black.png" alt="Image Not Found" style="border-width:0px;">
                                        </div>
                                    </div>
                                    <div class="col-sm-6">
                                        <div class="letnamewel text-center">
                                            <h3>
                                                <asp:Label ID="Label1" runat="server" Font-Bold="True" Style="background-color: #CE1432!important; color: #fff; padding: 2px 6px; font-size: 20px;">"Welcome Letter"</asp:Label></h3>
                                            <h4>
                                                <asp:Label ID="lblname" runat="server" Font-Bold="True" Font-Size="25px"></asp:Label></h4>
                                        </div>
                                    </div>
                                    <div class="col-sm-3">
                                        <div class="profileimages pull-left text-right">
                                            <asp:Image ID="profile_long_Image" AlternateText="No Image Found" Width="180px" runat="server" />
                                        </div>
                                    </div>

                                    <div class="col-sm-12">
                                        <h5>
                                            <asp:Label ID="lbl_headername" runat="server">
                                        Congratulations on becoming member. We look forward to a long and successful association.</asp:Label></h5>
                                    </div>

                                    <table class="table table-borderless" style="width: 100%; font-size: 14px;">
                                        <thead>
                                            <tr>
                                                <th colspan="2" class="border-0">Personal Details</th>
                                            </tr>
                                        </thead>
                                        <tbody>
                                            <tr>
                                                <td class="span4">Name :</td>
                                                <td>
                                                    <asp:Label ID="lbl_fullname" runat="server"></asp:Label>
                                                </td>
                                            </tr>
                                            <tr>
                                                <td class="span4">Birthday :</td>
                                                <td>
                                                    <asp:Label ID="lbl_birthday" runat="server"></asp:Label>
                                                </td>
                                            </tr>
                                            <tr>
                                                <td class="span4">Gender :</td>
                                                <td>
                                                    <asp:Label ID="lbl_gender" runat="server"></asp:Label>
                                                </td>
                                            </tr>
                                            <tr>
                                                <td class="span4">Registration Date&nbsp; :</td>
                                                <td>
                                                    <asp:Label ID="lbl_regname" runat="server"></asp:Label>

                                                </td>
                                            </tr>
                                            <tr>
                                                <td class="span4">Email :</td>
                                                <td>
                                                    <asp:Label ID="lbl_email" runat="server"></asp:Label>
                                                </td>
                                            </tr>
                                            <tr>
                                                <td class="span4">Mobile :</td>
                                                <td>+91 
                                                <asp:Label ID="lbl_mobile" runat="server"></asp:Label></td>
                                            </tr>

                                            <tr>
                                                <td class="span4">Username/Unique Id :</td>
                                                <td>
                                                    <asp:Label ID="lbl_username" runat="server"></asp:Label></td>
                                            </tr>

                                            <tr>
                                                <td class="span4">Nominee Name :</td>
                                                <td>
                                                    <asp:Label ID="lbl_nominne" runat="server"></asp:Label>
                                                </td>
                                            </tr>

                                            <tr>
                                                <td class="span4">Nominee Relation :</td>
                                                <td>
                                                    <asp:Label ID="lbl_nomRelation" runat="server"></asp:Label>
                                                    <asp:HiddenField ID="HF" Value="0" runat="server" />
                                                </td>
                                            </tr>

                                            <tr>
                                                <td class="span4">Address :</td>
                                                <td>
                                                    <asp:Label ID="lbl_address" runat="server"></asp:Label>
                                                </td>
                                            </tr>
                                            <tr>
                                                <td class="span4">Landmark :</td>
                                                <td>
                                                    <asp:Label ID="landmark" runat="server"></asp:Label>
                                                </td>
                                            </tr>
                                            <tr>
                                                <td class="span4">City :</td>
                                                <td>
                                                    <asp:Label ID="lbl_city" runat="server"></asp:Label>
                                                </td>
                                            </tr>
                                            <tr>
                                                <td class="span4">District :</td>
                                                <td>
                                                    <asp:Label ID="lbl_Dist" runat="server"></asp:Label></td>
                                            </tr>
                                            <tr>
                                                <td class="span4">State :</td>
                                                <td>
                                                    <asp:Label ID="lbl_state" runat="server"></asp:Label></td>
                                            </tr>
                                            <tr>
                                                <td class="span4">Pin Code :</td>
                                                <td>
                                                    <asp:Label ID="lbl_pincode" runat="server"></asp:Label></td>
                                            </tr>
                                            <tr>
                                                <td class="span4">Country :</td>
                                                <td>
                                                    <asp:Label ID="lbl_country" runat="server"></asp:Label></td>
                                            </tr>
                                        </tbody>
                                    </table>
                                </div>

                                <table class="table table-borderless" style="width: 100%">
                                    <tbody>
                                        <tr style="display: none">
                                            <td colspan="2" style="text-align: center"><strong>Corporate Office :</strong></td>

                                        </tr>
                                        <tr style="display: none">
                                            <td colspan="2" style="text-align: center">
                                                <asp:Label ID="lbladdress" runat="server"></asp:Label>,
                                                <asp:Label ID="lblstate" runat="server"></asp:Label>, Pin-
                                                <asp:Label ID="lblpincode" runat="server"></asp:Label>
                                                <br />
                                                Tel:
                                                <asp:Label ID="com_phone" runat="server" Text="Label"></asp:Label>, Email:
                                                <asp:Label ID="lblEmail" runat="server" Text="Label">support@helthway.com</asp:Label>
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


    </section>

 </div>
        </div>
      </div>
    </div>


</asp:Content>
<asp:Content ID="Content3" ContentPlaceHolderID="ContentPlaceHolder2" runat="Server">
</asp:Content>

