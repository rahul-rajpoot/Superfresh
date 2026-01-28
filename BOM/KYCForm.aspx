<%@ Page Title="" Language="C#" MasterPageFile="~/BOM/DynamicMember.master" AutoEventWireup="true" CodeFile="KYCForm.aspx.cs" Inherits="BOA_DownLine_Detail" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="Server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="Server">
    <link rel="stylesheet" type="text/css" href="../assets/gritter/css/jquery.gritter.css" />
    <link rel="stylesheet" type="text/css" href="../assets/uniform/css/uniform.default.css" />
    <link rel="stylesheet" type="text/css" href="../assets/chosen-bootstrap/chosen/chosen.css" />
    <link rel="stylesheet" href="../assets/data-tables/DT_bootstrap.css" />
    <script src="../js/PDFExport/basic.js" type="text/javascript"></script>
    <script src="../js/PDFExport/jquery-ui-1.8.17.custom.min.js" type="text/javascript"></script>
    <script src="../js/PDFExport/jspdf.debug.js" type="text/javascript"></script>
    <script>
        jQuery(document).ready(function () {

        //    alert("Page Under Counstrution");

        });



        //_______________________________________________ Print _________________________________________


        function callPrint() {
            w = window.open("printwelcome.htm?name=KYC Documents Details", "", "location=0,status=1,scrollbars=1,width=1000,height=650");
            w.moveTo(0, 0);
        }
    </script>
    <%--    <script src="../NewFolder1/base64.js" type="text/javascript"></script>
    <script src="../NewFolder1/html2canvas.js" type="text/javascript"></script>
    <script src="../NewFolder1/jquery.base64.js" type="text/javascript"></script>
    <script src="../NewFolder1/jspdf.js" type="text/javascript"></script>
    <script src="../NewFolder1/sprintf.js" type="text/javascript"></script>
    <script src="../NewFolder1/tableExport.js" type="text/javascript"></script>--%>
    <div id="main-content">
        <!-- BEGIN PAGE CONTAINER-->
        <div class="container-fluid">
            <!-- BEGIN PAGE HEADER-->
            <div class="row-fluid">
                <div class="span12">
                    <h3 class="page-title">
                        KYC Form <small>View & Download KYC Form</small>
                    </h3>
                    <ul class="breadcrumb">
                        <li><a href="Default.aspx"><i class="icon-home"></i></a><span class="divider">&nbsp;</span> </li>
                        <li><a href="#">KYC Manager</a><span class="divider">&nbsp;</span> </li>
                        <li><a href="DownLineList.aspx">KYC Form</a><span class="divider-last">&nbsp;</span></li>
                        <li class="pull-right search-wrap">
                            <form class="hidden-phone  hidden" action="MemberSearch.aspx" method="get">
                            <div class="search-input-area">
                                <input id="Quick_member_Serch" class="search-query" type="text" placeholder="Quick Member Search">
                                <i class="icon-search" id="btn_QuickMemberSearch"></i>
                            </div>
                            </form>
                        </li>
                    </ul>
                    <!-- END PAGE TITLE & BREADCRUMB-->
           
                </div>
            </div>

              <div id="errorDiv" runat="server"  visible ="false"  class="alert alert-error">
                        <button data-dismiss="alert" class="close">×</button>
                         <asp:Label ID="lblErrorText" runat="server" EnableViewState="false"></asp:Label>
                    </div>
                     <div id="successDiv" runat="server"  visible ="false"  class="alert alert-success">
                        <button data-dismiss="alert" class="close">×</button>
                         <asp:Label ID="lblSuccessText" runat="server" EnableViewState="false"></asp:Label>
                    </div>
            <div class="row-fluid">
                <div class="span12">
                    <div class="widget">
                        <div class="widget-title">
                            <h4>
                                <i class="icon-credit-card"></i>KYC Form</h4>
                            <span class="tools"><a href="javascript:;" class="icon-download-alt element" data-original-title="Download" data-toggle="tooltip" data-placement="top"></a><a href="javascript:;" class="icon-print element" data-original-title="Print" onclick="callPrint();" data-toggle="tooltip" data-placement="top"></a><a href="javascript:;" class="icon-chevron-down"></a>
                                <!--<a href="javascript:;" class="icon-remove"></a>-->
                            </span>
                        </div>
                        <div class="widget-body">
                            <div class=" ">
                                <div class="text-left span6">
                                    <asp:TextBox runat="server" ID="tbUrl" Style="width: 100%; display: block;" Visible="false"  ></asp:TextBox>
                                    <asp:Button ID="Button1" CssClass="btn btn-success" runat="server" Text="Download KYC" OnClick="Button1_Click" />
                                </div>
                                <div class="text-right span6">
                                <h4>Status :     
                                    <asp:Label ID="lblststus" runat="server" Text="OK"></asp:Label></h4>
                                    <asp:Button ID="Button2" CssClass="btn btn-success" runat="server" Text="Upload KYC Form" Visible="false" OnClick="Button1_Click" />
                                </div>
                            </div>
                            
                            <div class="space15"></div>
                            <div class=" ">
                                <div class="">
                                    <h4>
                                        <asp:Label ID="lbl_headername" runat="server">Upload Documents</asp:Label>
                                       </h4>
                                    <asp:Repeater ID="DocRepeater1" runat="server" onitemdatabound="DocRepeater1_ItemDataBound" onitemcommand="DocRepeater1_ItemCommand" onitemcreated="DocRepeater1_ItemCreated">
                                    <HeaderTemplate>
                                      <table class="table table-borderless table table-striped table-bordered table-advance table-hover">
                                    <thead>
                                     <tr>
                                                <th class="span3">
                                                    Type
                                                </th>
                                                <th class="span3">
                                                    Name 
                                                </th>
                                                  <th class="span3">
                                                   Status
                                                </th>

                                                <th class="span3" style="text-align:left;">
                                                    Upload
                                                </th>
                                            </tr>
                                    </thead>
                                        <tbody>
                                    </HeaderTemplate>
                                    <ItemTemplate>
                                  
                                            <tr>
                                                <td class="span3">
                                            <strong> <asp:Label ID="lblDocname" runat="server" Text='<%# Eval("doc_name") %>'></asp:Label> :  </strong>
                                                </td>
                                                <td class="span3">
                                                  <asp:Label ID="lblfilename" runat="server" Text='<%# Eval("FileName") %>'>No File</asp:Label>    <asp:Label ID="Label1" runat="server" Text='<%# Eval("Size") %>'></asp:Label> KB
                                                </td>
                                                  <td class="span1">
                                                    
                                                      <asp:HiddenField ID="hdstatus" Value='<%# Eval("regno") %>' runat="server" />
                                                      <asp:Image ID="statusImage1" ImageUrl="~/img/correctImg.jpg" Width="32"   runat="server" />
                                                   
                                                </td>

                                                <td class="span5" style="text-align:left;" >
                                                <asp:HiddenField ID="hddocid" runat="server" Value='<%# Eval("docid") %>'  />
                                                                                               <asp:HiddenField ID="hdurl" Value='<%# Eval("url") %>' runat="server" />
                                                                                                         <asp:LinkButton   ID="HLDownload" CommandName="Download" runat="server"><button class="btn btn-mini btn-primary" type="button"><i class="icon-download-alt icon-white"> </i>Download</button></asp:LinkButton>
                                    <a target="_blank"  id="HLview"  runat="server"   ><button class="btn btn-mini btn-inverse" type="button"><i class=" icon-eye-open icon-white"> </i>View File</button></a> 
                                                  <%--  <asp:HyperLink ID="HLview" runat="server" Text="View" ForeColor="Black" >View</asp:HyperLink>--%>
                                                         <asp:FileUpload ID="FileUpload1"   runat="server" />

                                    <asp:Button ID="uploadbtn" CssClass="btn btn-mini  btn-success"  CommandName="upload" CommandArgument='<%# Eval("regno") %>'     runat="server" Text="Upload" />



                                                                                        
<%--                       
                                            
                                               --%>
                                                    
                                                </td>
                                            </tr>
                                             
                                         
                                     
                                    </ItemTemplate>
                                    <FooterTemplate>
                                       </tbody>
                                    </table>
                                    </FooterTemplate>
                                    </asp:Repeater>
                                    
                                </div>
                                <p class="hidden">
                                    fsdfsdfs</p>
                            </div>
                            <asp:Literal runat="server" ID="litError" Mode="PassThrough" Visible="false"></asp:Literal>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>
    <!-- BEGIN JAVASCRIPTS -->
    <!-- Load javascripts at bottom, this will reduce page load time -->
    <!-- ie8 fixes -->
    <!--[if lt IE 9]>
   <script src="js/excanvas.js"></script>
   <script src="js/respond.js"></script>
   <![endif]-->
    <script type="text/javascript" src="../assets/chosen-bootstrap/chosen/chosen.jquery.min.js"></script>
    <script type="text/javascript" src="../assets/uniform/jquery.uniform.min.js"></script>
    <script type="text/javascript" src="../assets/data-tables/jquery.dataTables.js"></script>
    <script type="text/javascript" src="../assets/data-tables/DT_bootstrap.js"></script>
    <script src="../js/scripts.js"></script>
    <!-- END JAVASCRIPTS -->
</asp:Content>
