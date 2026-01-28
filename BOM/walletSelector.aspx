<%@ Page Title="" Language="C#" MasterPageFile="~/BOM/newMaster.master" AutoEventWireup="true" CodeFile="walletSelector.aspx.cs" Inherits="BOM_walletSelector" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">
 <div class="app-content content">
        <div class="content-wrapper">
             <div class="content-header row">
                  <div class="content-header-left col-md-8 col-12 mb-2 breadcrumb-new">
                    <h3 class="content-header-title mb-0 d-inline-block">
                        Wallet
                        <br />
                        <small>Select Your wallet</small>
                    </h3>
                      
                    <div class="row breadcrumbs-top d-inline-block">
                      <div class="breadcrumb-wrapper col-12">
                        <ol class="breadcrumb">
                          <li class="breadcrumb-item"><a href="Default.aspx">Home</a>
                          </li>
                          <li class="breadcrumb-item"><a href="#">My Wallet </a>
                          </li>
                          <li class="breadcrumb-item active"><a href="#"> Withdraw from wallet</a>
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
                              <div  runat="server" id="lblerror"></div>
                         </div>
                      </div>
                
                  <div class="row" style="margin-top:20px;">
                        <div class="col-sm-6">
                             <div class="form-group">
                                <label>Wallet Type</label>
                                 <asp:RadioButtonList ID="re" runat="server" RepeatDirection="Horizontal">
                                     <asp:ListItem Value="0">&nbsp;&nbsp;Commission Wallet&nbsp;&nbsp;</asp:ListItem>
                                     <asp:ListItem Value="1">&nbsp;&nbsp;Token Wallet</asp:ListItem>
                                 </asp:RadioButtonList>
                             </div>
                        </div>
                    </div>
                  <div class="row">
                      <div class="col-sm-6">
                          <asp:Button ID="btSend" runat="server" Text="Submit" CssClass="btn btn-success" OnClick="btSend_Click" />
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
    <script type="text/javascript">

          $(window).load(function () {
              $('.is-shown18').addClass('active');
              $('.nav-item').removeClass('active');
          });

</script>
</asp:Content>

