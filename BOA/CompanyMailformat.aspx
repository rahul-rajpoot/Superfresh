<%@ Page Title="" Language="C#" MasterPageFile="~/BOA/AdminMaster.master" AutoEventWireup="true" CodeFile="CompanyMailformat.aspx.cs" Inherits="BOA_CompanyMailformat" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
    <link rel="stylesheet" type="text/css" href="../assets/uniform/css/uniform.default.css" />
<link rel="stylesheet" type="text/css" href="../assets/bootstrap-wysihtml5/bootstrap-wysihtml5.css" />
   <link rel="stylesheet" href="../assets/data-tables/DT_bootstrap.css" />
   <script type="text/javascript" src="../assets/bootstrap-wysihtml5/wysihtml5-0.3.0.js"></script> 
   <script type="text/javascript" src="../assets/bootstrap-wysihtml5/bootstrap-wysihtml5.js"></script>
  
   <script src="../assets/fancybox/source/jquery.fancybox.pack.js"></script>
    <style>
        ul.wysihtml5-toolbar {
            display: none;
        }
    </style>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">
     
   <div id="main-content">
        <!-- BEGIN PAGE CONTAINER-->
        <div class="container-fluid">
        
        <div class="row-fluid">
           
            <%--  Password Changed Popup Begin--%>
            <div >
                <div >                 
                    <h4 >Preview Mail Formate <asp:Label ID="lbltitle" runat="server"></asp:Label></h4>
                   
                </div>
                <div >
                    <div class="row-fluid">
                        <div class="span12">
                            <div class="widget">

                                <div class="span6">

                                    <div class="PreviewPrimary"><label>Subject:  <asp:Label ID="lblsubject" runat="server"></asp:Label></label>
                                        
                                    </div>
                                    <div class="PreviewSecondary"><asp:Label ID="datee" runat="server"></asp:Label></div>
                                    <div class="PreviewInfo">
                                        <div class="PreviewSecondary">
                                            <span class="PreviewLabel">From:</span>
                                            <span class="PreviewPopup" email="sushil@gmail.com">
                                                <span class="clickable ClickableEmail inactive">XXX@gmail.com</span></span>
                                        </div>
                                        <div class="PreviewSecondary">
                                            <span class="PreviewLabel">To:</span>
                                            <span class="PreviewPopup" >
                                                <span  class="clickable ClickableEmail inactive">YYY@Company.in</span>
                                            </span>
                                        </div>
                                    </div>
                                </div>
                                <div class="span6">
                                    <a href="#" class="full-view" title="View in a new window"><span class="icon full-view"></span></a>
                                    
                                </div>
                            </div>

                        </div>
                    </div>
                    <div class="row-fluid">
                        <div class="span12">

                            <div  class="ContentDiv" style="height: 127px;">


                                <table style="padding-left: 15px; border-right: #000000 1px solid; border-top: #000000 1px solid; font-size: 15px; border-left: #000000 1px solid; width: 90%; border-bottom: #000000 1px solid">
                                    <tbody>
                                        <tr>
                                            <td></td>
                                        </tr>
                                        <tr>
                                            <td  style="color: white;">
                                                <img src="../img/logo.png" alt="logo" style="max-width: 34%;text-align:center;"></td>
                                        </tr>
                                        <tr>
                                            <td>
                                                <asp:Label runat="server" ID="ltrlheadermessage"></asp:Label>
                                               
                                            </td>
                                        </tr>
                                        <tr>
                                            <td>
                                                 <asp:Literal runat="server" ID="ltrljoining" Visible="false"></asp:Literal>
                                                   <asp:Literal runat="server" ID="ltrlforgate_pass" visible="false"></asp:Literal>
                                                <asp:Literal runat="server" ID="ltrlPurchage" Visible="false"></asp:Literal>
                                                <asp:Literal runat="server" ID="ltrlconfirmationorder" visible="false"></asp:Literal>
                                                <asp:Literal runat="server" ID="ltrlEnquary" Visible="false"></asp:Literal>
 <br />
                                            </td>
                                        </tr>
                                         <tr >
                                            <td class="controls">
                                                
                                        <asp:textbox TextMode="MultiLine" class="span12 wysihtml5" rows="12" Enabled="false" id="txtbodymessage" runat="server"></asp:textbox>
                                    </td>
                                        </tr>
                                       
                                    </tbody>
                                </table>

                            </div>
                        </div>
                    </div>
                    <div style="margin-top: 525px;">
                        Thank & Regards
              <div class="controls">
                  <asp:Label ID="companyname" runat="server"></asp:Label>
              </div>
                    </div>

                </div>

            </div>
            <%--  Password Change Popup End--%>
        </div></div>
       

       </div>
      <script type="text/javascript" src="../assets/uniform/jquery.uniform.min.js"></script>
</asp:Content>

