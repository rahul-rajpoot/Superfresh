<%@ Page Title="" Language="C#" MasterPageFile="~/BOM/newMaster.master" AutoEventWireup="true" CodeFile="cWallet.aspx.cs" Inherits="BOM_cWallet" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
    <script type="text/javascript">

          $(window).load(function () {
              $('.is-shown21').addClass('active');
              $('.nav-item').removeClass('active');
          });

</script>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">
    <div class="app-content content">
        <div class="content-wrapper">
             <div class="content-header row">
                  <div class="content-header-left col-md-8 col-12 mb-2 breadcrumb-new">
                    <h3 class="content-header-title mb-0 d-inline-block">
                       Crypto Wallet
                        <br />
                        <small>Your crypto wallet list</small>
                    </h3>
                      
                    <div class="row breadcrumbs-top d-inline-block">
                      <div class="breadcrumb-wrapper col-12">
                        <ol class="breadcrumb">
                          <li class="breadcrumb-item"><a href="Default.aspx">Home</a>
                          </li>
                          <li class="breadcrumb-item"><a href="#">My Wallet </a>
                          </li>
                          <li class="breadcrumb-item active"><a href="#">Crypto Wallet</a>
                          </li>
                        </ol>
                      </div>
                    </div>
                  </div>
          
                </div>

            
             <div class="content-body" runat="server" id="Div1">
                    <div class="row match-height">
                        <div class="col-sm-12">
                            <div class="card">
                                <div class="card-header">
                                  <h4 class="card-title"><i class="la la-google-wallet"></i>  Wallet Type</h4>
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
                                           <div class="col-sm-6">                         
                                                  <asp:Label ID="lblerror" runat="server"></asp:Label>                              
                                             </div>
                                          </div>
                
                                        <div class="row">
                                            <div class="col-sm-2">
                                                <div class="form-group">
                                                    <label>BTC Wallet</label>                                         
                                                </div>                      
                                            </div>
                                            <div class="col-sm-8">
                                                 <div class="form-group">
                                                     <asp:TextBox ID="txtBTCAddress" CssClass="form-control" runat="server" data-placement="right"  data-original-title="Enter BTC Address"></asp:TextBox>
                                                 </div>
                                            </div>
                                            <div class="col-sm-2">
                                                <asp:Button ID="Button1" runat="server" Text="Update" CssClass="btn btn-success" OnClick="Button1_Click"  />
                                           </div>
                                        </div>
                                        <div class="row">
                                            <div class="col-sm-2">
                                                <div class="form-group">
                                                    <label>Token Wallet</label>                                         
                                                </div>                      
                                            </div>
                                            <div class="col-sm-8">
                                                 <div class="form-group">
                                                     <asp:TextBox ID="txtTokenWallet" CssClass="form-control" runat="server" data-placement="right"  data-original-title="Enter Token Wallet"></asp:TextBox>
                                                 </div>
                                            </div>
                                            <div class="col-sm-2">
                                                <asp:Button ID="Button2" runat="server" Text="Update" CssClass="btn btn-success" OnClick="Button2_Click"  />
                                           </div>
                                        </div>                                        
                                         <div class="row">
                                            <div class="col-sm-12">
                                                <div runat="server" id="errorT"></div>
                                            </div>
                                        </div>

                                        <div class="row">
                                            <div class="col-sm-12">
                                              <a href="uploads/how_to_create_hot_wallet.pdf" target="_blank"><i class="fa fa-hand-point-right"></i> How to create Token wallet</a>
                                            </div>
                                        </div>
                                                    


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

