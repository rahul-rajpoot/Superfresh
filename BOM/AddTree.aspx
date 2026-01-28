<%@ Page Title="" Language="C#" MasterPageFile="~/BOM/newMaster.master" AutoEventWireup="true" CodeFile="AddTree.aspx.cs" Inherits="BOM_AddTree" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">
<div class="app-content content">
  <div class="content-wrapper">
    <div class="content-header row">
        <div class="content-header-left col-md-6 col-12 mb-2 breadcrumb-new">
       <h3 class="content-header-title mb-0 d-inline-block">Adjust New Child</h3>
        <div class="row breadcrumbs-top d-inline-block">
          <div class="breadcrumb-wrapper col-12">
            <ol class="breadcrumb">
			<li class="breadcrumb-item"><a href="default.aspx">Home</a> </li>
              <li class="breadcrumb-item"><a href="#">My Network</a> </li>
              <li class="breadcrumb-item active">Matching Tree</li>
            </ol>
          </div>
        </div>
      </div>
     </div>  
      
      <div class="content-body">
          <div class="row match-height">
              <div class="col-xl-12 col-lg-12">
                <div class="card">
                <div class="card-header">
              <h4 class="card-title"><i class="ft-alert-triangle"></i>Details</h4>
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
                          <div class="row" style="margin-top:10px">
                              <div class="col-md-2"><strong>Sponsor Username</strong></div><div class="col-md-2"><asp:Label ID="lblSP" runat="server"></asp:Label></div>
                              <div class="col-md-2"><strong>Sponsor Name</strong></div><div class="col-md-2"><asp:Label ID="lblSPName" runat="server"></asp:Label></div>
                              <div class="col-md-2"><strong>Sponsor Side</strong></div><div class="col-md-2"><asp:Label ID="lblSPSide" runat="server"></asp:Label></div>
                          </div>
                          <div class="row" style="margin-top:20px">
                              <div class="col-md-2"><strong>Parent Username</strong></div><div class="col-md-2"><asp:Label ID="lblParent" runat="server"></asp:Label></div>
                              <div class="col-md-2"><strong>Parent Name</strong></div><div class="col-md-2"><asp:Label ID="lblParentName" runat="server"></asp:Label></div>
                              <div class="col-md-2"><strong>Parent Side</strong></div><div class="col-md-2"><asp:Label ID="lblParentSide" runat="server"></asp:Label></div>
                          </div>
                           <div class="row" style="margin-top:20px">
                              <div class="col-md-12">
                                  <hr />
                              </div>
                           </div>
                          <div class="row" style="margin-top:20px">
                              <div class="col-md-2"><strong>Select Child</strong></div><div class="col-md-2"><asp:DropDownList ID="ddlChild" CssClass="form-control" runat="server"></asp:DropDownList></div>
                              <div class="col-md-2"><asp:Button ID="btS" runat="server" Text="Add in Tree" CssClass="btn btn-success" OnClick="btS_Click" /></div>
                              <div class="col-md-6" style="text-align:right"><asp:Button ID="btN" runat="server" Text="Register New Member" CssClass="btn btn-warning" OnClick="btN_Click" /></div>
                          </div>
                          <div class="row" style="margin-top:20px">
                              <div class="col-md-12" style="color:red;">
                                 This is an irrevocable process, so make sure before proceed.
                              </div>
                           </div>
                          <div class="row" style="margin-top:20px">
                              <div class="col-md-12">
                                  <div id="rrr" visible="false" runat="server">
                                  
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
</div>


</asp:Content>
<asp:Content ID="Content3" ContentPlaceHolderID="ContentPlaceHolder2" Runat="Server">
</asp:Content>

