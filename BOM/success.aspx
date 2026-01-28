<%@ Page Title="" Language="C#" MasterPageFile="~/BOM/CustomerMaster.master" AutoEventWireup="true" CodeFile="success.aspx.cs" Inherits="BOM_success" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
     <link href="http://ajax.googleapis.com/ajax/libs/jqueryui/1.8.1/themes/base/jquery-ui.css" rel="stylesheet" type="text/css"/>
    <script type="text/javascript" src="http://ajax.googleapis.com/ajax/libs/jqueryui/1.8.1/jquery-ui.min.js"></script>  
     <!-- PAGE SPECIFIC SCRIPTS -->
    <link rel="stylesheet" type="text/css" href="../assets/gritter/css/jquery.gritter.css" />
    <link rel="stylesheet" type="text/css" href="../assets/uniform/css/uniform.default.css" />
    <link rel="stylesheet" href="../assets/data-tables/DT_bootstrap.css" />
</asp:Content>
 <asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="Server">
    <div id="main-content">
        <!-- BEGIN PAGE CONTAINER-->
        <div class="container-fluid">
            <!-- BEGIN PAGE HEADER-->
            <div class="row-fluid">
                <div class="span12">
                    <h3 class="page-title">
                        Success Account <small></small>
                    </h3>
                    <ul class="breadcrumb">
                        <li><a href="Default.aspx"><i class="icon-home"></i></a><span class="divider">&nbsp;</span></li>
                        <li><a href="#">Epin Manager</a> <span class="divider">&nbsp;</span></li>
                        <li><a href="#">Success account</a><span class="divider-last">&nbsp;</span></li>
                        
                    </ul>
                </div>
            </div>
          
              <div class="row-fluid">

                               <div class="widget">
                                                           
                                     <div class="widget-body" >

                                                                

                                            <div class="container text-center">
                                                      <center><img src="images/48px-Commons-emblem-success.svg.png" width="50px" /> </center>
                                                         <h1>Thank You <span id="name"></span></h1>
                                                            <br />
                                                    <div style="padding: 0 251px;">
                                               <p style="text-align:center;"> <b>Congratulation !! Your Account  has been activated successfully.</b> </p>
                                                                            
                                                               
                              
                                                                  
                                          <div class="clear_fix "></div>
                                                                              
                                                                                
                                                                                

                             <table style="border: 1px solid #ddd; box-shadow: inset 0px 0px 12px #CCC; width: 100%;
                            margin-top: 30px; background-color: black; font-family: Verdana; font-size: 5px;">
                            <tr>
                                <td>
                                &nbsp;
                                </td>
                                 </tr>
                                 </table>
                          
        
       
          
        </div>
        <!-- END PAGE CONTAINER-->
    </div>

         </div>
        </div>
       </div>
        </div></div>

</asp:Content>

