<%@ Page Language="C#" AutoEventWireup="true" MasterPageFile="~/BOM/newMaster.master" CodeFile="Response.aspx.cs" Inherits="Response" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="Server">

</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="Server">
    <div class="app-content content">
        <div class="content-wrapper">
            <div class="content-header row">
      <div class="content-header-left col-md-6 col-12 mb-2 breadcrumb-new">
                    <h3 class="content-header-title mb-0 d-inline-block">Purchase</h3>
        <div class="row breadcrumbs-top d-inline-block">
          <div class="breadcrumb-wrapper col-12">
            <ol class="breadcrumb">
              <li class="breadcrumb-item"><a href="#"> Shopping</a> </li>
              <li class="breadcrumb-item active">Shopping Response </li>
            </ol>
          </div>
        </div>
      </div>
    </div>
             
            <div class="content-body">
                <div class="row match-height">
                    <div class="col-xl-12 col-lg-12">                        
                            <div class="card">
                                
                                <div class="row-fluid" id="txtlabelshow">
                                    <div class="col-md-12">
                                        <!-- BEGIN SAMPLE FORM widget-->
                                        <div class="widget" style="min-height:300px">
                                            <div class="widget-body">
                                                <div class="col-md-12 text-center">
                                                    &nbsp;
                                                </div>
                                                <div class="col-md-12 text-center;" style="min-height:250px;">
                                                    <asp:Label ID="lblMsg" ForeColor="Red"  runat="server" Font-Bold="true"></asp:Label>
                                                    <a href="ProfileEdit.aspx">Click here to update</a>
                                                </div>
                                                <div class="col-md-12 text-center">
                                                    &nbsp;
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
