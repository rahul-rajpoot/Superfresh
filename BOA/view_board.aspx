<%@ page title="" language="C#" masterpagefile="~/BOA/adminDynamic.master" autoeventwireup="true" inherits="BOA_view_board, App_Web_view_board.aspx.26391e47" %>
<%@ Register Src="~/BOA/UserControl/DistributorDetails.ascx" TagPrefix="UserControl" TagName="Distributor" %>
 
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="Server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="Server">
    <!-- BEGIN PAGE -->
    <div id="main-content">
        <!-- BEGIN PAGE CONTAINER-->
        <div class="container-fluid">
            <!-- BEGIN PAGE HEADER-->
            <div class="row-fluid"> 

            <asp:TextBox ID="TextBox1" runat="server"  Visible="false" ValidationGroup="t1"></asp:TextBox>
          
               <div class="span12">
                    <h3 class="page-title">
                        Board Details <small>View your Board.</small>
                    </h3>
                    <ul class="breadcrumb">
                        <li><a href="Default.aspx"><i class="icon-home"></i></a><span class="divider">&nbsp;</span><a href="">Board Details</a><span class="divider">&nbsp;</span><a href="">View Board</a><span class="divider-last">&nbsp;</span></li>
                           <li class="pull-right search-wrap">
                                <form class="hidden-phone" action="MemberSearch.aspx" method="get">
                                	<div class="search-input-area">
                                        <input  id="Quick_member_Serch" class="search-query" type="text" placeholder="Quick Member Search">
                                        <i class="icon-search"  id="btn_QuickMemberSearch" ></i>
                                    </div>
                                </form>
                            </li>
                    <!--USE FOR MEMBER SEARCH-->
                       <%-- <li class="pull-right search-wrap">
                            <form action="view_board.aspx.cs" accept="icon_button" class="hidden-phone">
                            <div class="search-input-area">
                                <input id="txt_search" class="search-query" type="text" placeholder="Quick Member Search">
                                <i class="icon-search" id="icon_button" runat="server"      >
                         
                                </i>     
                                <div style="display:none;">
                                <asp:TextBox ID="TextBox1" runat="server" ValidationGroup="t1"></asp:TextBox>
                                                            <asp:Button ID="Button1" runat="server" BackColor="#00C0C0" CssClass="button" Height="24px" OnClick="Button1_Click" Text="Search"   />
                                                            </div>
                            </div>
                            </form>
                        </li>--%>
                    </ul>
                    <!-- END PAGE TITLE & BREADCRUMB-->
                </div>
            </div>
            <!-- END PAGE HEADER-->
            <!-- BOARD CONTENT -->
            <UserControl:Distributor ID="Userdetails" runat="Server" />
             <div id="TbBoard" runat="server">
                <div class="row-fluid">
                    <div class="span12">
                        <div class="widget">
                            <div class="widget-title">
                                <h4>
                                    <i class="icon-coffee"></i>Board Details</h4>
                                <span class="tools"><a href="javascript:;" class="icon-chevron-down"></a></span>
                            </div>
                            <div class="widget-body">
                                <div class="row-fluid">
                                    <span class="span12">
                                        <table class="table table-striped table-bordered table-advance table-hover">
                                            <tbody>
                                                
                                                <tr>
                                                    <td  width="15%">
                                                        <strong>Current Board No.</strong>
                                                    </td>
                                                    <td width="35%">
                                                    <asp:Label ID="lblbdid" runat="server"  > </asp:Label>
                                                        
                                                    </td>
                                                    <td  width="15%">
                                                        <strong>Board Type </strong>
                                                    </td>
                                                    <td width="35%">
                                                   <asp:Label ID="lblBoardType" runat="server"  ></asp:Label>
                                                    </td>
                                                </tr>
                                                <tr>
                                                    <td>
                                                        <strong> Board Name</strong>
                                                    </td>
                                                    <td>
                                                    <asp:Label ID="lblBoard" runat="server"  ></asp:Label>
                                                        
                                                    </td>
                                                    <td>
                                                    <strong>Cycle out premium</strong>
                                                    </td>
                                                    <td>
                                                      <asp:Label ID="lblBoard1" runat="server" ></asp:Label>
                                                    
                                                    </td>
                                                </tr>
                                                    <tr>
                                                    <td>
                                                        <strong>Previous Board No.</strong>
                                                    </td>
                                                    <td>
                                                    <asp:Label ID="lblPbdid" runat="server"  > </asp:Label>
                                                        
                                                    </td>
                                                    <td>
                                                    <strong> </strong>
                                                    </td>
                                                    <td>
                                                <asp:Label ID="Label2" runat="server" Visible="false"  > </asp:Label> 
                                                    </td>
                                                </tr>
                                            </tbody>
                                        </table>
                                    </span>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
                <!--- Leader Follower Row -->
                <div class="row-fluid">
                    <div class="span12">
                        <div id="DivTable16" runat="server">
                            <div class="details">
                                
                              
                                <table id="Table16" runat="server" align="center" cellpadding="0" cellspacing="0" style="  height: 80px;" >
                                    <tr>
                                        <td style="width: 50px">
                                            <asp:Image ID="Image3" runat="server" Height="25px" Width="30px" Style="display: none;" />
                                        </td>
                                        <td style="width: 50px">
                                            <asp:LinkButton CssClass="tooltips numbers2" data-placement="right"   ID="Label1" OnCommand="lbl12_Click" runat="server"  Style="text-align: center" ForeColor="White"></asp:LinkButton>
                                        </td>
                                    </tr>
                                    <tr>
                                        <td colspan="2" style="width: 35px">
                                        </td>
                                    </tr>
                                    <tr>
                                        <td style="width: 50px">
                                            <asp:Image ID="Image1" runat="server" Height="25px" Width="30px" Style="display: none;" />
                                        </td>
                                        <td style="width: 50px">
                                            <asp:LinkButton ID="LinkButton1"   data-placement="right"  runat="server" CssClass="board_Link tooltips" OnCommand="lbl12_Click" OnClick="LinkButton1_Click" Style="text-align: center" ForeColor="White"> </asp:LinkButton>
                                        </td>
                                    </tr>
                                    <tr>
                                        <td colspan="2" style="width: 35px">
                                        </td>
                                    </tr>
                                    <tr>
                                        <td style="width: 50px">
                                            <asp:Image ID="Image2" runat="server" Height="25px" Width="30px" Style="display: none;" />
                                        </td>
                                        <td style="width: 50px">
                                            <asp:LinkButton ID="LinkButton2" runat="server" data-placement="right" CssClass="board_Link tooltips"  OnCommand="lbl12_Click" Style="text-align: center" ForeColor="White"> </asp:LinkButton>
                                        </td>
                                    </tr>
                                </table>
                            </div>
                        </div>
                    </div>
                </div>
                <!--- End Leader Follower Row -->
                <!--- Leader Row -->
                <div class="row-fluid">
                    <div class="span12">
                        <div id="Divtable1" class="metro-overview clearfix" runat="server">
                            <div class="details">
                                <table id="table1" runat="server" align="center" class="border1" style="  height: 80px;" >
                                    <tr>
                                        <td style="width: 50px">
                                            <asp:Image ID="Img11" runat="server" Height="25px" Width="30px" Style="display: none;" />
                                        </td>
                                        <td style="width: 50px">
                                            <asp:Label ID="lbl11"  CssClass="tooltips numbers2" data-placement="right" runat="server" Font-Bold="False" Style="text-align: center" ForeColor="White"></asp:Label>
                                        </td>
                                    </tr>
                                    <tr>
                                        <td colspan="2" style="width: 35px">
                                        </td>
                                    </tr>
                                    <tr>
                                        <td style="width: 50px">
                                            <asp:Image ID="Img12" runat="server" Height="25px" Width="30px" Style="display: none;" />
                                        </td>
                                        <td style="width: 50px" align="left">
                                            <asp:LinkButton ID="lbl12" data-placement="right" CssClass="board_Link tooltips"  OnCommand="lbl12_Click" runat="server" Style="text-align: center" ForeColor="White"></asp:LinkButton>
                                        </td>
                                    </tr>
                                    <tr>
                                        <td colspan="2" style="width: 35px">
                                        </td>
                                    </tr>
                                    <tr>
                                        <td style="width: 50px">
                                            <asp:Image ID="Img13" runat="server" Height="25px" Width="30px" Style="display: none;" />
                                        </td>
                                        <td style="width: 50px" align="left">
                                            <asp:LinkButton ID="lbl13" data-placement="right" CssClass="board_Link tooltips" OnCommand="lbl12_Click" runat="server" Style="text-align: center" ForeColor="White"></asp:LinkButton>
                                        </td>
                                    </tr>
                                </table>
                            </div>
                        </div>
                    </div>
                </div>
                <!--- End Leader Row -->
                <!--- Board Row 1-->
                <div class="row-fluid">
                    <div class="span6">
                                 <div id="Divtable2" class="metro-overview clearfix"  runat="server">
                            <div class="details">
                                <table id="table2" runat="server" align="center" cellpadding="0" cellspacing="0" style="  height: 80px;" >
                                    <tr>
                                        <td style="width: 50px">
                                            <asp:Image ID="Img21" runat="server" Height="25px" Width="30px" Style="display: none" />
                                        </td>
                                        <td style="width: 50px" align="left">
                                            <asp:Label ID="lbl21" data-placement="right" CssClass="tooltips numbers2" runat="server" Font-Bold="False" Style="text-align: center" ForeColor="White"></asp:Label>
                                        </td>
                                    </tr>
                                    <tr>
                                        <td style="width: 50px">
                                            <asp:Image ID="Img22" runat="server" Height="25px" Width="30px" Style="display: none" />
                                        </td>
                                        <td style="width: 50px" align="left">
                                            <asp:LinkButton ID="lbl22" data-placement="right" CssClass="tooltips"  OnCommand="lbl12_Click" runat="server" Style="text-align: center" ForeColor="White"></asp:LinkButton>
                                        </td>
                                    </tr>
                                    <tr>
                                        <td style="width: 50px">
                                            <asp:Image ID="Img23" runat="server" Height="25px" Width="30px" Style="display: none" />
                                        </td>
                                        <td style="width: 50px" align="left">
                                            <asp:LinkButton ID="lbl23" data-placement="right" CssClass="board_Link tooltips" OnCommand="lbl12_Click" runat="server" Style="text-align: center" ForeColor="White"></asp:LinkButton>
                                        </td>
                                    </tr>
                                </table>
                            </div>
                        </div>
                    </div>
                    <div class="span6">
                          <div id="Divtable3" class="metro-overview clearfix" runat="server">
                            <div class="details">
                                <table id="table3"   runat="server" align="center" cellpadding="0" style="  height: 80px;"  cellspacing="0">
                                    <tr>
                                        <td style="width: 50px">
                                            <asp:Image ID="Img31" runat="server" Height="25px" Width="30px" Style="display: none" />
                                        </td>
                                        <td style="width: 50px" align="left">
                                            <asp:Label ID="lbl31" data-placement="right" CssClass="tooltips numbers2" runat="server" Font-Bold="False" Style="text-align: center" ForeColor="White"></asp:Label>
                                        </td>
                                    </tr>
                                  
                                    <tr>
                                        <td style="width: 50px">
                                            <asp:Image ID="Img32" runat="server" Height="25px" Width="30px" Style="display: none" />
                                        </td>
                                        <td style="width: 50px" align="left">
                                            <asp:LinkButton ID="lbl32" data-placement="right" CssClass="board_Link tooltips" OnCommand="lbl12_Click" runat="server" Style="text-align: center" ForeColor="White"></asp:LinkButton>
                                        </td>
                                    </tr>
                                    
                                    <tr>
                                        <td style="width: 50px">
                                            <asp:Image ID="Img33" runat="server" Height="25px" Width="30px" Style="display: none" />
                                        </td>
                                        <td style="width: 50Px" align="left">
                                            <asp:LinkButton ID="lbl33" data-placement="right" CssClass="board_Link tooltips" OnCommand="lbl12_Click" runat="server" Style="text-align: center" ForeColor="White"></asp:LinkButton>
                                        </td>
                                    </tr>
                                </table>
                            </div>
                        </div>
                    </div> 
                </div>
                <!--- End Board Row 1-->
                <!--- Board Row 2-->
                <div class="row-fluid">
                    <div class="span6">
                        <div class="span6">
                                  <div id="Divtable4" class="metro-overview clearfix"  runat="server">
                                <div class="details">
                                    <table id="table4" runat="server" cellpadding="0" cellspacing="0" class="default" align="center" style="  height: 80px;"  >
                                                                <tr>
                                                                    <td style="width: 50px">
                                                                        <asp:Image ID="Img41" runat="server" Height="25px" Width="30px" Style="display: none" />
                                                                    </td>
                                                                    <td style="width: 50px" align="left">
                                                                        <asp:Label ID="lbl41" data-placement="right" CssClass="tooltips numbers2" runat="server" Font-Bold="False" Style="text-align: center" ForeColor="White"></asp:Label>
                                                                    </td>
                                                                </tr>
                                                                <tr>
                                                                    <td colspan="2" style="width: 35px">
                                                                    </td>
                                                                </tr>
                                                                <tr>
                                                                    <td style="width: 50px">
                                                                        <asp:Image ID="Img42" runat="server" Height="25px" Width="30px" Style="display: none" />
                                                                    </td>
                                                                    <td style="width: 50px" align="left">
                                                                        <asp:LinkButton ID="lbl42" data-placement="right" CssClass="board_Link tooltips" OnCommand="lbl12_Click" runat="server" Style="text-align: center" ForeColor="White"></asp:LinkButton>
                                                                    </td>
                                                                </tr>
                                                                <tr>
                                                                    <td colspan="2" style="width: 35px">
                                                                    </td>
                                                                </tr>
                                                                <tr>
                                                                    <td style="width: 50px">
                                                                        <asp:Image ID="Img43" runat="server" Height="25px" Width="30px" Style="display: none" />
                                                                    </td>
                                                                    <td style="width: 50px" align="left">
                                                                        <asp:LinkButton ID="lbl43" data-placement="right" CssClass="board_Link tooltips" OnCommand="lbl12_Click" runat="server" Style="text-align: center" ForeColor="White"></asp:LinkButton>
                                                                    </td>
                                                                </tr>
                                                            </table>
                                </div>
                            </div>
                        </div>
                        <div class="span6">
                                    <div id="Divtable5" class="metro-overview clearfix"  runat="server">
                                <div class="details">
                                    <table id="table5" runat="server" cellpadding="0" cellspacing="0" class="default"  align="center" style="  height: 80px;" >
                                                                <tr>
                                                                    <td style="width: 50px" align="left">
                                                                        <asp:Image ID="Img51" runat="server" Height="25px" Width="30px" Style="display: none" />
                                                                    </td>
                                                                    <td style="width: 50px">
                                                                        <asp:Label ID="lbl51"  data-placement="right" CssClass="tooltips numbers2"   runat="server" Font-Bold="False" Style="text-align: center" ForeColor="White"></asp:Label>
                                                                    </td>
                                                                </tr>
                                                                <tr>
                                                                    <td colspan="2" style="width: 35px">
                                                                    </td>
                                                                </tr>
                                                                <tr>
                                                                    <td style="width: 50px">
                                                                        <asp:Image ID="Img52" runat="server" Height="25px" Width="30px" Style="display: none" />
                                                                    </td>
                                                                    <td style="width: 50px" align="left">
                                                                        <asp:LinkButton ID="lbl52" data-placement="right" CssClass="board_Link tooltips"  OnCommand="lbl12_Click" runat="server" Style="text-align: center" ForeColor="White"></asp:LinkButton>
                                                                    </td>
                                                                </tr>
                                                                <tr>
                                                                    <td colspan="2" style="width: 35px">
                                                                    </td>
                                                                </tr>
                                                                <tr>
                                                                    <td style="width: 50px">
                                                                        <asp:Image ID="Img53" runat="server" Height="25px" Width="30px" Style="display: none" />
                                                                    </td>
                                                                    <td style="width: 50px" align="left">
                                                                        <asp:LinkButton ID="lbl53" data-placement="right" CssClass="board_Link tooltips" OnCommand="lbl12_Click" runat="server" Style="text-align: center" ForeColor="White"></asp:LinkButton>
                                                                    </td>
                                                                </tr>
                                                            </table>
                                </div>
                            </div>
                        </div>
                    </div>
                    <div class="span6">
                        <div class="span6">
                                        <div id="Divtable6" class="metro-overview clearfix"  runat="server">
                                <div class="details">
                               <table id="table6" runat="server" cellpadding="0" cellspacing="0" class="default" align="center" style="  height: 80px;"  >
                                                                <tr>
                                                                    <td style="width: 50px">
                                                                        <asp:Image ID="Img61" runat="server" Height="25px" Width="30px" Style="display: none" />
                                                                    </td>
                                                                    <td style="width: 50px" align="left">
                                                                        <asp:Label ID="lbl61"   data-placement="right" CssClass="tooltips numbers2"  runat="server" Font-Bold="False" Style="text-align: center" ForeColor="White"></asp:Label>
                                                                    </td>
                                                                </tr>
                                                                <tr>
                                                                    <td colspan="2" style="width: 35px">
                                                                    </td>
                                                                </tr>
                                                                <tr>
                                                                    <td style="width: 50px">
                                                                        <asp:Image ID="Img62" runat="server" Height="25px" Width="30px" Style="display: none" />
                                                                    </td>
                                                                    <td style="width: 50px" align="left">
                                                                        <asp:LinkButton ID="lbl62" data-placement="right" CssClass="board_Link tooltips"  OnCommand="lbl12_Click" runat="server" Style="text-align: center" ForeColor="White"></asp:LinkButton>
                                                                    </td>
                                                                </tr>
                                                                <tr>
                                                                    <td colspan="2" style="width: 35px">
                                                                    </td>
                                                                </tr>
                                                                <tr>
                                                                    <td style="width: 50px">
                                                                        <asp:Image ID="Img63" runat="server" Height="25px" Width="30px" Style="display: none" />
                                                                    </td>
                                                                    <td style="width: 50px" align="left">
                                                                        <asp:LinkButton ID="lbl63" data-placement="right" CssClass="board_Link tooltips" OnCommand="lbl12_Click" runat="server" Style="text-align: center" ForeColor="White"></asp:LinkButton>
                                                                    </td>
                                                                </tr>
                                                            </table>
                                </div>
                            </div>
                        </div>
                        <div class="span6">
                                      <div id="Divtable7" class="metro-overview clearfix" runat="server">
                                <div class="details">
                                  <table id="table7" runat="server" cellpadding="0" cellspacing="0" class="default" align="center"  style=" vertical-align:middle; height: 80px;" >
                                                                <tr>
                                                                    <td style="width: 50px" align="left">
                                                                        <asp:Image ID="Img71" runat="server" Height="25px" Width="30px" Style="display: none" />
                                                                    </td>
                                                                    <td style="width: 50px">
                                                                        <asp:Label ID="lbl71"  data-placement="right" CssClass="tooltips numbers2"   runat="server" Font-Bold="False" Style="text-align: center" ForeColor="White"></asp:Label>
                                                                    </td>
                                                                </tr>
                                                                <tr>
                                                                    <td colspan="2" style="width: 35px">
                                                                    </td>
                                                                </tr>
                                                                <tr>
                                                                    <td style="width: 50px">
                                                                        <asp:Image ID="Img72" runat="server" Height="25px" Width="30px" Style="display: none" />
                                                                    </td>
                                                                    <td style="width: 50px" align="left">
                                                                        <asp:LinkButton ID="lbl72" data-placement="right" CssClass="board_Link tooltips" OnCommand="lbl12_Click" runat="server" Style="text-align: center" ForeColor="White"></asp:LinkButton>
                                                                    </td>
                                                                </tr>
                                                                <tr>
                                                                    <td colspan="2" style="width: 35px">
                                                                    </td>
                                                                </tr>
                                                                <tr>
                                                                    <td style="width: 50px">
                                                                        <asp:Image ID="Img73" runat="server" Height="25px" Width="30px" Style="display: none" />
                                                                    </td>
                                                                    <td style="width: 50px" align="left">
                                                                        <asp:LinkButton ID="lbl73" data-placement="right" CssClass="board_Link tooltips" OnCommand="lbl12_Click" runat="server" Style="text-align: center" ForeColor="White"></asp:LinkButton>
                                                                    </td>
                                                                </tr>
                                                            </table>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
                <!--- End Board Row 2-->
                <!--- Board Row 3-->
                <div id="Bord15" runat="server" class="row-fluid">
                    <div class="span6">
                        <div class="span3">
                                     <div id="Divtable8" class="metro-overview clearfix" runat="server">
                                <div class="details">
                                <table id="table8" runat="server" cellpadding="0" cellspacing="0" class="EmptyBoard" align="center" style="  height: 80px;">
                                                                <tr>
                                                                    <td style="width: 50px;">
                                                                        <asp:Image ID="Img81" runat="server" Height="25px" Width="30px" Style="display: none" />
                                                                    </td>
                                                                    <td style="width: 50px;" align="left">
                                                                        <asp:Label ID="lbl81" runat="server" data-placement="right" CssClass="tooltips numbers2"  Font-Bold="False" Style="text-align: center" ForeColor="White"></asp:Label>
                                                                    </td>
                                                                </tr>
                                                                <tr>
                                                                    <td colspan="2" style="width: 35px">
                                                                    </td>
                                                                </tr>
                                                                <tr>
                                                                    <td style="width: 50px;">
                                                                        <asp:Image ID="Img82" runat="server" Height="25px" Width="30px" Style="display: none" />
                                                                    </td>
                                                                    <td style="width: 50px;" align="left">
                                                                        <asp:LinkButton ID="lbl82" data-placement="right" CssClass="board_Link tooltips" OnCommand="lbl12_Click" runat="server" Style="text-align: center" ForeColor="White"></asp:LinkButton>
                                                                    </td>
                                                                </tr>
                                                                <tr>
                                                                    <td colspan="2" style="width: 35px">
                                                                    </td>
                                                                </tr>
                                                                <tr>
                                                                    <td style="width: 50px">
                                                                        <asp:Image ID="Img83" runat="server" Height="25px" Width="30px" Style="display: none" />
                                                                    </td>
                                                                    <td style="width: 50px" align="left">
                                                                        <asp:LinkButton ID="lbl83" data-placement="right" CssClass="board_Link tooltips" OnCommand="lbl12_Click" runat="server" Style="text-align: center" ForeColor="White"></asp:LinkButton>
                                                                    </td>
                                                                </tr>
                                                            </table>
                                </div>
                            </div>
                        </div>
                        <div class="span3">
                                        <div id="Divtable9" class="metro-overview clearfix" runat="server">
                                <div class="details">
                                <table id="table9" runat="server" cellpadding="0" cellspacing="0" class="EmptyBoard" align="center" style="  height: 80px;">
                                                                <tr>
                                                                    <td style="width: 50px; height: 28px;">
                                                                        <asp:Image ID="Img91" runat="server" Height="25px" Width="30px" Style="display: none" />
                                                                    </td>
                                                                    <td style="width: 50px; height: 28px;" align="left">
                                                                        <asp:Label ID="lbl91" runat="server"  data-placement="right" CssClass="tooltips numbers2" Font-Bold="False" Style="text-align: center" ForeColor="White"></asp:Label>
                                                                    </td>
                                                                </tr>
                                                                <tr>
                                                                    <td colspan="2" style="width: 35px">
                                                                    </td>
                                                                </tr>
                                                                <tr>
                                                                    <td style="width: 50px">
                                                                        <asp:Image ID="Img92" runat="server" Height="25px" Width="30px" Style="display: none" />
                                                                    </td>
                                                                    <td style="width: 50px" align="left">
                                                                        <asp:LinkButton ID="lbl92" data-placement="right" CssClass="board_Link tooltips" OnCommand="lbl12_Click" runat="server" Style="text-align: center" ForeColor="White"></asp:LinkButton>
                                                                    </td>
                                                                </tr>
                                                                <tr>
                                                                    <td colspan="2" style="width: 35px">
                                                                    </td>
                                                                </tr>
                                                                <tr>
                                                                    <td style="width: 50px">
                                                                        <asp:Image ID="Img93" runat="server" Height="25px" Width="30px" Style="display: none" />
                                                                    </td>
                                                                    <td style="width: 50px" align="left">
                                                                        <asp:LinkButton ID="lbl93" data-placement="right" CssClass="board_Link tooltips" OnCommand="lbl12_Click" runat="server" Style="text-align: center" ForeColor="White"></asp:LinkButton>
                                                                    </td>
                                                                </tr>
                                                            </table>
                                </div>
                            </div>
                        </div>
                        <div class="span3">
                                      <div id="Divtable10" class="metro-overview clearfix" runat="server">
                                <div class="details">
                                  <table id="table10" runat="server" cellpadding="0" cellspacing="0" class="EmptyBoard" align="center" style=" height: 80px;">
                                                                <tr>
                                                                    <td style="width: 50px; height: 28px;">
                                                                        <asp:Image ID="Img101" runat="server" Height="25px" Width="30px" Style="display: none" />
                                                                    </td>
                                                                    <td style="width: 50px; height: 28px;" align="left">
                                                                        <asp:Label ID="lbl101"  data-placement="right" CssClass="tooltips numbers2" runat="server" Font-Bold="False" Style="text-align: center" ForeColor="White"></asp:Label>
                                                                    </td>
                                                                </tr>
                                                                <tr>
                                                                    <td colspan="2" style="width: 35px">
                                                                    </td>
                                                                </tr>
                                                                <tr>
                                                                    <td style="width: 50px">
                                                                        <asp:Image ID="Img102" runat="server" Height="25px" Width="30px" Style="display: none" />
                                                                    </td>
                                                                    <td style="width: 50px" align="left">
                                                                        <asp:LinkButton ID="lbl102" data-placement="right" CssClass="board_Link tooltips" OnCommand="lbl12_Click" runat="server" Style="text-align: center" ForeColor="White"></asp:LinkButton>
                                                                    </td>
                                                                </tr>
                                                                <tr>
                                                                    <td colspan="2" style="width: 35px">
                                                                    </td>
                                                                </tr>
                                                                <tr>
                                                                    <td style="width: 50px">
                                                                        <asp:Image ID="Img103" runat="server" Height="25px" Width="30px" Style="display: none" />
                                                                    </td>
                                                                    <td style="width: 50px" align="left">
                                                                        <asp:LinkButton ID="lbl103" data-placement="right" CssClass="board_Link tooltips" OnCommand="lbl12_Click" runat="server" Style="text-align: center" ForeColor="White"></asp:LinkButton>
                                                                    </td>
                                                                </tr>
                                                            </table>
                                </div>
                            </div>
                        </div>
                        <div class="span3">
                                         <div id="Divtable11" class="metro-overview clearfix"  runat="server">
                                <div class="details">
                                  <table id="table11" runat="server" align="Center" cellpadding="0" cellspacing="0" class="EmptyBoard"    style="  height: 80px;">
                                                                <tr>
                                                                    <td style="width: 50px">
                                                                        <asp:Image ID="Img111" runat="server" Height="25px" Width="30px" Style="display: none" />
                                                                    </td>
                                                                    <td style="width: 50px" align="left">
                                                                        <asp:Label ID="lbl111"  data-placement="right" CssClass="tooltips numbers2" runat="server" Font-Bold="False" Style="text-align: center" ForeColor="White"></asp:Label>
                                                                    </td>
                                                                </tr>
                                                                <tr>
                                                                    <td colspan="2" style="width: 35px; ">
                                                                    </td>
                                                                </tr>
                                                                <tr>
                                                                    <td style="width: 50px">
                                                                        <asp:Image ID="Img112" runat="server" Height="25px" Width="30px" Style="display: none" />
                                                                    </td>
                                                                    <td style="width: 50px" align="left">
                                                                        <asp:LinkButton ID="lbl112" data-placement="right" CssClass="board_Link tooltips" OnCommand="lbl12_Click" runat="server" Style="text-align: center" ForeColor="White"></asp:LinkButton>
                                                                    </td>
                                                                </tr>
                                                                <tr>
                                                                    <td colspan="2" style="width: 35px">
                                                                    </td>
                                                                </tr>
                                                                <tr>
                                                                    <td style="width: 50px">
                                                                        <asp:Image ID="Img113" runat="server" Height="25px" Width="30px" Style="display: none" />
                                                                    </td>
                                                                    <td style="width: 50px" align="left">
                                                                        <asp:LinkButton ID="lbl113" data-placement="right" CssClass="board_Link tooltips" OnCommand="lbl12_Click" runat="server" Style="text-align: center" ForeColor="White"></asp:LinkButton>
                                                                    </td>
                                                                </tr>
                                                            </table>
                                </div>
                            </div>
                        </div>
                    </div>
                    <div class="span6">
                        <div class="span3">
                                      <div id="Divtable12" class="metro-overview clearfix" runat="server">
                                <div class="details">
                                 <table id="table12" runat="server" align="Center" cellpadding="0" cellspacing="0" class="EmptyBoard"  style="  height: 80px;">
                                                                <tr>
                                                                    <td style="width: 50px">
                                                                        <asp:Image ID="Img121" runat="server" Height="25px" Width="30px" Style="display: none" />
                                                                    </td>
                                                                    <td style="width: 50px" align="left">
                                                                        <asp:Label ID="lbl121"  data-placement="right" CssClass="tooltips numbers2"  runat="server" Font-Bold="False" Style="text-align: center" ForeColor="White"></asp:Label>
                                                                    </td>
                                                                </tr>
                                                                <tr>
                                                                    <td colspan="2" style="width: 35px">
                                                                    </td>
                                                                </tr>
                                                                <tr>
                                                                    <td style="width: 50px">
                                                                        <asp:Image ID="Img122" runat="server" Height="25px" Width="30px" Style="display: none" />
                                                                    </td>
                                                                    <td style="width: 50px" align="left">
                                                                        <asp:LinkButton ID="lbl122" data-placement="right" CssClass="board_Link tooltips" OnCommand="lbl12_Click" runat="server" Style="text-align: center" ForeColor="White"></asp:LinkButton>
                                                                    </td>
                                                                </tr>
                                                                <tr>
                                                                    <td colspan="2" style="width: 35px">
                                                                    </td>
                                                                </tr>
                                                                <tr>
                                                                    <td style="width: 50px">
                                                                        <asp:Image ID="Img123" runat="server" Height="25px" Width="30px" Style="display: none" />
                                                                    </td>
                                                                    <td style="width: 50px" align="left">
                                                                        <asp:LinkButton ID="lbl123" data-placement="right" CssClass="board_Link tooltips"  OnCommand="lbl12_Click" runat="server" Style="text-align: center" ForeColor="White"></asp:LinkButton>
                                                                    </td>
                                                                </tr>
                                                            </table>
                                </div>
                            </div>
                        </div>
                        <div class="span3">
                                        <div id="Divtable13" class="metro-overview clearfix" runat="server">
                                <div class="details">
                                   <table id="table13" runat="server" align="Center" cellpadding="0" cellspacing="0" class="EmptyBoard"   style="  height: 80px;">
                                                                <tr>
                                                                    <td style="width: 50px; height: 28px;" align="left">
                                                                        <asp:Image ID="Img131" runat="server" Height="25px" Width="30px" Style="display: none" />
                                                                    </td>
                                                                    <td style="width: 50px; height: 28px;">
                                                                        <asp:Label ID="lbl131"  data-placement="right" CssClass="tooltips numbers2" runat="server" Font-Bold="False" Style="text-align: center" ForeColor="White"></asp:Label>
                                                                    </td>
                                                                </tr>
                                                                <tr>
                                                                    <td colspan="2" style="width: 35px; ">
                                                                    </td>
                                                                </tr>
                                                                <tr>
                                                                    <td style="width: 50px">
                                                                        <asp:Image ID="Img132" runat="server" Height="25px" Width="30px" Style="display: none" />
                                                                    </td>
                                                                    <td style="width: 50px" align="left">
                                                                        <asp:LinkButton ID="lbl132" data-placement="right" CssClass="board_Link tooltips"  OnCommand="lbl12_Click" runat="server" Style="text-align: center" ForeColor="White"></asp:LinkButton>
                                                                    </td>
                                                                </tr>
                                                                <tr>
                                                                    <td colspan="2" style="width: 35px">
                                                                    </td>
                                                                </tr>
                                                                <tr>
                                                                    <td style="width: 50px">
                                                                        <asp:Image ID="Img133" runat="server" Height="25px" Width="30px" Style="display: none" />
                                                                    </td>
                                                                    <td style="width: 50px" align="left">
                                                                        <asp:LinkButton ID="lbl133"  data-placement="right" CssClass="board_Link tooltips"  OnCommand="lbl12_Click" runat="server" Style="text-align: center" ForeColor="White"></asp:LinkButton>
                                                                    </td>
                                                                </tr>
                                                            </table>
                                </div>
                            </div>
                        </div>
                        <div class="span3">
                                         <div id="Divtable14" class="metro-overview clearfix"  runat="server">
                                <div class="details">
                                <table id="table14" runat="server" align="Center" cellpadding="0" cellspacing="0" class="EmptyBoard"   style="width: 90px; height: 80px;">
                                                                <tr>
                                                                    <td style="width: 50px">
                                                                        <asp:Image ID="Img141" runat="server" Height="25px" Width="30px" Style="display: none" />
                                                                    </td>
                                                                    <td style="width: 50px" align="left">
                                                                        <asp:Label ID="lbl141"  data-placement="right" CssClass="tooltips numbers2"  runat="server" Font-Bold="False" Style="text-align: center" ForeColor="White"></asp:Label>
                                                                    </td>
                                                                </tr>
                                                                <tr>
                                                                    <td colspan="2" style="width: 35px">
                                                                    </td>
                                                                </tr>
                                                                <tr>
                                                                    <td style="width: 50px">
                                                                        <asp:Image ID="Img142" runat="server" Height="25px" Width="30px" Style="display: none" />
                                                                    </td>
                                                                    <td style="width: 50px" align="left">
                                                                        <asp:LinkButton ID="lbl142" data-placement="right" CssClass="board_Link tooltips"  OnCommand="lbl12_Click" runat="server" Style="text-align: center" ForeColor="White"></asp:LinkButton>
                                                                    </td>
                                                                </tr>
                                                                <tr>
                                                                    <td colspan="2" style="width: 35px">
                                                                    </td>
                                                                </tr>
                                                                <tr>
                                                                    <td style="width: 50px">
                                                                        <asp:Image ID="Img143" runat="server" Height="25px" Width="30px" Style="display: none" />
                                                                    </td>
                                                                    <td style="width: 50px" align="left">
                                                                        <asp:LinkButton ID="lbl143" data-placement="right" CssClass="board_Link tooltips"  OnCommand="lbl12_Click" runat="server" Style="text-align: center" ForeColor="White"></asp:LinkButton>
                                                                    </td>
                                                                </tr>
                                                            </table>
                                </div>
                            </div>
                        </div>
                        <div class="span3">
                                         <div id="Divtable15" class="metro-overview clearfix"  runat="server">
                                <div class="details">
                                   <table id="table15" runat="server" align="Center" cellpadding="0" cellspacing="0" class="EmptyBoard"   style="height: 80px;">
                                                                <tr>
                                                                    <td style="width: 50px; height: 28px;">
                                                                        <asp:Image ID="Img151" runat="server" Height="25px" Width="30px" Style="display: none" />
                                                                    </td>
                                                                    <td style="width: 50px; height: 28px;" align="left">
                                                                        <asp:Label ID="lbl151"  data-placement="right" CssClass="tooltips numbers2"  runat="server" Font-Bold="False" Style="text-align: center" ForeColor="White"></asp:Label>
                                                                    </td>
                                                                </tr>
                                                                <tr>
                                                                    <td colspan="2" style="width: 35px">
                                                                    </td>
                                                                </tr>
                                                                <tr>
                                                                    <td style="width: 50px">
                                                                        <asp:Image ID="Img152" runat="server" Height="25px" Width="30px" Style="display: none" />
                                                                    </td>
                                                                    <td style="width: 50px" align="left">
                                                                        <asp:LinkButton ID="lbl152" data-placement="right" CssClass="board_Link tooltips"  OnCommand="lbl12_Click" runat="server" Style="text-align: center" ForeColor="White"></asp:LinkButton>
                                                                    </td>
                                                                </tr>
                                                                <tr>
                                                                    <td colspan="2" style="width: 35px">
                                                                    </td>
                                                                </tr>
                                                                <tr>
                                                                    <td style="width: 50px">
                                                                        <asp:Image ID="Img153" runat="server" Height="25px" Width="30px" Style="display: none" />
                                                                    </td>
                                                                    <td style="width: 50px" align="left">
                                                                        <asp:LinkButton ID="lbl153" data-placement="right" CssClass="board_Link tooltips"  OnCommand="lbl12_Click" runat="server" Style="text-align: center" ForeColor="White"></asp:LinkButton>
                                                                    </td>
                                                                </tr>
                                                            </table>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
                <!--- End Board Row 3-->

                
            </div>
      <br />

           <div class="row-fluid hidden">
                    <div class="span12">
                        <div class="widget">
                            <div class="widget-title">
                                <h4>
                                    <i class="icon-coffee"></i>Board Split Details</h4>
                                <span class="tools"><a href="javascript:;" class="icon-chevron-down"></a></span>
                                  </div>
                            <div class="widget-body">
                                <div class="row-fluid">
                                    <span class="span12">
                                    <table style=" width:100%; " id="TABLE17" runat="server" visible="false">
                                                    <tr>
                                                        <td style="width: 80%" align="center">
                                                            
                                                        </td>
                                                    </tr>
                                                    <tr>
                                                        <td style="width: 80%; height: 70px;" align="center">
                                              <b>The following members may land on this board as they cycle out: </b>
                                                    <br />
                                                    <br />
                                                    <font size="1px">PLEASE NOTE: This is an estimate only (as on
                                                        <asp:label id="lblTime" runat="server"></asp:label>) and is not guaranteed.<br />
                                                        Other members may also land on this board which are not included in this list.</font><br />
                                                        </td>
                                                    </tr>
                                                    <tr>
                                                        <td style="width: 100%" align="center">
                                                            <asp:DataList ID="DataList1" runat="server" RepeatColumns="4" RepeatDirection="Horizontal" Width="100%" OnItemDataBound="DataList1_ItemDataBound" Height="87px" OnItemCommand="DataList1_ItemCommand">
                                                                <ItemTemplate>
                                                                    <table style="width: 100%; ">
                                                                        <tr>
                                                                            <td align="center">
                                                                                <asp:HiddenField ID="hf1" runat="server" Value='<%# Eval("RegNo") %>' />
                                                                                <table id="T"  runat="server" cellpadding="0" cellspacing="0" style="width: 100%; background-color:#1D9DA6; height: 85px;">
                                                                                    <tr>
                                                                                        <td align="center" colspan="1">
                                                                                            &nbsp;<asp:LinkButton ID="l1" data-placement="right" CssClass="board_Link1 tooltips numbers2"   runat="server" Font-Bold="True" ForeColor="White"></asp:LinkButton>
                                                                                        </td>
                                                                                    </tr>
                                                                                    <tr>
                                                                                        <td align="center">
                                                                                            &nbsp;<asp:LinkButton ID="l2" data-placement="right" CssClass="board_Link tooltips"   runat="server" ForeColor="White"></asp:LinkButton>
                                                                                        </td>
                                                                                    </tr>
                                                                                    <tr>
                                                                                        <td align="center">
                                                                                            &nbsp;<asp:LinkButton ID="l3" data-placement="right" CssClass="board_Link tooltips"   runat="server" ForeColor="White"></asp:LinkButton>
                                                                                        </td>
                                                                                    </tr>
                                                                                </table>
                                                                            </td>
                                                                        </tr>
                                                                        <tr>
                                                                            <td style="height: 40px;" align="center">
                                                                                <asp:Label ID="lblBDID" Font-Size="Smaller" runat="server"></asp:Label>
                                                                            </td>
                                                                        </tr>
                                                                    </table>
                                                                </ItemTemplate>
                                                                <%--<AlternatingItemTemplate>
                                                                    <table style="width: 125px; height: 70px;background-color:#1D9DA6;">
                                                                        <tr>
                                                                            <td align="center">
                                                                                <asp:HiddenField ID="hf1" runat="server" Value='<%# Eval("RegNo") %>' />
                                                                                <table id="T" runat="server" cellpadding="0" cellspacing="0" style="width: 80px; height: 55px;">
                                                                                    <tr>
                                                                                        <td align="center" colspan="1">
                                                                                            &nbsp;<asp:LinkButton ID="l1" CssClass="board_Link1" runat="server" Font-Bold="True" ForeColor="White"></asp:LinkButton>
                                                                                        </td>
                                                                                    </tr>
                                                                                    <tr>
                                                                                        <td align="center">
                                                                                            &nbsp;<asp:LinkButton ID="l2" CssClass="board_Link" runat="server" ForeColor="White"></asp:LinkButton>
                                                                                        </td>
                                                                                    </tr>
                                                                                    <tr>
                                                                                        <td align="center">
                                                                                            &nbsp;<asp:LinkButton ID="l3" CssClass="board_Link" runat="server" ForeColor="White"></asp:LinkButton>
                                                                                        </td>
                                                                                    </tr>
                                                                                </table>
                                                                            </td>
                                                                        </tr>
                                                                        <tr>
                                                                            <td style="height: 40px;" align="center">
                                                                                <asp:Label ID="lblBDID" Font-Size="Smaller" runat="server"></asp:Label>
                                                                            </td>
                                                                        </tr>
                                                                    </table>
                                                                </AlternatingItemTemplate>--%>
                                                            </asp:DataList>
                                                        </td>
                                                    </tr>
                                                </table>
                                    </span>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
                <asp:Label ID="lblMsg" runat="server" Font-Names="Verdana" Font-Size="Small" ForeColor="#C00000"></asp:Label>
                                    <asp:Literal ID="Literal1" runat="server"></asp:Literal><br />
                                    <asp:HiddenField ID="HiddenField1" runat="server" />
   
            <!-- END BOARD CONTENT -->
        </div>
        <!-- END PAGE CONTAINER-->
    </div>
    <!-- END PAGE -->
</asp:Content>
