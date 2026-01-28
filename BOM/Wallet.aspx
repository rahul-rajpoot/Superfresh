<%@ Page Title="" Language="C#" MasterPageFile="~/BOM/newMaster.master" AutoEventWireup="true" CodeFile="Wallet.aspx.cs" Inherits="BOM_Default3" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
<script>
    function valid() {
        var old_password2 = $("#<%=txtPass.ClientID%>").val();
        if (old_password2 == '') {
            $('html, body').animate({ scrollTop: 0 }, '-10.2');
            $('#errorDiv').html("<button data-dismiss='alert' class='close'>×</button>" + errorText);
            $('#errorDiv').removeClass().addClass("alert alert-error");
            $('#errorDiv').show();
            return false;
        }
        return true;
    }

    function checkoldPassword2() {
                var ViewstateUsername = '<%= Session["MloginiD"]  %>';
                var old_password2 = $("#<%=txtPass.ClientID%>").val();
                $.ajax({
                    type: "POST",
                    url: "../BOA/getData.asmx/CheckOldTransPassword",
                    data: "{ loginid:'" + ViewstateUsername + "',oldpassword:'" + old_password2 + "'}",
                    contentType: "application/json; charset=utf-8",
                    dataType: "json",
                    success: checkoldPasswordSuccess2,
                    error: function (xhr, status, error) {

                    }

                });
            }
            function checkoldPasswordSuccess2(Resultold2) {
                var jsonData = Resultold2.d;
                switch (Resultold2.d) {
                    case "true":
                        $('#div1_old2').removeClass().addClass("control-group success");
                        $('#span1_old2').removeClass().addClass("input-success tooltips");
                        $('#i1_old2').removeClass().addClass("icon-ok");
                        $('#span1_old2').html("");
                        break;
                    case "false":
                        $('#div1_old2').removeClass().addClass("control-group error");
                        $('#span1_old2').removeClass().addClass("input-error tooltips");
                        $('#i1_old2').removeClass().addClass("icon-exclamation-sign");
                        $('#span1_old2').html("Please Enter Correct Security Pin");
                        break;
                }

            }
</script>    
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
                          <li class="breadcrumb-item active"><a href="#"> Wallet</a>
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
                         
                              <asp:Label ID="lblerror" runat="server"></asp:Label>
                              
                         </div>
                      </div>
                
                  <div class="row">
                        <div class="col-sm-6 hidden">
                            <div class="form-group">
                                <label>Select Wallet</label>
                                <asp:DropDownList ID="ddlwallet" runat="server" class="form-control" TabIndex="1"
                                data-placement="right" data-original-title="Select Wallet" >
                                <asp:ListItem Value="NULL">-- Select Wallet --</asp:ListItem>
                                <asp:ListItem Value="0">Wallet 1</asp:ListItem>
                                <asp:ListItem Value="1">Wallet 2</asp:ListItem>
                                <asp:ListItem Value="2">Wallet 3</asp:ListItem>
                                <asp:ListItem Value="3">Wallet 4</asp:ListItem>
                                <asp:ListItem Value="4">Wallet 5</asp:ListItem>
                                </asp:DropDownList>
                            </div>                      
                        </div>
                        <div class="col-sm-6">
                             <div class="form-group">
                                <label>Enter Security Pin</label>
                                 <asp:TextBox ID="txtPass" runat="server" TextMode="Password" class="form-control" TabIndex="2" onkeyup="checkoldPassword2();"></asp:TextBox>
                                 <span id="span1_old2" data-original-title="Please enter a valid security pin">
                                    <!--Tooltip-->
                                    <i id="i1_old2"></i>
                                    <!--Icon-->
                                </span>
                             </div>
                        </div>
                    </div>
                  <div class="row">
                      <div class="col-sm-6">
                          <asp:Button ID="btSend" runat="server" Text="Submit" CssClass="btn btn-success" OnClientClick="javascript:valid();" OnClick="ddltitle_SelectedIndexChanged" />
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


