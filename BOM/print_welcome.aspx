<%@ Page Language="C#" AutoEventWireup="true" CodeFile="print_welcome.aspx.cs" Inherits="print_welcome" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title></title>
       <link href="assets/bootstrap/css/bootstrap.min.css" rel="stylesheet">
   <link href="assets/bootstrap/css/bootstrap-responsive.min.css" rel="stylesheet">
   <link href="assets/bootstrap/css/bootstrap-fileupload.css" rel="stylesheet">
   <link href="assets/font-awesome/css/font-awesome.css" rel="stylesheet">
   <link href="css/style.css" rel="stylesheet">
   <link href="css/style_responsive.css" rel="stylesheet">
   <link href="css/style_default.css" rel="stylesheet" id="style_color">

</head>
<body onload="window.print();">
    <form id="form1" runat="server">
    <div>
     <div class="row-fluid">
               <div class="span12">
                <div class="widget">                        
                  <div class="widget" id="printT">
                        
                        <div class="widget-body ">
                        
                            <div class="span11" style="margin-left:auto ;">
                                <div class="profile-pic text-left" style="float: left; width: 15%;">
                                       <img src="images/logo.png"  width="400"  alt="logo" class="left" />
                                    </div>
                            <div  style="width:75%; float:left; text-align:center;">
                             <p style="padding-left:5%;">
               <span id="com_name">
                   <asp:label id="lblname" runat="server" Font-Bold="True" Font-Size="25px"></asp:label>
               </span>
               <br />
                                 <br />
               <asp:label id="Label1" runat="server" Font-Bold="True" Font-Size="20px">"Welcome Letter"</asp:label>
                </p>
                            </div>
                                <div class="profile-pic text-right" style="float:right; width:10%;">                         
                                    <asp:Image ID="profile_long_Image" AlternateText="No Image Found" Width="180px"  runat="server" />
                                </div>
                                
                             
                            </div>
                            <br clear="all" />
                                <h5>
                                    <asp:Label ID="lbl_headername" runat="server" >
                                        Congratulations on becoming Bluepay Distributor. We look forward to a long and successful association.</asp:Label> 
                                    </h5>
                                <h3>
                                <small>Personal Details</small>
                                    </h3>
                                <table class="table table-borderless" style="width:100%; font-size: 14px;">
                                    <tbody>
                                    <tr>
                                        <td class="span4">Name :</td>
                                        <td>
                                            <asp:Label ID="lbl_fullname" runat="server" ></asp:Label>
                                        </td>
                                    </tr>
                                    <tr>
                                        <td class="span4">Birthday :</td>
                                        <td>
                                             <asp:Label ID="lbl_birthday" runat="server" ></asp:Label>
                                        </td>
                                    </tr>
                                    <tr>
                                        <td class="span4">Gender :</td>
                                        <td>
                                             <asp:Label ID="lbl_gender" runat="server" ></asp:Label>
                                        </td>
                                    </tr>
                                    <tr>
                                        <td class="span4">Registration&nbsp; :</td>
                                        <td>
                                          <asp:Label ID="lbl_regname" runat="server" ></asp:Label>

                                            </td>
                                    </tr>
                                    <tr>
                                        <td class="span4"> Email :</td>
                                        <td>
                                              <asp:Label ID="lbl_email" runat="server" ></asp:Label>
                                        </td>
                                    </tr>
                                    <tr>
                                        <td class="span4"> Mobile :</td>
                                        <td>
                                            +91  <asp:Label ID="lbl_mobile" runat="server" ></asp:Label></td>
                                    </tr>
                            
                                    <tr>
                                        <td class="span4">Username :</td>
                                        <td>
                                            <asp:Label ID="lbl_username" runat="server" ></asp:Label></td>
                                    </tr>
                            
                                    <tr>
                                        <td class="span4"> Nominee Name :</td>
                                        <td>
                                           <asp:Label ID="lbl_nominne" runat="server" ></asp:Label>
                                           </td>
                                    </tr>

                                      <tr>
                                        <td class="span4">Nominee Relation :</td>
                                        <td>
                                            <asp:Label ID="lbl_nomRelation" runat="server" ></asp:Label>         <asp:HiddenField ID="HF" Value="0" runat="server" />
                                        </td>
                                    </tr>
                            
                                    <tr>
                                        <td class="span4"> Address :</td>
                                        <td>
                                        <asp:Label ID="lbl_address" runat="server" ></asp:Label>   
                                           </td>
                                    </tr>
                                        <tr>
                                        <td class="span4"> Landmark :</td>
                                        <td>
                                        <asp:Label ID="landmark" runat="server" ></asp:Label>
                                           </td>
                                    </tr>
                                        <tr>
                                        <td class="span4"> City :</td>
                                        <td>
                                        <asp:Label ID="lbl_city" runat="server"></asp:Label>
                                           </td>
                                    </tr>
                                        <tr>
                                        <td class="span4"> District :</td>
                                        <td>
                                            <asp:Label ID="lbl_Dist" runat="server"></asp:Label></td>
                                    </tr>
                                        <tr>
                                        <td class="span4"> State :</td>
                                        <td>
                                            <asp:Label ID="lbl_state" runat="server"></asp:Label></td>
                                    </tr>
                                        <tr>
                                        <td class="span4"> Pin Code :</td>
                                        <td>
                                            <asp:Label ID="lbl_pincode" runat="server"></asp:Label></td>
                                    </tr>
                                        <tr>
                                        <td class="span4"> Country :</td>
                                        <td>
                                            <asp:Label ID="lbl_country" runat="server" ></asp:Label></td>
                                    </tr>
                                    </tbody>
                                      </table>
                            <hr />
                            
                                 <br />
                              
                                <table class="table table-borderless" style="width:100%;display:none">
                                    <tbody>
                                    <tr>
                                        <td colspan="2" style="text-align:center"><strong>Corporate Office :</strong></td>
                                        
                                    </tr>
                                    <tr>
                                        <td colspan="2" style="text-align:center">
                                            <asp:label id="lbladdress" runat="server"></asp:label>, <asp:label id="lblstate" runat="server"></asp:label>, Pin- <asp:label id="lblpincode" runat="server"></asp:label>
                                            <br />
                                             Tel: <asp:label id="com_phone" runat="server" text="Label"></asp:label>, Email: <asp:label id="lblEmail" runat="server" text="Label"></asp:label>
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
    </form>
</body>
</html>
