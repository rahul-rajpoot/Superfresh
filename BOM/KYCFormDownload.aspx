<%@ Page Language="C#" AutoEventWireup="true" CodeFile="KYCFormDownload.aspx.cs" Inherits="KYCFormDownload" %>

<!DOCTYPE html>
<!--[if IE 8]> <html lang="en" class="ie8"> <![endif]-->
<!--[if IE 9]> <html lang="en" class="ie9"> <![endif]-->
<!--[if !IE]><!--> <html lang="en"> <!--<![endif]-->
<!-- BEGIN HEAD -->

<head id="Head1" runat="server">
   <meta charset="utf-8" />
   <title>Dashboard</title>
   <meta content="width=device-width, initial-scale=1.0" name="viewport" />
   <meta content="" name="description" />
   <meta content="" name="author" />
   <link href="assets/bootstrap/css/bootstrap.min.css" rel="stylesheet" />
   <link href="assets/bootstrap/css/bootstrap-responsive.min.css" rel="stylesheet" />
   <link href="assets/font-awesome/css/font-awesome.css" rel="stylesheet" />
   <link href="css/style.css" rel="stylesheet" />
   <link href="css/style_responsive.css" rel="stylesheet" />
   <link href="css/style_navy-blue.css" rel="stylesheet" id="style_color" />
       <script src="../assets/data-tables/jquery.dataTables.min.js" type="text/javascript"></script>
    <!-- BEGIN JAVASCRIPTS -->    
   <!-- Load javascripts at bottom, this will reduce page load time -->
   <script src="js/jquery-1.8.3.min.js"></script>
   <script src="assets/bootstrap/js/bootstrap.min.js"></script>
   <script src="js/jquery.blockui.js"></script>
    <script src="js/progress.js"></script>
   <!-- ie8 fixes -->
   <!--[if lt IE 9]>
   <script src="js/excanvas.js"></script>
   <script src="js/respond.js"></script>
   <![endif]-->
   <script src="js/scripts.js"></script>
   
    
   

</head>
<!-- END HEAD -->
<!-- BEGIN BODY -->
<body class="fixed-top">

<!-- BEGIN HEADER -->
  
   <!-- END HEADER -->
   <!-- BEGIN CONTAINER -->
   <div id="container" class="row-fluid">
      <!-- BEGIN SIDEBAR -->
       
      <!-- END SIDEBAR -->

    <form id="form1" runat="server">
       
 <div>
         <!-- BEGIN PAGE CONTAINER-->
         <div class="container-fluid">
            <!-- BEGIN PAGE HEADER-->   
            
            <!-- END PAGE HEADER-->
            <!-- BEGIN PAGE CONTENT-->
            <div class="row-fluid">
               <div class="span12">
                  <div class="widget">
                         
                        <div class="widget-body" style="border: solid 1px black;">
                            <div class="span12">
                              <div class="text-left" style="width:84%; float:left;">
                            Dear  <asp:Label ID="lblrname" runat="server" ></asp:Label>,<br />
<span style="padding-left:80px">
Welcome To <strong> Kayvee Group of Companies</strong>!I would like to take this Opportunity to welcome you as a new</span><br /> member. We are thrilled to have with us.
At Kayvee Group, we pride ourselves on offering our members responsive, 
Competent and excellent services. Our members are the most important part of our
business and we our work  tirelessly to ensure yourcomplete satisfaction, now and for
as long as you are a member.
I am also happy to inform you that I will be you primary point of contact at the company,
and  I encourage you to contact me at any time with your question, comments and
Feedback 
Thank you again for entrusting Kayvee Group of Companies with your most important
Business. needs We are honored to serve you.
                            </div>
                            <div class="text-left" style="width:80%; float:left;display:none">
                             <p>
               <span id="com_name">
                   <asp:label id="lblname" runat="server"></asp:label>
               </span>
               <br />
               <span id="com_address">
                   <asp:label id="lbladdress" runat="server"></asp:label>
               </span><span id="InvoiceNo"></span>
               <br />
               <span id="P_Landmark">
                   <asp:label id="lbllandmark" runat="server"></asp:label>
               </span>Pin- <span id="P_Pincode">
                   <asp:label id="lblpincode" runat="server"></asp:label>
               </span>
               <br />
               <span id="P_City">
                   <asp:label id="lblcity" runat="server"></asp:label>
               </span>, <span id="P_State">
                   <asp:label id="lblstate" runat="server"></asp:label>
               </span>
               <br />
               Mob: +91
               <asp:label id="P_Mobile" runat="server" text="Label"></asp:label>
               <br />
               <strong>Tel:
                   <asp:label id="com_phone" runat="server" text="Label"></asp:label>
               </strong>
           </p>
                            </div>
                                <div class="profile-pic text-right" style="float:right; width:16%;">
                         
                                    <asp:Image ID="profile_long_Image" AlternateText="No Image Found" Width="180px"  runat="server" />
                                </div>
                                
                             
                            </div>
                            <br clear="all" />
                            <div class="span4">
                                <h4><asp:Label ID="lbl_headername" runat="server" ></asp:Label> <br><small>Personal Details</small></h4>
                                <table class="table table-borderless">
                                    <tbody>
                                    <tr>
                                        <td class="span2">Name :</td>
                                        <td>
                                            <asp:Label ID="lbl_fullname" runat="server" ></asp:Label>
                                        </td>
                                    </tr>
                                    <tr>
                                        <td class="span2">Birthday :</td>
                                        <td>
                                             <asp:Label ID="lbl_birthday" runat="server" ></asp:Label>
                                        </td>
                                    </tr>
                                    <tr>
                                        <td class="span2">Gender :</td>
                                        <td>
                                             <asp:Label ID="lbl_gender" runat="server" ></asp:Label>
                                        </td>
                                    </tr>
                                    <tr>
                                        <td class="span2">Father/Husband :</td>
                                        <td>
                                            <asp:Label ID="lbl_fhname" runat="server" ></asp:Label>
                                            </td>
                                    </tr>
                                    <tr>
                                        <td class="span2">Registration&nbsp; :</td>
                                        <td>
                                          <asp:Label ID="lbl_regname" runat="server" ></asp:Label>

                                            </td>
                                    </tr>
                                    <tr>
                                        <td class="span2"> Email :</td>
                                        <td>
                                              <asp:Label ID="lbl_email" runat="server" ></asp:Label>
                                        </td>
                                    </tr>
                                    <tr>
                                        <td class="span2"> Mobile :</td>
                                        <td>
                                            +91  <asp:Label ID="lbl_mobile" runat="server" ></asp:Label></td>
                                    </tr>
                                    </tbody>
                                </table>
                                
                            </div>
                            
                             <div class="span1"></div>
                            <div class="span4">
                                <h4>  <br><small>Login & Bank Details</small></h4>
                                <table class="table table-borderless">
                                    <tbody>
                                    <tr>
                                        <td class="span2">Username :</td>
                                        <td>
                                            <asp:Label ID="lbl_username" runat="server" ></asp:Label></td>
                                    </tr>
                                  
                                  
                                    <tr>
                                        <td class="span2">Answer :</td>
                                        <td>
                                           <asp:Label ID="lbl_answer" runat="server" ></asp:Label>
                                           </td>
                                    </tr>
                                    <tr>
                                        <td class="span2"> Bank Name :</td>
                                        <td>
                                           <asp:Label ID="lbl_bankname" runat="server" ></asp:Label>
                                           </td>
                                    </tr>
                                    <tr>
                                        <td class="span2"> Branch Code :</td>
                                        <td>
                                           <asp:Label ID="lbl_branchcode" runat="server" ></asp:Label>
                                        </td>
                                    </tr>

                                      <tr>
                                        <td class="span2">IFSC Code :</td>
                                        <td>
                                            <asp:Label ID="lbl_ifsccode" runat="server" ></asp:Label>
                                        </td>
                                    </tr>
                                    <tr>
                                        <td class="span2">Account No :</td>
                                        <td>
                                           <asp:Label ID="lbl_accountno" runat="server" ></asp:Label>
                                        </td>
                                    </tr>
                                      <tr>
                                        <td class="span2">Bank Address :</td>
                                        <td>
                                            77/ Shohna Road Basti</td>
                                    </tr>
                                    </tbody>
                                </table>

                            </div>
                             <div class="span9">
                              <h4>Address</h4>
                                <div class="well">
                                    <address>
                                       <%-- <strong>Vector Lab, Inc.</strong><br>--%>
                                        <asp:Label ID="lbl_address" runat="server" ></asp:Label> , ,<asp:Label ID="lbl_city" runat="server"></asp:Label> ,<asp:Label ID="lbl_state" runat="server"></asp:Label> <br>
                                        <asp:Label ID="landmark" runat="server" ></asp:Label> ,Pin Code (<asp:Label ID="lbl_pincode" runat="server"></asp:Label>) <br>
                                        <asp:Label ID="lbl_country" runat="server" ></asp:Label>, PC 1361<br>
                                        <abbr title="Phone">Phone :</abbr> (011) 456-7891
                                    </address>
                                    <address>
                                        <strong> 
                                            <asp:Label ID="lbl_add_fullname" runat="server"  ></asp:Label></strong><br>
                                        <a href="mailto:#"> <asp:Label ID="lbl_emailID" runat="server"  ></asp:Label> </a>
                                    </address>
                                </div>
                            </div>
                            <div class="space5"></div>
                        </div>
                  </div>
                  <div id="myModal3" class="modal hide fade" tabindex="-1" role="dialog" aria-labelledby="myModalLabel2" aria-hidden="true">
                       <div class="modal-header">
                           <button type="button" class="close" data-dismiss="modal" aria-hidden="true">
                               ×</button>
                           <h4 id="H1">
                               Change Profile Image</h4>
                       </div>
                       <div class="modal-body">
                       <div id="ErrorDiv_Popup2" >
                       </div>
                       
                                <div class="form-horizontal">
                                 
                                    <div id="div1_repassword2" class="control-group" >  <!--Border Color--> 
                                       <label class="control-label">Select Image </label>
                                     <div   class="controls input-icon"  > <!--Icon put within Textbox-->
                               <%--      <asp:TextBox ID="txt_p_re2" onkeyup="RepasswordP2();" CssClass="span6 tooltips" TextMode="Password" runat="server"     data-placement="right"  data-original-title="Enter Re-Password"  ></asp:TextBox>--%>
                                         <asp:FileUpload ID="FileUpload1" runat="server" />
                                         <span id="span1_repassword2" data-original-title="please write a valid Re-Password">  <!--Tooltip-->
                                        <i id="i1_repassword2" ></i>  <!--Icon-->
                                           </span>
                                       </div>
                                    </div>
                                    </div>

                       </div>
                       
                       <div class="modal-footer">
                       <asp:Label ID="lblMessage" runat="server" ForeColor="Red" 
                        EnableViewState="False"></asp:Label>
                           
                           <asp:Button ID="button1" runat="server" Text="submit" class="btn btn-success" 
                               onclick="button1_Click" />
                               <button class="btn btn-danger" data-dismiss="modal" runat="server" type="button"  id="Button4" ><i class="icon-ban-circle icon-white"></i> Cancel</button>
                       </div>
                   </div>
               </div>
            </div>
            <!-- END PAGE CONTENT-->         
         </div>
         <!-- END PAGE CONTAINER-->
      </div>
  
    </form>
    </div>
   <!-- END CONTAINER -->
 <!-- BEGIN FOOTER -->
  
   <!-- END FOOTER -->
  
</body>
</html>
