<%@ Page Title="" Language="C#" MasterPageFile="~/BOM/newMaster.master" AutoEventWireup="true" CodeFile="payMaintenance.aspx.cs" Inherits="BOM_payMaintenance" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
        <link href="http://ajax.googleapis.com/ajax/libs/jqueryui/1.8.1/themes/base/jquery-ui.css"
        rel="stylesheet" type="text/css" />
    <%-- <script type="text/javascript" src="http://ajax.googleapis.com/ajax/libs/jquery/1.4.2/jquery.min.js"></script>  --%>
    <script type="text/javascript" src="http://ajax.googleapis.com/ajax/libs/jqueryui/1.8.1/jquery-ui.min.js"></script>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">
    <div class="app-content content">
        <div class="content-wrapper">
             <div class="content-header row">
                  <div class="content-header-left col-md-8 col-12 mb-2 breadcrumb-new">
                    <h3 class="content-header-title mb-0 d-inline-block">
                        Maintenance Fee
                        <br />
                        <small>pay your backoffice maintenance fee</small>
                    </h3>
                      
                    <div class="row breadcrumbs-top d-inline-block">
                      <div class="breadcrumb-wrapper col-12">
                        <ol class="breadcrumb">
                          <li class="breadcrumb-item"><a href="Default.aspx">Home</a>
                          </li>
                          <li class="breadcrumb-item"><a href="#">Shop </a>
                          </li>
                          <li class="breadcrumb-item active"><a href="#"> Maintenance Fee</a>
                          </li>
                        </ol>
                      </div>
                    </div>
                  </div>
          
                </div>


      <div class="content-body" runat="server" id="Div1"><!-- eCommerce statistic --> 
        <!-- Basic Horizontal Timeline -->
        <div class="row match-height">
           <div class="col-sm-12">
              <div class="card">
                <div class="card-header">
              <h4 class="card-title"><i class="la la-bank"></i> Pay Maintenance Fee</h4>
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

                <div class="card-content collpase show">
              <div class="card-body card-bodyother">
                  <div class="row" runat="server" id="errordiv">
                       
                  </div>
                  <div class="row">
                      <div class="form-group mb-2 col-sm-6">
                            <!--Border Color-->
                            <label class="control-label">Balance $</label>
                            <div class="input-icon">
                                <input class="form-control" id="txtBalance" type="text" disabled="disabled" runat="server"  />
                            </div>
                        </div>
                      <div class="form-group mb-2 col-sm-6">
                            <!--Border Color-->
                            <label class="control-label">No of Months</label>
                            <div class="input-icon">
                              <asp:DropDownList CssClass="form-control" ID="ddlNoOfMnths" runat="server" AutoPostBack="true" OnSelectedIndexChanged="ddlNoOfMnths_SelectedIndexChanged">
                                    <asp:ListItem Value="1">1</asp:ListItem>
                                    <asp:ListItem Value="2">2</asp:ListItem>
                                    <asp:ListItem Value="3">3</asp:ListItem>                                    
                                    <asp:ListItem Value="4">4</asp:ListItem>                                    
                                    <asp:ListItem Value="5">5</asp:ListItem>                                    
                                    <asp:ListItem Value="6">6</asp:ListItem>                                    
                                    <asp:ListItem Value="7">7</asp:ListItem>                                    
                                    <asp:ListItem Value="8">8</asp:ListItem>                                    
                                    <asp:ListItem Value="9">9</asp:ListItem>                                    
                                    <asp:ListItem Value="10">10</asp:ListItem>                                    
                                    <asp:ListItem Value="11">11</asp:ListItem>                                    
                                    <asp:ListItem Value="12">12</asp:ListItem>                                    
                                </asp:DropDownList>
                            </div>
                        </div>

                  </div>
                
                  <div class="row">
                        <div class="col-sm-6">
                            <div class="form-group">
                                <label>Amount $</label>
                                <input class="form-control" id="txtAmount" type="text" value="99.00" disabled="disabled" runat="server"  />
                            </div>                                                 
                        </div>
                        <div class="col-sm-6">
                            <div class="form-group">
                                <label>Payment Mode</label>
                                <asp:DropDownList CssClass="form-control" ID="ddlpaymode" runat="server" OnSelectedIndexChanged="ddlpaymode_SelectedIndexChanged" AutoPostBack="true">
                                    <asp:ListItem Value="0">Select Payment Mode</asp:ListItem>
                                    <asp:ListItem Value="OnlinePayment">Credit Card</asp:ListItem>
                                    <asp:ListItem Value="Wallet">Wallet</asp:ListItem>                                    
                                </asp:DropDownList>
                            </div>                                                 
                        </div>
                      </div>
                     <div class="row" id="div_wallet" runat="server" visible="false">
                         
                        <div id="div_pass" class="form-group mb-2 col-sm-6">
                        <!--Border Color-->
                            <label class="control-label">Enter Password<span class="text-error" visible="false" runat="server" id="Span4">*</span></label>
                            <div class="input-icon">
                                <input class="form-control" id="txtPass" type="password" runat="server"  />
                            </div>
                            </div>
                        <div id="div_sec" class="form-group mb-2 col-sm-6">
                        <!--Border Color-->
                            <label class="control-label">Enter Security Pin <span class="text-error" visible="false" runat="server" id="Span5">*</span></label>
                            <div class="input-icon">
                                <input class="form-control" id="txtSPin" type="password" runat="server"  />
                            </div>
                            </div>

                    </div>
                  
                  <div class="row">
                      <div class="form-group mb-2 col-sm-6">
                          <button id="btnsave" class="btn btn-success"  runat="server" onserverclick="btnsave_ServerClick"><i class="icon-ok icon-white"></i>Submit</button>
                      </div>
                  </div>


                  </div>
                </div>

               </div>
            </div>
        </div>
      </div>
</asp:Content>
<asp:Content ID="Content3" ContentPlaceHolderID="ContentPlaceHolder2" Runat="Server">
</asp:Content>

