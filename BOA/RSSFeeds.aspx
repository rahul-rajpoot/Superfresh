<%@ Page Title="" Language="C#" MasterPageFile="~/BOA/adminDynamic.master" AutoEventWireup="true" CodeFile="RSSFeeds.aspx.cs" Inherits="BOA_RSSFeeds" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="Server">
   
       
 
       <link rel="stylesheet" type="text/css" href="../assets/gritter/css/jquery.gritter.css" />
       <link rel="stylesheet" type="text/css" href="../assets/uniform/css/uniform.default.css" />
      <link rel="stylesheet" type="text/css" href="../assets/chosen-bootstrap/chosen/chosen.css" />
      <link rel="stylesheet" type="text/css" href="../assets/bootstrap-daterangepicker/daterangepicker.css" />
      <link rel="stylesheet" href="../assets/data-tables/DT_bootstrap.css" />
      <script src="../js/uplodify/jquery.uploadify.js" type="text/javascript"></script>
      <link rel="stylesheet" href="../assets/data-tables/DT_bootstrap.css" />
      <link href="../assets/fancybox/source/jquery.fancybox.css" rel="stylesheet">
     <script src="../assets/chosen-bootstrap/chosen/chosen.jquery.min.js" type="text/javascript"></script>
     <link rel="stylesheet" type="text/css" href="../assets/chosen-bootstrap/chosen/chosen.css" />
     <link rel="stylesheet" type="text/css" href="../assets/uniform/css/uniform.default.css" />
    <style>
        .DisplayNone
        {
            display: none;
        }
     
    </style>
    <script>
        function AddProduct() {

            $('#fileuploadDiv').removeClass('DisplayNone');
            $("#Button4").hide();
            $("#Button2").show();
            return false;
        }
        function ProductmangeBox() {

         
            $('#ManageProductBox').removeClass('DisplayNone');
            $("#btn_add").show();
            return false;
        }

        $(document).ready(function () {

            $("#Button4").show();
            $("#Button2").show();
            $("#btn_add").show();
            $('#ManageProductBox').addClass('DisplayNone');
            $('#fileuploadDiv').addClass('DisplayNone');
        })
        </script>
        <script>


            function validate_FeedDetails() {
                var feedchannel = "";
                var feedtilte = "";
                var feedDescription = "";
                var feedlink = "";
                var feedpublishdate = "";

                var feedchannel = $("#<%=dropchannel.ClientID%>").val();
               var feedtilte = $("#<%=txttitles.ClientID%>").val();
               var feedlink = $("#<%=txtlink.ClientID%>").val();
               var feedDescription = $("#<%=txtdescption.ClientID%>").val();
               if (feedchannel.length <= 0) {
                $('html, body').animate({ scrollTop: 0 }, '0.2');
                $('#error_Div2').html("<button data-dismiss='alert' class='close'>×</button><strong>* </strong> Select channel.!!");
                $('#error_Div2').removeClass().addClass("alert alert-error");
                $('#error_Div2').show();
                return false;
               }
              if (feedtilte.length <= 0) {
                $('html, body').animate({ scrollTop: 0 }, '0.2');
                $('#error_Div2').html("<button data-dismiss='alert' class='close'>×</button><strong>* </strong>Please Enter Title.!!");
                $('#error_Div2').removeClass().addClass("alert alert-error");
                $('#error_Div2').show();
                return false;
            }

            if (txtlink.length <= 0) {
                $('html, body').animate({ scrollTop: 0 }, '0.2');
                $('#error_Div2').html("<button data-dismiss='alert' class='close'>×</button><strong>* </strong>Please Enter Description.!!");
                $('#error_Div2').removeClass().addClass("alert alert-error");
                $('#error_Div2').show();
                return false;
            }

             if (feedDescription.length <= 0) {
                $('html, body').animate({ scrollTop: 0 }, '0.2');
                $('#error_Div2').html("<button data-dismiss='alert' class='close'>×</button><strong>* </strong>Please Enter Description.!!");
                $('#error_Div2').removeClass().addClass("alert alert-error");
                $('#error_Div2').show();
                return false;
            }
        
                return true;
            }



           
       

        </script>
          <script>


              function validate_createchannel() {
                  var channel = "";
                  var chantilte = "";
                  var chanDescription = "";
                  var chanlink = "";
                  var chancoprit = "";

                  var channel = $("#<%=txtchann.ClientID%>").val();
                  var chantilte = $("#<%=txttitle.ClientID%>").val();
                  var chanDescription = $("#<%=txtdesc.ClientID%>").val();
                  var chanlink = $("#<%=txtlink1.ClientID%>").val();
                  var chancoprit = $("#<%=txtpubishdate.ClientID%>").val();
                  if (channel.length <= 0) {
                      $('html, body').animate({ scrollTop: 0 }, '0.2');
                      $('#error_Div2').html("<button data-dismiss='alert' class='close'>×</button><strong>* </strong> Please Enter Channel.!!");
                      $('#error_Div2').removeClass().addClass("alert alert-error");
                      $('#error_Div2').show();
                      return false;
                  }
                  if (chantilte.length <= 0) {
                      $('html, body').animate({ scrollTop: 0 }, '0.2');
                      $('#error_Div2').html("<button data-dismiss='alert' class='close'>×</button><strong>* </strong>Please Enter Title.!!");
                      $('#error_Div2').removeClass().addClass("alert alert-error");
                      $('#error_Div2').show();
                      return false;
                  }
                  if (chanDescription.length <= 0) {
                      $('html, body').animate({ scrollTop: 0 }, '0.2');
                      $('#error_Div2').html("<button data-dismiss='alert' class='close'>×</button><strong>* </strong>Please Enter Description.!!");
                      $('#error_Div2').removeClass().addClass("alert alert-error");
                      $('#error_Div2').show();
                      return false;
                  }
                  if (chanlink.length <= 0) {
                      $('html, body').animate({ scrollTop: 0 }, '0.2');
                      $('#error_Div2').html("<button data-dismiss='alert' class='close'>×</button><strong>* </strong>Please Enter Link.!!");
                      $('#error_Div2').removeClass().addClass("alert alert-error");
                      $('#error_Div2').show();
                      return false;
                  }
                  if (chancoprit.length <= 0) {
                      $('html, body').animate({ scrollTop: 0 }, '0.2');
                      $('#error_Div2').html("<button data-dismiss='alert' class='close'>×</button><strong>* </strong>Please Enter Copyright.!!");
                      $('#error_Div2').removeClass().addClass("alert alert-error");
                      $('#error_Div2').show();
                      return false;
                  }

                  return true;
              }



           
       

        </script>
    
    <script>
        //_______________________________________________ Print _________________________________________


        function callPrint() {
            w = window.open("printwelcome.htm?name=RSS Details", "", "location=0,status=1,scrollbars=1,width=1000,height=650");
            w.moveTo(0, 0);
        }
 
</script>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="Server">

    <!-- BEGIN PAGE -->
    <div id="main-content">
        <!-- BEGIN PAGE CONTAINER-->
        <div class="container-fluid">
            <!-- BEGIN PAGE HEADER-->
            <div class="row-fluid">
                <div class="span12">
                    <h3 class="page-title">
                        Manage Category <small>Manage your Category</small>
                    </h3>
                    <ul class="breadcrumb">
                        <li><a href="Default.aspx"><i class="icon-home"></i></a><span class="divider">&nbsp;</span> </li>
                        <li><a href="#">Product Manager</a><span class="divider">&nbsp;</span></li>
                        <li><a href="CategoryManage.aspx">Manage Channel</a><span class="divider-last">&nbsp;</span></li>
                        <li class="pull-right search-wrap">
                            <form class="hidden-phone" action="MemberSearch.aspx" method="get">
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
            <!-- END PAGE HEADER-->
            <!--Enter Evoucher -->
           
            <div id="errorT" runat="server">
            </div>
                  <div id="error_Div2">
                </div>
                <div id="error_bal">
                </div>
           <div id="forge-errorDiv"> </div>
            <div id="errorDiv" runat="server" style="display:none"  class="alert alert-error">
                        <button data-dismiss="alert" class="close">×</button>
                         <asp:Label ID="lblErrorText" runat="server" EnableViewState="false"></asp:Label>
                    </div>
     
            <div class="row-fluid">
                <div class="span12 sortable">
                    <div class="widget">
                        <div class="widget-title">
                            <h4>
                                <i class="icon-edit"></i>Creat  Channel</h4>
                            <span class="tools"><a href="javascript:;" id="A1" class="icon-chevron-down"></a></span>
                        </div>
                        <div class="widget-body" id="ManageProductBox">
                            <div class="widget-body  form-horizontal">
                     
                                    
                                    <div class="span6">
                                    <div id="div1" class="control-group">
                                        <label class="control-label">
                                            Channel </label>
                                        <div class="controls input-icon">
                                           <asp:TextBox ID="txtchann" runat="server"></asp:TextBox>
                                        </div>
                                    </div>

                                  <div id="div_border_add" class="control-group">
                                        <label class="control-label">
                                            Description</label>
                                      <div class="controls input-icon">
                                  <asp:TextBox ID="txtdesc" runat="server" TextMode="MultiLine"></asp:TextBox>
                                        <span id="span2" data-original-title="Enter Valid Description" class="tooltips"><i id="i2"></i>   
                                        </div>
                                    </div>
                                      
                                          <div class="control-group">
                                        <label class="control-label">
                                       Copyright
                                        </label>
                                        <div class="controls">
                                       <asp:TextBox ID="txtpubishdate" runat="server"></asp:TextBox>
                                        </div>
                             
                                </div>
                                    
                    </div>
                                
                          <div  class="span6">
                                    <div id="div_border_bcode" class="control-group">
                                        <label class="control-label">
                                            Title</label>
                                        <div class="controls input-icon">
                                            <asp:TextBox ID="txttitle" runat="server"></asp:TextBox>
                                            <span id="span_id_bcode" data-original-title="Enter Valid Product Code" class="tooltips"><i id="icon_id_bcode"></i>
                                        </div>
                                    </div>
                                
                                 <div id="div2" class="control-group">
                                        <label class="control-label">
                                            Link</label>
                                        <div class="controls input-icon">
                                          <asp:TextBox ID="txtlink1" runat="server"></asp:TextBox>
                                     
                                            
                                        </div>
                                    </div>
                                    </div>
                       
                                <div class="span12 center" align="center">
                                   
                              
                                    <button class="btn btn-success" type="button" ID="btnchannel" runat="server"   onclick="if (!validate_createchannel()) {return false;}" onserverclick="btnchannel_Click"> <i class="icon-plus icon-white"></i>Submit</button>
                                </div>
                                <br clear="all">
                                <p align="center" id="progressbar">
                                </p>
                                <p align="center">
                                </p>
                            </div>
                        </div>
                    </div>
                </div>
                </div>
                <div class="row-fluid">
                <div class="span12 sortable">
                    <div class="widget">
                        <div class="widget-title">
                            <h4>
                                <i class="icon-edit"></i> Add Feeds</h4>
                            <span class="tools"><a href="javascript:;" id="A2" class="icon-chevron-down"></a></span>
                        </div>
                        <div class="widget-body" id="fileuploadDiv">
                            <div class="widget-body  form-horizontal">
                            <div class="span6">
                          
                                       <div id="div3" class="control-group">
                                        <label class="control-label">
                                           Channel</label>
                                        <div class="controls input-icon">
                                          <asp:DropDownList ID="dropchannel" runat="server">
                                   
                                         </asp:DropDownList>
                                         
                                        </div>
                                    </div>
                                       
                                 <div id="div8" class="control-group">
                                        <label class="control-label">
                                            Link</label>
                                        <div class="controls input-icon">
                                        <asp:TextBox ID="txtlink" runat="server"></asp:TextBox>
                                            
                                        </div>
                                    </div>
                                    </div>
                                  

                              
                                
                                    
                        
                                
                             
                                    <div id="div7" class="control-group">
                                        <label class="control-label">
                                            Title</label>
                                        <div class="controls input-icon">
                                            <asp:TextBox ID="txttitles" runat="server"></asp:TextBox>
                                         
                                        </div>
                                    </div>
                     
                            
                           
                                      <div id="div5" class="control-group">
                                        <label class="control-label">
                                            Description</label>
                                      <div class="controls input-icon">
                                    <asp:TextBox ID="txtdescption" runat="server" TextMode="MultiLine" class="span12 wysihtml5" ></asp:TextBox>
                                       
                                        </div>
                                    </div>
                                 


                            
                                  <div class="span12 center" align="center">
                                   <asp:Label ID="lblMessage" runat="server" ForeColor="Red" 
                                          EnableViewState="False"></asp:Label>          
                                        <button class="btn btn-success" type="button" ID="btn1" runat="server"   onclick="if (!validate_FeedDetails()) {return false;}" onserverclick="btn1_Click"> <i class="icon-plus icon-white"></i>Submit</button>

                                    <button class="btn btn-info" type="button" id="Button4" onclick="javascrip:updateProduct();" tabindex="10">
                                        <i class="icon-refresh icon-white"></i>Update</button>
                                  </div>
                          
                                <br clear="all">
                                <p align="center" id="p1">
                                </p>
                                <p align="center">
                                </p>
                            </div>
                        </div>
                    </div>
                </div>
                </div>
                <!-- END Enter Evoucher -->
                <br clear="all">
           
                <!-- Deposit In Account CONTENT -->
                <div class="row-fluid">
                    <div class="span12">
                        <div class="widget">
                            <div class="widget-title">
                                <h4>
                                    <i class="icon-list-ol"></i>Feeds Details 
                                </h4>
                                <span class="tools"><a href="javascript:;" class="icon-download-alt element" data-original-title="Download" data-toggle="tooltip" data-placement="top"></a><a href="javascript:;" class="icon-print element" data-original-title="Print" onclick="callPrint();" data-toggle="tooltip" data-placement="top"></a><a href="javascript:;" class="icon-chevron-down"></a>
                                    <!--<a href="javascript:;" class="icon-remove"></a>-->
                                </span>
                            </div>
                            <div class="widget-body" id="printT">
                                <div class="clearfix">
                                    <div class="btn-group" style="float:right;">
                                        <button id="Button3" onclick="return ProductmangeBox();" class="btn green">
                                            Create channel <i class="icon-plus"></i>
                                        </button>
                                    </div>
                                      <div class="btn-group" style="float:left;">
                                        <button id="Button1" onclick="return AddProduct() ;" class="btn green">
                                            Add Feeds <i class="icon-plus"></i>
                                        </button>
                                    </div>
                                </div>
                                <div class="space15">
                                </div>
                                  <asp:Repeater ID="repeater1" runat="server"  
                      >
                        <HeaderTemplate>
                            <table class="table table-striped table-hover" id="example">
                                <thead>
                                        <tr>
                                        
                                        <th width="5%">
                                        #
                                        </th>
                                        <th width="25%">
                                        Title
                                        </th>
                                        <th width="40%">
                                          Description
                                       
                                        </th>
                                         <th class="hidden-phone" width="15%">
                                           Link
                                        </th>
                                        <th class="hidden-phone" width="15%">
                                          Published Date
                                        </th>
                                     
                                    </tr>
                                </thead>
                               </HeaderTemplate>
                               <ItemTemplate>
                            <tr>
                                <td>
                                    <%# Container.ItemIndex+1 %>
                                </td>
                                <td>
                                    <%#Eval("Title")%>
                                </td>
                                 <td>
                                    <%#Eval("Description")%>
                                </td>
                                <td class="hidden-phone">
                                    <%#Eval("Link")%>
                                </td>
                                 <td class="hidden-phone">
                                    <%#Eval("PublishedDate")%>
                                </td>
                            
                               
                            
                            </tr>
                        </ItemTemplate>
                        <FooterTemplate>
                             </table>
                                   
    
                        </FooterTemplate>
                    </asp:Repeater>
                            </div>
                        </div>
                    </div>
                </div>
                <div id="myModal2" class="modal hide fade" tabindex="-1" role="dialog" aria-labelledby="myModalLabel2" aria-hidden="true">
                    <div class="modal-header">
                        <button type="button" class="close" data-dismiss="modal" aria-hidden="true">
                            ×</button>
                        <h3 id="myModalLabel2">
                            Change Product Status</h3>
                    </div>
                    <div class="modal-body">
                        <p>
                            Are you sure you want to change the status.</p>
                    </div>
                    <div class="modal-footer">
                        <button data-dismiss="modal" class="btn btn-primary" onclick="UpdateConfirmation();">
                            OK</button>
                    </div>
                </div>
                <!-- END Deposit In Account CONTENT -->
                <%--Success Div Begin--%>
                <%--  Success Div End--%>
            </div>
            <!-- END PAGE CONTAINER-->
        </div>
        <!-- END PAGE -->
        <!-- END FOOTER -->
        <!-- BEGIN JAVASCRIPTS -->
        <!-- Load javascripts at bottom, this will reduce page load time -->
        <!-- PAGE SPECIFIC JS ENDS -->
           <script type="text/javascript" src="../assets/chosen-bootstrap/chosen/chosen.jquery.min.js"></script>
    <script type="text/javascript" src="../assets/uniform/jquery.uniform.min.js"></script>
    <script type="text/javascript" src="../assets/data-tables/jquery.dataTables.js"></script>
    <script type="text/javascript" src="../assets/data-tables/DT_bootstrap.js"></script>
    <script type="text/javascript" src="../assets/bootstrap-datepicker/js/bootstrap-datepicker.js"></script>
    <script type="text/javascript" src="../assets/bootstrap-daterangepicker/date.js"></script>
    <script type="text/javascript" src="../assets/bootstrap-daterangepicker/daterangepicker.js"></script>
    <script src="../js/scripts.js"></script>
        <!-- END JAVASCRIPTS -->
    </div>
    </span></span></span>
    </span></span>
</asp:Content>
