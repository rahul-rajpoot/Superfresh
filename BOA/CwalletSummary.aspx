<%@ Page Title="" Language="C#" MasterPageFile="~/BOA/adminDynamic.master" AutoEventWireup="true" CodeFile="CwalletSummary.aspx.cs" Inherits="BOA_CwalletSummary" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="Server">
    <!-- start:breadcrumb -->
    <div id="main-content">
        <!-- BEGIN PAGE CONTAINER-->
        <div class="container-fluid">
     <div class="row-fluid">

                <div class="span12">
                    <h3 class="page-title">
                        <asp:Label ID="lblMain" runat="server"></asp:Label> <small></small>
                    </h3>
                       <ul class="breadcrumb">
                        <li><a href="Default.aspx"><i class="icon-home"></i></a><span class="divider">&nbsp;</span>
                        </li>
                        <li><a href="#">Wallet Summary</a><span class="divider">&nbsp;</span></li>
                        <li><a href="DispatchForm.aspx"><asp:Label ID="lblSubMain" runat="server"></asp:Label></a><span class="divider-last">&nbsp;</span></li>
                        <li class="pull-right search-wrap">
                            <div class="search-input-area">
                                <input id="Quick_member_Serch" class="search-query" placeholder="Quick Member Search"
                                    type="text">
                                <i class="icon-search" id="btn_QuickMemberSearch"></i>
                            </div>
                        </li>
                    </ul>
                </div>
            </div>
            <div class="widget-body">
   
          <div class="panel" style="min-height: 200px;">
                    <div class="panel-body">
                        <div class="row-fluid">
                            <div class="col-sm-12">
                                <h4 class="title-store">
                                    <strong><i class="icon  icon-briefcase" style="vertical-align: middle; ">
                                    </i>&nbsp; <a style="font-size: 15px; vertical-align: middle" href="javascript:return;">
                                        Wallet Status :</a>&nbsp;&nbsp;&nbsp;<label class="label label-info" id="Label18">0.00
                                            </label></strong>
                                </h4>
            <div class="span4" style="margin-left:0px">
              
                            <div class="col-sm-12">
                           
                                <table class="table table-borderless" style="font-size: 9pt">
                                    <tbody>
                                        <tr  >
                                            <td class="span4">
                                                <label id="txtmpayout1" runat="server">
                                                    </label> 
                                            </td>
                                            <td>
                                               <label id="Label29">0.00
                                                    </label> 
                                            </td>
                                        </tr>
                                        <tr  >
                                            <td class="span4">
                                               <label id="txtmpayout2" runat="server">
                                                    </label> 
                                            </td>
                                            <td>
                                                <label id="Label12">
                                                    0.00</label>
                                            </td>
                                        </tr>
                                        <tr  >
                                            <td class="span4">
                                               <label id="txtmpayout3" runat="server">
                                                    </label> 
                                            </td>
                                            <td>
                                                <label id="Label13">
                                                    0.00</label>
                                            </td>
                                        </tr>
                                        <tr  >
                                            <td class="span4">
                                               <label id="txtmpayout4" runat="server">
                                                    </label> 
                                            </td>
                                            <td>
                                                <label id="Label14">
                                                    0.00</label>
                                            </td>
                                        </tr>
                                        
                                       
                                    </tbody>
                                </table>
                            </div>
                       
            </div>
            <div class="span4">
               
                            <div class="col-sm-12">
                              <table class="table table-borderless" style="font-size: 9pt">
                                    <tbody>
                                        <tr  >
                                            <td class="span4">
                                               <label id="txtmpayout5" runat="server">
                                                    </label> 
                                            </td>
                                            <td>
                                                <a target="_blank" href="Statement.aspx?id=CASHBACK">
                                                    <label id="Label10">
                                                        0.00</label></a>
                                            </td>
                                        </tr>
                                        <tr  >
                                            <td class="span4">
                                              <label id="txtmpayout6" runat="server">
                                                    </label> 
                                            </td>
                                            <td>
                                                <label id="Label17">
                                                    0.00</label>
                                            </td>
                                        </tr>
                                        <tr  >
                                            <td class="span4">
                                               <label id="txtmpayout7" runat="server">
                                                    </label> 
                                            </td>
                                            <td>
                                                <label id="Label19">
                                                    0.00</label>
                                            </td>
                                        </tr>
                                        <tr  >
                                            <td class="span4">
                                               <label id="txtmpayout8" runat="server">
                                                    </label> 
                                            </td>
                                            <td>
                                                <label id="Label20">
                                                    0.00</label>
                                            </td>
                                        </tr>
                                        
                                        
                                    </tbody>
                                </table>
                             
                            </div>
                        
            </div>
            <div class="span4">
             
                            <div class="col-sm-12">
                             <table class="table table-borderless" style="font-size: 9pt">
                                    <tbody>
                                        <tr  >
                                            <td class="span4">
                                               <label id="txtmpayout9" runat="server">
                                                    </label> 
                                            </td>
                                            <td>
                                                <a target="_blank" href="Statement.aspx?id=CASHBACK">
                                                    <label id="Label23">
                                                        0.00</label></a>
                                            </td>
                                        </tr>
                                        <tr  >
                                            <td class="span4">
                                                <label id="txtmpayout10" runat="server">
                                                    </label> 
                                            </td>
                                            <td>
                                                <label id="Label24">
                                                    0.00</label>
                                            </td>
                                        </tr>
                                        <tr  >
                                            <td class="span4">
                                               <label id="txtmpayout11" runat="server">
                                                    </label> 
                                            </td>
                                            <td>
                                                <label id="Label25">
                                                    0.00</label>
                                            </td>
                                        </tr>
                                        <tr  >
                                            <td class="span4">
                                               <label id="Label44">
                                                    </label> 
                                            </td>
                                            <td>
                                                <label id="Label26">
                                                    </label>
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
    <div class="widget-body">
    
        <div class="span4">
           
            <div class="panel" style="height: 250px;">
                <div class="panel-body">
                    <div class="row-fluid">
                        <div class="col-sm-12">
                            <h4 class="title-store">
                                <strong><i class="icon icon-bar-chart" style="vertical-align: middle; ">
                                </i>&nbsp;<a style="font-size: 15px; vertical-align: middle" href="javascript:return;">Last
                                    5 C-wallet Debits </a></strong>
                                <hr style="margin: 5PX 0PX" />
                            </h4>
                            <table class="table table-borderless">
                                <thead>
                                    <tr>
                                        <td>
                                            <strong>#</strong>
                                        </td>
                                        <td>
                                            <strong>Date</strong>
                                        </td>
                                        <td>
                                            <strong>Particular</strong>
                                        </td>
                                        <td>
                                            <strong>Debits</strong>
                                        </td>
                                    </tr>
                                </thead>
                                <tbody id="repMsg">
                                </tbody>
                            </table>
                        </div>
                    </div>
                </div>
            </div>
          
        </div>
        <div class="span4">
           
            <div class="panel" style="height: 250px;">
                <div class="panel-body">
                    <div class="row-fluid">
                        <div class="col-sm-12"  >
                            <h4 class="title-store">
                                <strong><i class="icon icon-gift" style="vertical-align: middle; ">
                                </i><a style="font-size: 15px; vertical-align: middle" href="javascript:return;">Last
                                    5 C-wallet Credits</a>&nbsp;&nbsp;&nbsp; </strong>
                                <hr style="margin: 5PX 0PX" />
                            </h4>
                            <div class="span12 " style="  text-align: center; font-size: 16; font-weight: bold;
                                vertical-align: middle; width: 100%;">
                                   <table class="table table-borderless">
                                <thead>
                                    <tr>
                                        <td>
                                            <strong>#</strong>
                                        </td>
                                        <td>
                                            <strong>Date</strong>
                                        </td>
                                        <td>
                                            <strong>Particular</strong>
                                        </td>
                                        <td>
                                            <strong>Credits</strong>
                                        </td>
                                    </tr>
                                </thead>
                                <tbody id="Tbody1">
                                </tbody>
                            </table>

                                </div>
                           
                        </div>
                    </div>
                </div>
            </div>
         <div class="panel" style="height: 250px;">
                <div class="panel-body">
                    <div class="row-fluid">
                        <div class="col-sm-12"  >
                            <h4 class="title-store">
                                <strong><i class="icon icon-gift" style="vertical-align: middle; ">
                                </i><a style="font-size: 15px; vertical-align: middle" href="javascript:return;">Last
                                    5 P-wallet Credits</a>&nbsp;&nbsp;&nbsp; </strong>
                                <hr style="margin: 5PX 0PX" />
                            </h4>
                            <div class="span12 " style="  text-align: center; font-size: 16; font-weight: bold;
                                vertical-align: middle; width: 100%;">
                                   <table class="table table-borderless">
                                <thead>
                                    <tr>
                                        <td>
                                            <strong>#</strong>
                                        </td>
                                        <td>
                                            <strong>Date</strong>
                                        </td>
                                        <td>
                                            <strong>Particular</strong>
                                        </td>
                                        <td>
                                            <strong>Credits</strong>
                                        </td>
                                    </tr>
                                </thead>
                                <tbody id="Tbody2">
                                </tbody>
                            </table>

                                </div>
                           
                        </div>
                    </div>
                </div>
            </div>
        </div>
        <div class="span4">
            <div class="panel" style="height: 250px;">
                <div class="panel-body">
                    <div class="row-fluid">
                        <div class="col-sm-12">
                            <h4 class="title-store">
                                <strong><i class="icon icon-pushpin" style="vertical-align: middle; ">
                                </i><a style="font-size: 15px; vertical-align: middle" href="javascript:return;">Last
                                    5 P-Wallet Debits</a>&nbsp;&nbsp;&nbsp;</strong>
                                <hr style="margin: 5PX 0PX" />
                            </h4>
                            <table class="table table-borderless">
                                <thead>
                                    <tr>
                                        <td>
                                            <strong>#</strong>
                                        </td>
                                        <td>
                                            <strong>Date</strong>
                                        </td>
                                        <td>
                                            <strong>Particular</strong>
                                        </td>
                                        <td>
                                            <strong>Debits</strong>
                                        </td>
                                    </tr>
                                </thead>
                                <tbody id="repMsgDebit">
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
    <script type="text/javascript" src="../assets/chosen-bootstrap/chosen/chosen.jquery.min.js"></script>
    <script type="text/javascript" src="../assets/uniform/jquery.uniform.min.js"></script>
    <script type="text/javascript" src="../assets/data-tables/jquery.dataTables.js"></script>
    <script type="text/javascript" src="../assets/data-tables/DT_bootstrap.js"></script>
    <script type="text/javascript" src="../assets/bootstrap-datepicker/js/bootstrap-datepicker.js"></script>
    <script type="text/javascript" src="../assets/bootstrap-daterangepicker/date.js"></script>
    <script type="text/javascript" src="../assets/bootstrap-daterangepicker/daterangepicker.js"></script>
    <script src="../js/scripts.js"></script>
    <script type="text/javascript" src="../assets/chosen-bootstrap/chosen/chosen.jquery.min.js"></script>
    <script type="text/javascript" src="../assets/uniform/jquery.uniform.min.js"></script>
    <script type="text/javascript" src="../assets/data-tables/jquery.dataTables.js"></script>
   
</asp:Content>

