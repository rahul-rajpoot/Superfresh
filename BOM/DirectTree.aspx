<%@ Page Language="C#" AutoEventWireup="true" MasterPageFile="~/BOM/newMaster.master" CodeFile="DirectTree.aspx.cs" Inherits="BOM_DirectTree" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="Server">
    
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="Server">

    <div class="app-content content">
  <div class="content-wrapper">
    <div class="content-header row">
      <div class="content-header-left col-md-6 col-12 mb-2 breadcrumb-new">
       <h3 class="content-header-title mb-0 d-inline-block">Direct Tree</h3>
        <div class="row breadcrumbs-top d-inline-block">
          <div class="breadcrumb-wrapper col-12">
            <ol class="breadcrumb">
			<li class="breadcrumb-item"><a href="default.aspx">Home</a> </li>
              <li class="breadcrumb-item"><a href="#">Network Manager</a> </li>
              <li class="breadcrumb-item active">Direct Tree</li>
            </ol>
          </div>
        </div>
      </div>
    </div>
    
     <div class="content-header row"> </div>
    <div class="content-body"><!-- eCommerce statistic --> 
      <!-- Basic Horizontal Timeline -->
      <div class="row match-height">


           <div class="col-xl-12 col-lg-12">
          <div class="card">

           <div class="card-header">
              <h4 class="card-title">Direct Tree</h4>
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







    <div class="widget">
        <div class="widget-title">
            <asp:DataList ID="DataList1" runat="server" RepeatColumns="5" RepeatDirection="Horizontal">
               <ItemTemplate>
            <table>
                <tr>
                     <td>
                    <asp:Image ID="img1" runat="server" ImageUrl='<%#Eval("imgUrl") %>' />
                    <br />
                    <asp:Label ID="lbl1" runat="server" Text='<%#Eval("loginid") %>' />
                    <br />
                    (<asp:Label ID="Label1" runat="server" Text='<%#Eval("Name") %>' />)
                </td>                                
                </tr>
            </table>
                   </ItemTemplate>
            </asp:DataList>
        </div>
        <div id="Div_memberDetails" class="widget-body" style="overflow-x: scroll; overflow-y: hidden; min-width: 500px">
                <asp:DataList ID="rep1" runat="server" RepeatColumns="5" RepeatDirection="Horizontal" RepeatLayout="Table" Width="100%" OnItemCommand="rep1_ItemCommand">
                    <HeaderTemplate>
                        <table style="width:100%">
                            <tr>
                    </HeaderTemplate>
                    <ItemTemplate>                            
                                <td>
                                  <asp:ImageButton ID="img1" runat="server" ImageUrl='<%#Eval("imgUrl") %>' CommandArgument='<%#Eval("regNo") %>' />
                                    <br />
                                    <asp:Label ID="lbl1" runat="server" Text='<%#Eval("loginid") %>' />
                                    <br />
                                    (<asp:Label ID="Label1" runat="server" Text='<%#Eval("Name") %>' />)
                                </td>                                
                            
                    </ItemTemplate>
                    <FooterTemplate>                        
                                    </tr>
                
                        </table>
                    </FooterTemplate>
                </asp:DataList>
        </div>
    </div>
 </div>
  </div>
</div>
</div> </div>
  </div>
</div>
</div>
      
</asp:Content>
<asp:Content ID="Content3" ContentPlaceHolderID="ContentPlaceHolder2" runat="Server">
    <script type="text/javascript">

        $(window).load(function () {
            $('.is-shown15').addClass('active');
            $('.nav-item').removeClass('active');
        });

    </script>

</asp:Content>
