<%@ Page Title="" Language="C#" MasterPageFile="~/BOA/adminDynamic.master" AutoEventWireup="true" CodeFile="CompanyProfile.aspx.cs" Inherits="BOA_CompanyProfile" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">

 <div id="main-content">
         <!-- BEGIN PAGE CONTAINER-->
         <div class="container-fluid">
            <!-- BEGIN PAGE HEADER-->   
            <div class="row-fluid">
               <div class="span12">
                
                  <!-- BEGIN PAGE TITLE & BREADCRUMB-->
                   <h3 class="page-title">
                      Profile
                     <small>View profile page</small>
                  </h3>
                   <ul class="breadcrumb">
                       <li>
                           <a href="Default.aspx"><i class="icon-home"></i></a><span class="divider">&nbsp;</span>
                       </li>
                       <li><a href="#">Profile</a><span class="divider-last">&nbsp;</span></li>
                   </ul>
                   <!-- END PAGE TITLE & BREADCRUMB-->
               </div>
            </div>
            <!-- END PAGE HEADER-->
            <!-- BEGIN PAGE CONTENT-->
            <div class="row-fluid">
               <div class="span12">
                  <div class="widget">
                        <div class="widget-title">
                           <h4><i class="icon-user"></i>Profile</h4>
                           <span class="tools">
                           <a href="javascript:;" class="icon-chevron-down"></a>
                           <a href="javascript:;" class="icon-remove"></a>
                           </span>                    
                        </div>
                        <div class="widget-body">
                            <div class="span3">
                                <div class="text-center profile-pic">
                           
                                    <asp:Image ID="profile_long_Image" AlternateText="No Image Found"  runat="server" />
                                </div>
                                <ul class="nav nav-tabs nav-stacked">
                                    <li><a href="CompanyProfileEdit.aspx"><i class="icon-pencil"></i> Edit Profile</a></li>
                                    <li><a   role="button"  data-toggle="modal"  href="#myModal3"   ><i class="icon-paper-clip"></i> Change Profile Image</a></li>
                                
                                </ul>
                             
                            </div>
                            <div class="span4">
                                <h4><asp:Label ID="lbl_headername" runat="server" ></asp:Label> <br>Personal Details</h4>
                                <table class="table table-borderless">
                                    <tbody>
                                    <tr>
                                        <td class="span2">User Id:</td>
                                        <td>
                                            <asp:Label ID="lbl_fullname" runat="server" ></asp:Label>
                                        </td>
                                    </tr>
                                    <tr>
                                        <td class="span2">User Name :</td>
                                        <td>
                                             <asp:Label ID="lbl_birthday" runat="server" ></asp:Label>
                                        </td>
                                    </tr>
                                    <tr>
                                        <td class="span2">Name :</td>
                                        <td>
                                             <asp:Label ID="lbl_gender" runat="server" ></asp:Label>
                                        </td>
                                    </tr>
                                    <tr>
                                        <td class="span2">Role :</td>
                                        <td>
                                             <asp:Label ID="lbl_regname" runat="server" ></asp:Label>
                                        </td>
                                    </tr>
                                   
                                    </tbody>
                                </table>
                                
                            </div>
                            
                             <div class="span1"></div>
                            <div class="span4">
                                <h4>  <br>Company Details</h4>
                                <table class="table table-borderless">
                                    <tbody>
                                    <tr>
                                        <td class="span2">  Name :</td>
                                        <td>
                                            <asp:Label ID="lbl_username" runat="server" ></asp:Label></td>
                                    </tr>
                                  
                                    <tr>
                                        <td class="span2">  Code :</td>
                                        <td>
                                            <asp:Label ID="Label4" runat="server" ></asp:Label></td>
                                    </tr>
                                    <tr>
                                        <td class="span2">  Mobile :</td>
                                        <td>
                                           <asp:Label ID="lbl_answer" runat="server" ></asp:Label>
                                           </td>
                                    </tr>
                                    <tr>
                                        <td class="span2">   Phone :</td>
                                        <td>
                                           <asp:Label ID="lbl_bankname" runat="server" ></asp:Label>
                                           </td>
                                    </tr>
                                    <tr>
                                        <td class="span2">   Email :</td>
                                        <td>
                                           <asp:Label ID="lbl_branchcode" runat="server" ></asp:Label>
                                        </td>
                                    </tr>

                                    
                                    
                                    </tbody>
                                </table>

                            </div>
                             <div class="span9">
                              <h4>  Address Details</h4>
                                <div class="well">
                                 <address>
                                       <%-- <strong>Vector Lab, Inc.</strong><br>--%>
                                       <asp:Label ID="lbl_address" runat="server" ></asp:Label>,<asp:Label ID="lbl_city" runat="server"></asp:Label><br /> 
                                       <asp:Label ID="lbl_state" runat="server"></asp:Label> <br>
                                        <br>
                                        <asp:Label ID="lbl_country" runat="server" ></asp:Label><br>
                                        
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
      <!-- END PAGE --> 


</asp:Content>

