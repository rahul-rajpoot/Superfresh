<%@ Page Title="" Language="C#" MasterPageFile="~/BOM/newMaster.master" AutoEventWireup="true" CodeFile="deleteaccount.aspx.cs" Inherits="BOM_deleteaccount" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">
     <!-- ////////////////////////////////////////////////////////////////////////////-->
 <div class="app-content content">
     <div class="content-wrapper">
         <div class="content-header row">
             
             <div class="content-header-left col-md-6 col-12 mb-2 breadcrumb-new">
                 <h3 class="content-header-title mb-0 d-inline-block">Shopping</h3>
                 <div class="row breadcrumbs-top d-inline-block">
                     <div class="breadcrumb-wrapper col-12">
                         <ol class="breadcrumb">
                             <li class="breadcrumb-item"><a href="Sell2.aspx">Category</a> </li>
                             <li class="breadcrumb-item active">Choose your category  </li>
                         </ol>
                     </div>
                 </div>
             </div>
             <div class="row-fluid">
                 <div class="span6 " style="text-align: left">
                    <span style="font-weight: bold; font-size: 15px;"></span>
                </div>
                <div class="span6 " style="text-align: right"></div>
            </div>
                         </div>


            <div class="content-detached content-right">
                <div id="PD" runat="server">
                    <div class="product-shop">	
	                       <div class="row match-height">
                               <div class="col-md-12">
                                   <div class="card">
                                       <div class="card-body" style="padding:30px 20px 30px 20px">
                                                <div class="row">
                                                    <div class="col-md-12"><asp:CheckBox ID="ck1" runat="server" Text=" Delete my account and all related data." /></div>
                                                </div>
                                                <div class="row">
                                                    <div class="col-md-12">
                                                        <asp:Button ID="btS" runat="server" Text="Submit" OnClick="btS_Click" />
                                                    </div>
                                               </div>
                                                <div class="row">
                                                    <div class="col-md-12">
                                                        <div id="error_div" style="color:red;" runat="server" visible="false"></div>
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

