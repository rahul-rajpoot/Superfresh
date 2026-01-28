<%@ Page Title="" Language="C#" MasterPageFile="~/BOA/AdminMaster.master" AutoEventWireup="true" CodeFile="Binarytree.aspx.cs" Inherits="BOA_BinaryTree" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="Server">

    <link href="https://fonts.googleapis.com/css?family=Open+Sans:300,300i,400,400i,600,600i,700,700i%7CQuicksand:300,400,500,700" rel="stylesheet" />
    <!-- BEGIN VENDOR CSS-->
    <link rel="stylesheet" type="text/css" href="../BOM/d_newcss/css/vendors.css" />
    <link rel="stylesheet" type="text/css" href="../BOM/d_newcss/vendors/css/weather-icons/climacons.min.css" />
    <link rel="stylesheet" type="text/css" href="../BOM/d_newcss/fonts/meteocons/style.css" />
    <link rel="stylesheet" type="text/css" href="../BOM/d_newcss/fonts/font/css/all.css" />
    <link rel="stylesheet" type="text/css" href="../BOM/d_newcss/vendors/css/charts/morris.css" />
    <link rel="stylesheet" type="text/css" href="../BOM/d_newcss/vendors/css/charts/chartist.css" />
    <link rel="stylesheet" type="text/css" href="../BOM/d_newcss/vendors/css/charts/chartist-plugin-tooltip.css" />
    <!-- END VENDOR CSS-->
    <!-- BEGIN MODERN CSS-->
    <link rel="stylesheet" type="text/css" href="../BOM/d_newcss/css/app.css" />
    <!-- END MODERN CSS-->
    <!-- BEGIN Page Level CSS-->
    <link rel="stylesheet" type="text/css" href="../BOM/d_newcss/css/core/menu/menu-types/vertical-menu-modern.css" />
    <link rel="stylesheet" type="text/css" href="../BOM/d_newcss/css/core/colors/palette-gradient.css" />
    <link rel="stylesheet" type="text/css" href="../BOM/d_newcss/fonts/simple-line-icons/style.css" />
    <link rel="stylesheet" type="text/css" href="../BOM/d_newcss/fonts/line-awesome/css/line-awesome.css" />
    <link rel="stylesheet" type="text/css" href="../BOM/d_newcss/css/core/colors/palette-gradient.css" />
    <link rel="stylesheet" type="text/css" href="../BOM/d_newcss/css/pages/timeline.css" />
    <link rel="stylesheet" type="text/css" href="../BOM/d_newcss/css/pages/dashboard-ecommerce.css" />
    <!-- END Page Level CSS-->
    <!-- BEGIN Custom CSS-->
    <link rel="stylesheet" type="text/css" href="../BOM/d_newcss/css/style.css" />
    <!-- END Custom CSS-->
    <!----JQUERY------->
    <script src="../js/jquery-1.8.2.min.js"></script>
    <script src="https://cdn.jsdelivr.net/clipboard.js/1.5.3/clipboard.min.js"></script>
     <script>

         $(window).load(function () {
             $('#21').addClass('active');
             $('#67').addClass('active1111');
         });

</script>  
    <style>
        .active1111 {
        background-color:#f9f9f9 !important;
        }
    </style> 
    <script type="text/javascript">
        //---------For Gray Box refress set true(Rupesh 28-07-11)---
        GB_myShow = function (caption, url, height, width, is_reload_on_close) {
            var options = {
                caption: caption,
                height: height || 500,
                width: width || 500,
                center_win: true,
                fullscreen: false,
                overlay_click_close: true,
                show_loading: true,
                reload_on_close: is_reload_on_close || false
            }
            var win = new GB_Window(options);
            return win.show(url);
        }
    </script>
    <script type="text/javascript">

        var dhtmlgoodies_tooltip = false;
        var dhtmlgoodies_tooltipShadow = false;
        var dhtmlgoodies_shadowSize = 4;
        var dhtmlgoodies_tooltipMaxWidth = 400;
        var dhtmlgoodies_tooltipMinWidth = 100;
        var dhtmlgoodies_iframe = false;
        var tooltip_is_msie = (navigator.userAgent.indexOf('MSIE') >= 0 && navigator.userAgent.indexOf('opera') == -1 && document.all) ? true : false;
        function showTooltip(e, tooltipTxt) {

            var bodyWidth = Math.max(document.body.clientWidth, document.documentElement.clientWidth) - 20;

            if (!dhtmlgoodies_tooltip) {
                dhtmlgoodies_tooltip = document.createElement('DIV');
                dhtmlgoodies_tooltip.id = 'dhtmlgoodies_tooltip';
                dhtmlgoodies_tooltipShadow = document.createElement('DIV');
                dhtmlgoodies_tooltipShadow.id = 'dhtmlgoodies_tooltipShadow';

                document.body.appendChild(dhtmlgoodies_tooltip);
                document.body.appendChild(dhtmlgoodies_tooltipShadow);

                if (tooltip_is_msie) {
                    dhtmlgoodies_iframe = document.createElement('IFRAME');
                    dhtmlgoodies_iframe.frameborder = '5';
                    dhtmlgoodies_iframe.style.backgroundColor = '#FFFFFF';
                    dhtmlgoodies_iframe.src = '#';
                    dhtmlgoodies_iframe.style.zIndex = 100;
                    dhtmlgoodies_iframe.style.position = 'absolute';
                    document.body.appendChild(dhtmlgoodies_iframe);
                }

            }

            dhtmlgoodies_tooltip.style.display = 'block';
            dhtmlgoodies_tooltipShadow.style.display = 'block';
            if (tooltip_is_msie) dhtmlgoodies_iframe.style.display = 'block';

            var st = Math.max(document.body.scrollTop, document.documentElement.scrollTop);
            if (navigator.userAgent.toLowerCase().indexOf('safari') >= 0) st = 0;
            var leftPos = e.clientX + 10;

            dhtmlgoodies_tooltip.style.width = null; // Reset style width if it's set 
            dhtmlgoodies_tooltip.innerHTML = tooltipTxt;
            dhtmlgoodies_tooltip.style.left = leftPos + 'px';
            dhtmlgoodies_tooltip.style.top = e.clientY + 10 + st + 'px';


            dhtmlgoodies_tooltipShadow.style.left = leftPos + dhtmlgoodies_shadowSize + 'px';
            dhtmlgoodies_tooltipShadow.style.top = e.clientY + 10 + st + dhtmlgoodies_shadowSize + 'px';

            if (dhtmlgoodies_tooltip.offsetWidth > dhtmlgoodies_tooltipMaxWidth) {	/* Exceeding max width of tooltip ? */
                dhtmlgoodies_tooltip.style.width = dhtmlgoodies_tooltipMaxWidth + 'px';
            }

            var tooltipWidth = dhtmlgoodies_tooltip.offsetWidth;
            if (tooltipWidth < dhtmlgoodies_tooltipMinWidth) tooltipWidth = dhtmlgoodies_tooltipMinWidth;


            dhtmlgoodies_tooltip.style.width = tooltipWidth + 'px';
            dhtmlgoodies_tooltipShadow.style.width = dhtmlgoodies_tooltip.offsetWidth + 'px';
            dhtmlgoodies_tooltipShadow.style.height = dhtmlgoodies_tooltip.offsetHeight + 'px';

            if ((leftPos + tooltipWidth) > bodyWidth) {
                dhtmlgoodies_tooltip.style.left = (dhtmlgoodies_tooltipShadow.style.left.replace('px', '') - ((leftPos + tooltipWidth) - bodyWidth)) + 'px';
                dhtmlgoodies_tooltipShadow.style.left = (dhtmlgoodies_tooltipShadow.style.left.replace('px', '') - ((leftPos + tooltipWidth) - bodyWidth) + dhtmlgoodies_shadowSize) + 'px';
            }

            if (tooltip_is_msie) {
                dhtmlgoodies_iframe.style.left = dhtmlgoodies_tooltip.style.left;
                dhtmlgoodies_iframe.style.top = dhtmlgoodies_tooltip.style.top;
                dhtmlgoodies_iframe.style.width = dhtmlgoodies_tooltip.offsetWidth + 'px';
                dhtmlgoodies_iframe.style.height = dhtmlgoodies_tooltip.offsetHeight + 'px';
            }
        }
        function hideTooltip() {
            dhtmlgoodies_tooltip.style.display = 'none';
            dhtmlgoodies_tooltipShadow.style.display = 'none';
            if (tooltip_is_msie) dhtmlgoodies_iframe.style.display = 'none';
        }





        //_______________________________________________ Print _________________________________________

        function callPrint() {
            w = window.open("printwelcome.htm?name=E-pin List", "", "location=0,status=1,scrollbars=1,width=1300,height=650");
            w.moveTo(0, 0);
        }

        //________________________________________________Cancel   _________________________________
    </script>

</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="Server">
        <div class="main-content">
   <div class="app-content content">
  <div class="content-wrapper" style="padding: 0rem;">
    <div class="content-header row">
      <div class="content-header-left col-md-6 col-12 mb-2 breadcrumb-new">
       <h3 class="content-header-title mb-0 d-inline-block">Matching Tree</h3>
        <div class="row breadcrumbs-top d-inline-block">
          <div class="breadcrumb-wrapper col-12">
            <ol class="breadcrumb">
			<li class="breadcrumb-item"><a href="Default.aspx">Home</a> </li>
              <li class="breadcrumb-item"><a href="#">Network Manager</a> </li>
              <li class="breadcrumb-item active">Matching Tree</li>
            </ol>
          </div>
        </div>
      </div>

         <div class="content-header-left col-md-6 col-12 mb-2 breadcrumb-new">
        <div class="row breadcrumbs-top d-inline-block pull-right">
       
									<div class="form-group col-12 mb-2">
										<div class="input-group text-right">
										   <asp:TextBox ID="TextBox1" runat="server" class="form-control" placeholder="Quick Member Tree Search"></asp:TextBox>
											<div class="input-group-append">

                                                     <button type="button" class="input-group-text" id="Button12" runat="server" onclick="if (!Validate_Textbox()) {return false;}"
            onserverclick="btn_Click">
            <i class="la la-sitemap"></i>
        </button>
											</div>
										</div>
									</div>
             <div class="">     
        <script>
            function Validate_Textbox(textvalue) {
                var textvalues = $('#<%= TextBox1.ClientID %>').val();
                if (textvalues.length <= 0) {
                    alert("Please Enter UserID");
                    return false;
                }
                else {
                    return true;
                }


            }
        </script>
    </div>
          </div>
        
      </div>
    </div>   
     <div class="content-header row"> </div>
    <div class="content-body"><!-- eCommerce statistic --> 
      <!-- Basic Horizontal Timeline -->
      <div class="row match-height">
          <div class="col-xl-6 col-lg-6">
          <div class="card">
            <div class="card-header">
              <h4 class="card-title"><i class="ft-arrow-left"></i> Left</h4>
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
                    <table class="table table-bordered table-hover">
                        <thead style="display:none">
                            <tr style="background-color: #DDD; color: #666;">
                                <th width="25%" class="nopad" style="text-align: center;">Member
                                </th>
                                <th width="25%" class="nopad" style="text-align: center;">B/F
                                </th>
                                <th width="25%" class="nopad" style="text-align: center;">Current
                                </th>
                                <th width="25%" class="nopad" style="text-align: center;">Total
                                </th>
                            </tr>
                        </thead>
                        <tr  style="display:none">
                            <td class="nopad" style="text-align: center;">
                                <strong>Not Active</strong>
                            </td>
                            <td class="nopad" style="text-align: center;">
                                <asp:Label ID="GrayPL" runat="server">0</asp:Label>
                            </td>
                            <td class="nopad" style="text-align: center;">
                                <asp:Label ID="GrayCL" runat="server">0</asp:Label>
                            </td>
                            <td colspan="1" class="nopad" style="text-align: center;">
                                <asp:Label ID="GrayTL" runat="server">0</asp:Label>
                            </td>
                        </tr>
                        <tr  style="display:none">
                            <td class="nopad" style="text-align: center;">
                                <strong>Active</strong>
                            </td>
                            <td class="nopad" style="text-align: center;">
                                <asp:Label ID="LP" runat="server">0</asp:Label>
                            </td>
                            <td class="nopad" style="text-align: center;">
                                <asp:Label ID="LC" runat="server">0</asp:Label>
                            </td>
                            <td colspan="1" class="nopad" style="text-align: center;">
                                <asp:Label ID="LT" runat="server">0</asp:Label>
                            </td>
                        </tr>
                        <thead>
                            <tr style="background-color: #DDD; color: #666;">
                                <th colspan="4" width="25%" class="nopad" style="text-align: center; height: 15px"></th>
                            </tr>
                        </thead>
                        <tr>
                            <td width="25%" rowspan="2" class="nopad" style="text-align: center; vertical-align: bottom">PV </td>
                            <td width="25%" class="nopad" style="text-align: center;">B/F
                            </td>
                            <td width="25%" class="nopad" style="text-align: center;">Current
                            </td>
                            <td colspan="2" width="25%" class="nopad" style="text-align: left;">Total
                            </td>
                        </tr>
                        <tr>
                            <td class="nopad" style="text-align: center;">
                                <asp:Label ID="LPVP" runat="server">0.0</asp:Label>
                            </td>
                            <td class="nopad" style="text-align: center;">
                                <asp:Label ID="LPVC" runat="server">0.0</asp:Label>
                            </td>
                            <td class="nopad" colspan="2" style="text-align: left;">
                                <asp:Label ID="LPVT" runat="server">0.0</asp:Label>
                            </td>
                        </tr>
                    </table>
              </div>
            </div>
          </div>
        </div>    
          <div class="col-xl-6 col-lg-6">
          <div class="card">
            <div class="card-header">
              <h4 class="card-title"><i class="ft-arrow-right"></i> Right</h4>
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
                    <table class="table table-bordered table-hover">
                        <thead  style="display:none">
                            <tr style="background-color: #DDD; color: #666;">
                                <th width="25%" class="nopad" style="text-align: center;">Member
                                </th>
                                <th width="25%" class="nopad" style="text-align: center;">B/F
                                </th>
                                <th width="25%" class="nopad" style="text-align: center;">Current
                                </th>
                                <th width="25%" class="nopad" style="text-align: center;">Total
                                </th>
                            </tr>
                        </thead>
                        <tr  style="display:none">
                            <td class="nopad" style="text-align: center;">
                                <strong>Not Active</strong>
                            </td>
                            <td class="nopad" style="text-align: center;">
                                <asp:Label ID="GrayRP" runat="server">0.0</asp:Label>
                            </td>
                            <td class="nopad" style="text-align: center;">
                                <asp:Label ID="GrayRC" runat="server">0.0</asp:Label>
                            </td>
                            <td colspan="1" class="nopad" style="text-align: center;">
                                <asp:Label ID="GrayRT" runat="server">0.0</asp:Label>
                            </td>
                        </tr>
                        <tr  style="display:none">
                            <td class="nopad" style="text-align: center;">
                                <strong>Active</strong>
                            </td>
                            <td class="nopad" style="text-align: center;">
                                <asp:Label ID="RP" runat="server" Text="0">0</asp:Label>
                            </td>
                            <td class="nopad" style="text-align: center;">
                                <asp:Label ID="RC" runat="server">0</asp:Label>
                            </td>
                            <td colspan="1" class="nopad" style="text-align: center;">
                                <asp:Label ID="RT" runat="server">0</asp:Label>
                            </td>
                        </tr>
                        <thead>
                            <tr style="background-color: #DDD; color: #666;">
                                <th colspan="4" width="25%" class="nopad" style="text-align: center; height: 15px"></th>
                            </tr>
                        </thead>
                        <tr>
                            <td width="25%" rowspan="2" class="nopad" style="text-align: center; vertical-align: bottom">PV
                            </td>
                            <td width="25%" class="nopad" style="text-align: center;">B/F
                            </td>
                            <td width="25%" class="nopad" style="text-align: center;">Current
                            </td>
                            <td colspan="2" width="25%" class="nopad" style="text-align: left;">Total
                            </td>
                        </tr>
                        <tr>
                            <td class="nopad" style="text-align: center;">
                                <asp:Label ID="RPVP" runat="server">0.0</asp:Label>
                            </td>
                            <td class="nopad" style="text-align: center;">
                                <asp:Label ID="RPVC" runat="server">0.0</asp:Label>
                            </td>
                            <td class="nopad" colspan="2" style="text-align: left;">
                                <asp:Label ID="RPVT" runat="server">0.0</asp:Label>
                            </td>
                        </tr>
                    </table>
              </div>
            </div>
          </div>
        </div>
          
           <div class="col-xl-12 col-lg-12">
          <div class="card">

           <div class="card-header carddhaheader">
              <h4 class="card-title"><i class="la la-sitemap"></i> Matching Tree</h4>
              <a class="heading-elements-toggle"><i class="la la-ellipsis-v font-medium-3"></i></a>
              <div class="heading-elements">
                <ul class="list-inline mb-0">
                  <li><a data-action="collapse"><i class="ft-minus"></i></a></li>
                  <li><a data-action="reload"><i class="ft-rotate-cw"></i></a></li>
                  <li><a data-action="expand"><i class="ft-maximize"></i></a></li>
                   <li><a data-action="download" onclick="tableToExcel('example', 'KYC-PIN List' , 'ALL LIST of KYC-PIN List ');"><i class="ft-download-cloud"></i></a></li>
                   <li><a data-action="printer" onclick="return callPrint();"><i class="ft-printer"></i></a></li>
                   <li><a data-action="close"><i class="ft-x"></i></a></li>
                </ul>
              </div>
            </div>
               <div class="card-content collpase show">
              <div class="card-body card-bodyother">
            <!-- END PAGE HEADER-->
    <!-- BOARD CONTENT -->
    <!-- END OVERVIEW STATISTIC BARS-->
    <div id="errorDiv" runat="server" visible="false" class="alert alert-error">
        <button data-dismiss="alert" class="close">
            ×</button>
        <asp:Label ID="lblErrorText" runat="server" EnableViewState="false"></asp:Label>
    </div>
                            <div class="row button6col">
                                <div class="col-sm-2">
                                    <table  class="w-100 btn btn-outline-light mr-1 mb-1">
                                        <tr>
                                            <td>
                                                <img src="../img/0.png" style="width: 50px;" /></td>
                                            <td>
                                                <h5>Available </h5>
                                            </td>
                                        </tr>
                                    </table>
                                </div>
                                <div class="col-sm-2">
                                    <table  class="w-100 btn btn-outline-light mr-1 mb-1">
                                        <tr>
                                            <td>
                                                <img src="../img/1.png" style="width: 50px;" /></td>
                                            <td>
                                                <h5>Starter
                                                    <br/>
                                                    <span style="font-size: 12px;"><%=Session["A_CurrencySymbol"].ToString() %>950.00</span>
                                                </h5>
                                            </td>
                                        </tr>
                                    </table>
                                </div>
                                <div class="col-sm-2 hidden">
                                    <table  class="w-100 btn btn-outline-warning  mr-1 mb-1">
                                        <tr>
                                            <td>
                                                <img src="../img/10.png" style="width: 50px;" /></td>
                                            <td>
                                                <h5>Silver
                                                    <br/>
                                                    <span style="font-size: 12px;">2500€</span></h5>
                                            </td>
                                        </tr>
                                    </table>
                                </div>
                                <div  class="col-sm-2  hidden">
                                    <table  class="w-100 btn btn-outline-purple mr-1 mb-1">
                                        <tr>
                                            <td>
                                                <img src="../img/11.png" style="width: 50px;" /></td>
                                            <td>
                                                <h5>Gold
                                                    <br/>
                                                    <span style="font-size: 12px;">7500€</span></h5>
                                            </td>
                                        </tr>
                                    </table>
                                </div>
                                <div class="col-sm-2  hidden">
                                    <table  class="w-100 btn btn-outline-info mr-1 mb-1">
                                        <tr>
                                            <td>
                                                <img src="../img/12.png" style="width: 50px;" /></td>
                                            <td>
                                                <h5>Platinum
                                                    <br/>
                                                    <span style="font-size: 12px;">17500€</span></h5>
                                            </td>
                                        </tr>
                                    </table>
                                </div>
                                
                            </div>
                            <asp:HiddenField ID="HiddenField1" runat="server" />

                            <div class="widget-body" id="printT">

                            <div class="tabletreeandtree">
                                <table cellpadding="0" cellspacing="0" style="width: 100%; border-top-width: 1px; border-left-width: 1px; border-left-color: #da251c; border-bottom-width: 1px; border-bottom-color: #da251c; border-top-color: #da251c; border-right-width: 1px; border-right-color: #da251c;">
                                    <tr>
                                        <td align="center" class="row" colspan="10" style="height: 33px">
                                            <div style="display: none">
                                                <span style="font-size: 10pt"><strong>Search TMI Tree :
                                                    <asp:TextBox ID="TextBox2" runat="server" ValidationGroup="v1"></asp:TextBox>
                                                    <asp:Button ID="btn" runat="server" Text="Search Tree" CssClass="button" ValidationGroup="v1"
                                                        OnClick="btn_Click" />
                                                    <asp:RequiredFieldValidator ID="RequiredFieldValidator1" runat="server" ControlToValidate="TextBox1"
                                                        Display="None" ErrorMessage="Enter Distributor ID" SetFocusOnError="True" ValidationGroup="v1">*</asp:RequiredFieldValidator></strong>
                                                    <asp:Label ID="lblMsg" ForeColor="Red" runat="server"
                                                        EnableViewState="False"></asp:Label></span>
                                            </div>
                                        </td>
                                    </tr>
                                    <tr style="color: #000000;">
                                        <td style="width: 0%; height: 22px"></td>
                                        <td align="center" colspan="3" rowspan="2" valign="middle" style="padding-left: 5px; padding-bottom: 5px;">
                                           
                                        </td>
                                        <td align="center" colspan="2" style="height: 22px"></td>
                                        <td align="center" colspan="3" rowspan="2" style="padding-bottom: 5px;" valign="middle">
                                           
                                        </td>
                                        <td style="width: 6%; height: 22px"></td>
                                    </tr>
                                    <tr>
                                        <td style="width: 0%; height: 22px"></td>
                                        <td align="center" colspan="2" style="height: 22px">
                                            <table id="table1" runat="server" align="center" cellpadding="0" cellspacing="0"
                                                class="metro-overview  clearfix" style="text-align: left" width="120">
                                                <tr>
                                                    <td align="center" style="height: 21px">
                                                        <span runat="server" id="sp11"><a runat="server" id="anc11" style="color: White;"
                                                            title="Click To Details Of Distributor">
                                                            <asp:ImageButton ID="Img1" Height="40px" Width="40px" runat="server" OnClick="Img2_Click" />
                                                            <asp:Label ID="LBLT11" runat="server" Font-Names="Arial" ForeColor="Navy"></asp:Label>
                                                        </a></span>
                                                    </td>
                                                </tr>
                                                <tr>
                                                    <td align="center" style="height: 2px">
                                                        <asp:Label ID="lbl11" runat="server" Font-Names="Arial" ForeColor="Navy"></asp:Label>
                                                    </td>
                                                </tr>
                                                <tr>
                                                    <td align="center" style="height: 21px">
                                                        <asp:Label ID="lbl12" runat="server" Font-Names="Arial" ForeColor="Navy"></asp:Label>
                                                    </td>
                                                </tr>
                                                <tr>
                                                    <td align="center" style="height: 17px">
                                                        <asp:Label ID="lbl13" runat="server" Font-Names="Arial" ForeColor="Navy"></asp:Label>
                                                    </td>
                                                </tr>
                                            </table>
                                            <asp:HyperLink ID="lbl14" runat="server" Visible="False"></asp:HyperLink>
                                        </td>
                                        <td style="width: 6%; height: 22px"></td>
                                    </tr>
                                    <tr>
                                        <td style="width: 0%;"></td>
                                        <td align="center" colspan="8" style="">
                                            <table style="border-right: #da251c 2px solid; border-top: #da251c 2px solid; border-left: #da251c 2px solid; width: 50%">
                                                <tr>
                                                    <td style="width: 50%;; height:40px;"></td>
                                                </tr>
                                            </table>
                                        </td>
                                        <td style="width: 6%;"></td>
                                    </tr>
                                    <tr>
                                        <td style="width: 0%;"></td>
                                        <td align="center" colspan="4" style="width: 700px; height: 22px">
                                            <table id="table2" runat="server" cellpadding="0" cellspacing="0" class="border11 metro-overview  clearfix"
                                                style="width: 200px">
                                                <tr>
                                                    <td align="center" style="width: 200px;">
                                                        <span runat="server" id="sp21"><a runat="server" id="anc21" style="color: White;"
                                                            title="Click To Details Of Distributor">
                                                            <asp:ImageButton ID="Img2" Height="40px" Width="40px" runat="server" OnClick="Img2_Click" />
                                                            <asp:Label ID="LBLT21" runat="server" Font-Names="Arial" ForeColor="Navy"></asp:Label>
                                                        </a></span>
                                                    </td>
                                                </tr>
                                                <tr>
                                                    <td align="center" style="width: 200px;">
                                                        <asp:Label ID="lbl21" runat="server" Font-Names="Arial" ForeColor="Navy"></asp:Label>
                                                        <asp:Label ID="lbl22" runat="server" Font-Names="Arial" ForeColor="Navy"></asp:Label><span
                                                            style="font-size: 8pt; color: white; font-family: Arial"></span>
                                                    </td>
                                                </tr>
                                                <tr>
                                                    <td align="center" style="width: 200px">
                                                        <span style="font-size: 8pt; color: white; font-family: Arial">
                                                            <asp:Label ID="lbl23" runat="server" Font-Names="Arial" ForeColor="Navy"></asp:Label></span>
                                                    </td>
                                                </tr>
                                            </table>
                                            <asp:HyperLink ID="lbl24" runat="server" Visible="False" Font-Names="Arial">[lbl24]</asp:HyperLink>
                                        </td>
                                        <td align="center" colspan="4" style="width: 700px;" valign="top">
                                            <table id="table3" runat="server" cellpadding="0" cellspacing="0" class="border11 metro-overview  clearfix"
                                                width="200">
                                                <tr>
                                                    <td align="center" style="width: 200px"><span runat="server" id="sp31"><a runat="server" id="anc31" style="color: White;"
                                                        title="Click To Details Of Distributor"><asp:ImageButton ID="Img3" Height="40px"
                                                            Width="40px" runat="server" OnClick="Img2_Click" />
                                                        <asp:Label ID="LBLT31" runat="server" Font-Names="Arial" ForeColor="Navy"></asp:Label>
                                                    </a></span>
                                                    </td>
                                                </tr>
                                                <tr>
                                                    <td align="center" style="width: 200px;">
                                                        <asp:Label ID="lbl31" runat="server" Font-Names="Arial" ForeColor="Navy"></asp:Label>
                                                        <asp:Label ID="lbl32" runat="server" Font-Names="Arial" ForeColor="Navy"></asp:Label><span
                                                            style="font-size: 8pt; color: white; font-family: Arial"></span>
                                                    </td>
                                                </tr>
                                                <tr>
                                                    <td align="center" style="width: 200px">
                                                        <span style="font-size: 8pt; color: white; font-family: Arial">
                                                            <asp:Label ID="lbl33" runat="server" Font-Names="Arial" ForeColor="Navy"></asp:Label></span>
                                                    </td>
                                                </tr>
                                            </table>
                                            <asp:HyperLink ID="lbl34" runat="server" Visible="False" Font-Names="Arial">[lbl34]</asp:HyperLink>
                                        </td>
                                        <td style="width: 6%;"></td>
                                    </tr>
                                    
                                    <tr>
                                        <td style="width: 0%;"></td>
                                        <td align="center" colspan="4" style=""><table style="border-right: #da251c 2px solid; border-top: #da251c 2px solid; border-left: #da251c 2px solid; width: 50%">
                                            <tr>
                                                <td style="width: 50%; height:40px;"></td>
                                            </tr>
                                        </table>
                                        </td>
                                        <td align="center" colspan="4" style=""><table style="border-right: #da251c 2px solid; border-top: #da251c 2px solid; border-left: #da251c 2px solid; width: 50%">
                                            <tr>
                                                <td style="width: 50%; height:40px;"></td>
                                            </tr>
                                        </table>
                                        </td>
                                        <td style="width: 6%;"></td>
                                    </tr>
                                    <tr>
                                        <td style="width: 0%;"></td>
                                        <td align="center" colspan="2" style="width: 300px;">
                                            <table id="table4" runat="server" cellpadding="0" cellspacing="0" class="border11 metro-overview  clearfix"
                                                style="text-align: left" width="150">
                                                <tr>
                                                    <td align="center">
                                                        <span runat="server" id="sp41"><a runat="server" id="anc41" style="color: White;"
                                                            title="Click To Details Of Distributor">
                                                            <asp:ImageButton ID="Img4" Height="40px" Width="40px" runat="server" OnClick="Img2_Click" />
                                                            <asp:Label ID="LBLT41" runat="server" Font-Names="Arial" ForeColor="Navy"></asp:Label>
                                                        </a></span>
                                                    </td>
                                                </tr>
                                                <tr>
                                                    <td align="center" style="width: 150px">
                                                        <asp:Label ID="lbl41" runat="server" Font-Names="Arial" ForeColor="Navy"></asp:Label>
                                                        <asp:Label ID="lbl42" runat="server" Font-Names="Arial" ForeColor="Navy"></asp:Label><span
                                                            style="font-size: 8pt; color: white; font-family: Arial"></span>
                                                    </td>
                                                </tr>
                                                <tr>
                                                    <td align="center" style="width: 150px">
                                                        <span style="font-size: 8pt; color: white; font-family: Arial">
                                                            <asp:Label ID="lbl43" runat="server" Font-Names="Arial" ForeColor="Navy"></asp:Label></span>
                                                    </td>
                                                </tr>
                                            </table>
                                            <asp:HyperLink ID="lbl44" runat="server" Visible="False" Font-Names="Arial">[lbl44]</asp:HyperLink>
                                        </td>
                                        <td align="center" colspan="2" style="width: 300px;">
                                            <table id="table5" runat="server" cellpadding="0" cellspacing="0" class="border11 metro-overview  clearfix"
                                                style="text-align: left" width="150">
                                                <tr>
                                                    <td align="center"><span runat="server" id="sp51"><a runat="server" id="anc51" style="color: White;"
                                                        title="Click To Details Of Distributor"><asp:ImageButton ID="Img5" Height="40px"
                                                            Width="40px" runat="server" OnClick="Img2_Click" />
                                                        <asp:Label ID="LBLT51" runat="server" Font-Names="Arial" ForeColor="Navy"></asp:Label>
                                                    </a></span>
                                                    </td>
                                                </tr>
                                                <tr>
                                                    <td align="center" style="width: 150px">
                                                        <asp:Label ID="lbl51" runat="server" Font-Names="Arial" ForeColor="Navy"></asp:Label>
                                                        <asp:Label ID="lbl52" runat="server" Font-Names="Arial" ForeColor="Navy"></asp:Label><span
                                                            style="font-size: 8pt; color: white; font-family: Arial"></span>
                                                    </td>
                                                </tr>
                                                <tr>
                                                    <td align="center" style="width: 150px">
                                                        <span style="font-size: 8pt; color: white; font-family: Arial">
                                                            <asp:Label ID="lbl53" runat="server" Font-Names="Arial" ForeColor="Navy"></asp:Label></span>
                                                    </td>
                                                </tr>
                                            </table>
                                            <asp:HyperLink ID="lbl54" runat="server" Visible="False" Font-Names="Arial">[lbl54]</asp:HyperLink>
                                        </td>
                                        <td align="center" colspan="2" style="width: 300px;" valign="top">
                                            <table id="table6" runat="server" cellpadding="0" cellspacing="0" class="border11 metro-overview  clearfix"
                                                style="width: 150px; text-align: left">
                                                <tr>
                                                    <td align="center" style=""></td>
                                                </tr>
                                                <tr>
                                                    <td align="center">
                                                        <span runat="server" id="sp61"><a runat="server" id="anc61" style="color: White;"
                                                            title="Click To Details Of Distributor">
                                                            <asp:ImageButton ID="Img6" Height="40px" Width="40px" runat="server" OnClick="Img2_Click" /><asp:Label
                                                                ID="LBLT61" runat="server" Font-Names="Arial" ForeColor="Navy"></asp:Label>
                                                        </a></span>
                                                    </td>
                                                </tr>
                                                <tr>
                                                    <td align="center" style="width: 150px">
                                                        <asp:Label ID="lbl61" runat="server" Font-Names="Arial" ForeColor="Navy"></asp:Label>
                                                        <asp:Label ID="lbl62" runat="server" Font-Names="Arial" ForeColor="Navy"></asp:Label><span
                                                            style="font-size: 8pt; color: white; font-family: Arial"></span>
                                                    </td>
                                                </tr>
                                                <tr>
                                                    <td align="center" style="width: 150px;">
                                                        <span style="font-size: 8pt; color: white; font-family: Arial">
                                                            <asp:Label ID="lbl63" runat="server" Font-Names="Arial" ForeColor="Navy"></asp:Label></span>
                                                    </td>
                                                </tr>
                                                <tr>
                                                    <td align="center" style="width: 150px;">
                                                        <asp:HyperLink ID="lbl64" runat="server" Visible="False" Font-Names="Arial">[lbl64]</asp:HyperLink>
                                                    </td>
                                                </tr>
                                            </table>
                                        </td>
                                        <td align="center" colspan="2" style="width: 300px;" valign="top">
                                            <table id="table7" runat="server" cellpadding="0" cellspacing="0" class="border11 metro-overview  clearfix"
                                                style="width: 150px; text-align: left">
                                                <tr>
                                                    <td align="center" style=""></td>
                                                </tr>
                                                <tr>
                                                    <td align="center" style="">
                                                        <span runat="server" id="sp71"><a runat="server" id="anc71" style="color: White;"
                                                            title="Click To Details Of Distributor">
                                                            <asp:ImageButton ID="Img7" Height="40px" Width="40px" runat="server" OnClick="Img2_Click" /><asp:Label
                                                                ID="LBLT71" runat="server" Font-Names="Arial" ForeColor="Navy"></asp:Label>
                                                        </a></span>
                                                    </td>
                                                </tr>
                                                <tr>
                                                    <td align="center" style="width: 150px">
                                                        <asp:Label ID="lbl71" runat="server" Font-Names="Arial" ForeColor="Navy"></asp:Label>
                                                        <asp:Label ID="lbl72" runat="server" Font-Names="Arial" ForeColor="Navy"></asp:Label><span
                                                            style="font-size: 8pt; color: white; font-family: Arial"></span>
                                                    </td>
                                                </tr>
                                                <tr>
                                                    <td align="center" style="width: 150px">
                                                        <span style="font-size: 8pt; color: white; font-family: Arial">
                                                            <asp:Label ID="lbl73" runat="server" Font-Names="Arial" ForeColor="Navy"></asp:Label></span>
                                                    </td>
                                                </tr>
                                                <tr>
                                                    <td align="center" style="width: 150px">
                                                        <asp:HyperLink ID="lbl74" runat="server" Visible="False" Font-Names="Arial">[lbl74]</asp:HyperLink>
                                                    </td>
                                                </tr>
                                            </table>
                                        </td>
                                        <td style="width: 6%;"></td>
                                    </tr>
                                    <tr>
                                        <td colspan="10" style=""></td>
                                    </tr>
                                    <tr>
                                        <td style="width: 0%;"></td>
                                        <td align="center" colspan="2" style=""><table style="border-right: #da251c 2px solid; border-top: #da251c 2px solid; border-left: #da251c 2px solid; width: 50%">
                                            <tr>
                                                <td style="width: 50%; height:40px;"></td>
                                            </tr>
                                        </table>
                                        </td>
                                        <td align="center" colspan="2" style=""><table style="border-right: #da251c 2px solid; border-top: #da251c 2px solid; border-left: #da251c 2px solid; width: 50%">
                                            <tr>
                                                <td style="width: 50%; height:40px;"></td>
                                            </tr>
                                        </table>
                                        </td>
                                        <td align="center" colspan="2" style=""><table style="border-right: #da251c 2px solid; border-top: #da251c 2px solid; border-left: #da251c 2px solid; width: 50%">
                                            <tr>
                                                <td style="width: 50%; height:40px;"></td>
                                            </tr>
                                        </table>
                                        </td>
                                        <td align="center" colspan="2" style=""><table style="border-right: #da251c 2px solid; border-top: #da251c 2px solid; border-left: #da251c 2px solid; width: 50%">
                                            <tr>
                                                <td style="width: 50%; height:40px;"></td>
                                            </tr>
                                        </table>
                                        </td>
                                        <td style="width: 6%;"></td>
                                    </tr>
                                    <tr>
                                        <td style="width: 2%; height: 31px"></td>
                                        <td align="center" style="width: 12%; height: 31px" valign="top">
                                            <table id="table8" runat="server" cellpadding="0" cellspacing="0" class="border11 metro-overview  clearfix"
                                                style="width: 100px">
                                                <tr>
                                                    <td align="center" style="width: 100px"></td>
                                                </tr>
                                                <tr>
                                                    <td align="center" style="width: 100px">
                                                        <span runat="server" id="sp81"><a runat="server" id="anc81" style="color: White;"
                                                            title="Click To Details Of Distributor">
                                                            <asp:ImageButton ID="Img8" Height="40px" Width="40px" runat="server" OnClick="Img2_Click" /><asp:Label
                                                                ID="LBLT81" runat="server" Font-Names="Arial" ForeColor="Navy"></asp:Label>
                                                        </a></span>
                                                    </td>
                                                </tr>
                                                <tr>
                                                    <td align="center" style="width: 100px">
                                                        <asp:Label ID="lbl81" runat="server" Font-Names="Arial" ForeColor="Navy"></asp:Label>
                                                        <asp:Label ID="lbl82" runat="server" Font-Names="Arial" ForeColor="Navy"></asp:Label>
                                                    </td>
                                                </tr>
                                               
                                                <tr>
                                                    <td align="center" style="width: 100px">
                                                        <span style="font-size: 8pt; color: white; font-family: Arial">
                                                            <asp:Label ID="lbl83" runat="server" Font-Names="Arial" ForeColor="Navy"></asp:Label></span>
                                                    </td>
                                                </tr>
                                                <tr>
                                                    <td align="center" style="width: 100px">
                                                        <asp:HyperLink ID="lbl84" runat="server" Visible="False" Font-Names="Arial">[lbl84]</asp:HyperLink>
                                                    </td>
                                                </tr>
                                            </table>
                                        </td>
                                        <td align="center" style="width: 12%; height: 31px" valign="top">
                                            <table id="table9" runat="server" cellpadding="0" cellspacing="0" class="border11 metro-overview  clearfix"
                                                width="100">
                                                <tr>
                                                    <td align="center"></td>
                                                </tr>
                                                <tr>
                                                    <td align="center">
                                                        <span runat="server" id="sp91"><a runat="server" id="anc91" style="color: White;"
                                                            title="Click To Details Of Distributor">
                                                            <asp:ImageButton ID="Img9" Height="40px" Width="40px" runat="server" OnClick="Img2_Click" /><asp:Label
                                                                ID="LBLT91" runat="server" Font-Names="Arial" ForeColor="Navy"></asp:Label>
                                                        </a></span>
                                                    </td>
                                                </tr>
                                                <tr>
                                                    <td align="center" style="width: 100px">
                                                        <asp:Label ID="lbl91" runat="server" Font-Names="Arial" ForeColor="Navy"></asp:Label>
                                                        <asp:Label ID="lbl92" runat="server" Font-Names="Arial" ForeColor="Navy"></asp:Label><span
                                                            style="font-size: 8pt; color: white; font-family: Arial"></span>
                                                    </td>
                                                </tr>
                                                <tr>
                                                    <td align="center" style="width: 100px">
                                                        <span style="font-size: 8pt; color: white; font-family: Arial">
                                                            <asp:Label ID="lbl93" runat="server" Font-Names="Arial" ForeColor="Navy"></asp:Label></span>
                                                    </td>
                                                </tr>
                                                <tr>
                                                    <td align="center" style="width: 100px">
                                                        <asp:HyperLink ID="lbl94" runat="server" Visible="False">[lbl94]</asp:HyperLink>
                                                    </td>
                                                </tr>
                                            </table>
                                        </td>
                                        <td align="center" style="width: 12%; height: 31px" valign="top">
                                            <table id="table10" runat="server" cellpadding="0" cellspacing="0" class="border11 metro-overview  clearfix"
                                                style="width: 100px">
                                                <tr>
                                                    <td align="center"></td>
                                                </tr>
                                                <tr>
                                                    <td align="center">
                                                        <span runat="server" id="sp101"><a runat="server" id="anc101" style="color: White;"
                                                            title="Click To Details Of Distributor">
                                                            <asp:ImageButton ID="Img10" Height="40px" Width="40px" runat="server" OnClick="Img2_Click" /><asp:Label
                                                                ID="LBLT101" runat="server" Font-Names="Arial" ForeColor="Navy"></asp:Label>
                                                        </a></span>
                                                    </td>
                                                </tr>
                                                <tr>
                                                    <td align="center">
                                                        <asp:Label ID="lbl101" runat="server" Font-Names="Arial" ForeColor="Navy"></asp:Label>
                                                        <asp:Label ID="lbl102" runat="server" Font-Names="Arial" ForeColor="Navy"></asp:Label><span
                                                            style="font-size: 8pt; color: white; font-family: Arial"></span>
                                                    </td>
                                                </tr>
                                                <tr>
                                                    <td align="center">
                                                        <span style="font-size: 8pt; color: white; font-family: Arial">
                                                            <asp:Label ID="lbl103" runat="server" Font-Names="Arial" ForeColor="Navy"></asp:Label></span>
                                                    </td>
                                                </tr>
                                                <tr>
                                                    <td align="center">
                                                        <asp:HyperLink ID="lbl104" runat="server" Visible="False">[lbl104]</asp:HyperLink>
                                                    </td>
                                                </tr>
                                            </table>
                                        </td>
                                        <td align="center" style="width: 12%; height: 31px" valign="top">
                                            <table id="table11" runat="server" cellpadding="0" cellspacing="0" class="border11 metro-overview  clearfix"
                                                width="100">
                                                <tr>
                                                    <td align="center"></td>
                                                </tr>
                                                <tr>
                                                    <td align="center">
                                                        <span runat="server" id="sp111"><a runat="server" id="anc111" style="color: White;"
                                                            title="Click To Details Of Distributor">
                                                            <asp:ImageButton ID="Img11" Height="40px" Width="40px" runat="server" OnClick="Img2_Click" /><asp:Label
                                                                ID="LBLT111" runat="server" Font-Names="Arial" ForeColor="Navy"></asp:Label>
                                                        </a></span>
                                                    </td>
                                                </tr>
                                                <tr>
                                                    <td align="center">
                                                        <asp:Label ID="lbl111" runat="server" Font-Names="Arial" ForeColor="Navy"></asp:Label>
                                                        <asp:Label ID="lbl112" runat="server" Font-Names="Arial" ForeColor="Navy"></asp:Label><span
                                                            style="font-size: 8pt; color: white; font-family: Arial"></span>
                                                    </td>
                                                </tr>
                                                <tr>
                                                    <td align="center">
                                                        <span style="font-size: 8pt; color: white; font-family: Arial">
                                                            <asp:Label ID="lbl113" runat="server" Font-Names="Arial" ForeColor="Navy"></asp:Label></span>
                                                    </td>
                                                </tr>
                                                <tr>
                                                    <td align="center">
                                                        <asp:HyperLink ID="lbl114" runat="server" Visible="False">[lbl114]</asp:HyperLink>
                                                    </td>
                                                </tr>
                                            </table>
                                        </td>
                                        <td align="center" style="width: 12%; height: 31px" valign="top">
                                            <table id="table12" runat="server" cellpadding="0" cellspacing="0" class="border11 metro-overview  clearfix"
                                                width="100">
                                                <tr>
                                                    <td align="center"></td>
                                                </tr>
                                                <tr>
                                                    <td align="center">
                                                        <span runat="server" id="sp121"><a runat="server" id="anc121" style="color: White;"
                                                            title="Click To Details Of Distributor">
                                                            <asp:ImageButton ID="Img12" Height="40px" Width="40px" runat="server" OnClick="Img2_Click" /><asp:Label
                                                                ID="LBLT121" runat="server" Font-Names="Arial" ForeColor="Navy"></asp:Label>
                                                        </a></span>
                                                    </td>
                                                </tr>
                                                <tr>
                                                    <td align="center">
                                                        <asp:Label ID="lbl121" runat="server" Font-Names="Arial" ForeColor="Navy"></asp:Label>
                                                        <asp:Label ID="lbl122" runat="server" Font-Names="Arial" ForeColor="Navy"></asp:Label><span
                                                            style="font-size: 8pt; color: white; font-family: Arial"></span>
                                                    </td>
                                                </tr>
                                                <tr>
                                                    <td align="center">
                                                        <span style="font-size: 8pt; color: white; font-family: Arial">
                                                            <asp:Label ID="lbl123" runat="server" Font-Names="Arial" ForeColor="Navy"></asp:Label></span>
                                                    </td>
                                                </tr>
                                                <tr>
                                                    <td align="center">
                                                        <asp:HyperLink ID="lbl124" runat="server" Visible="False">[lbl124]</asp:HyperLink>
                                                    </td>
                                                </tr>
                                            </table>
                                        </td>
                                        <td align="center" style="width: 12%; height: 31px" valign="top">
                                            <table id="table13" runat="server" cellpadding="0" cellspacing="0" class="border11 metro-overview  clearfix"
                                                width="100">
                                                <tr>
                                                    <td align="center"><span runat="server" id="sp131"><a runat="server" id="anc131" style="color: White;"
                                                        title="Click To Details Of Distributor"><asp:ImageButton ID="Img13" Height="40px"
                                                            Width="40px" runat="server" OnClick="Img2_Click" /><asp:Label ID="LBLT131" runat="server"
                                                                Font-Names="Arial" ForeColor="Navy"></asp:Label>
                                                    </a></span>
                                                    </td>
                                                </tr>
                                                <tr>
                                                    <td align="center" style="width: 100px">
                                                        <asp:Label ID="lbl131" runat="server" Font-Names="Arial" ForeColor="Navy"></asp:Label>
                                                        <asp:Label ID="lbl132" runat="server" Font-Names="Arial" ForeColor="Navy"></asp:Label><span
                                                            style="font-size: 8pt; color: white; font-family: Arial"></span>
                                                    </td>
                                                </tr>
                                                <tr>
                                                    <td align="center" style="width: 100px; height: 13px;">
                                                        <span style="font-size: 8pt; color: white; font-family: Arial">
                                                            <asp:Label ID="lbl133" runat="server" Font-Names="Arial" ForeColor="Navy"></asp:Label></span>
                                                    </td>
                                                </tr>
                                            </table>
                                            <asp:HyperLink ID="lbl134" runat="server" Visible="False">[lbl134]</asp:HyperLink>
                                        </td>
                                        <td align="center" style="width: 12%; height: 31px" valign="top">
                                            <table id="table14" runat="server" cellpadding="0" cellspacing="0" class="border11 metro-overview  clearfix"
                                                width="100">
                                                <tr>
                                                    <td align="center"></td>
                                                </tr>
                                                <tr>
                                                    <td align="center">
                                                        <span runat="server" id="sp141"><a runat="server" id="anc141" style="color: White;"
                                                            title="Click To Details Of Distributor">
                                                            <asp:ImageButton ID="Img14" Height="40px" Width="40px" runat="server" OnClick="Img2_Click" /><asp:Label
                                                                ID="LBLT141" runat="server" Font-Names="Arial" ForeColor="Navy"></asp:Label>
                                                        </a></span>
                                                    </td>
                                                </tr>
                                                <tr>
                                                    <td align="center" style="width: 100px">
                                                        <asp:Label ID="lbl141" runat="server" Font-Names="Arial" ForeColor="Navy"></asp:Label>
                                                        <asp:Label ID="lbl142" runat="server" Font-Names="Arial" ForeColor="Navy"></asp:Label><span
                                                            style="font-size: 8pt; color: white; font-family: Arial"></span>
                                                    </td>
                                                </tr>
                                                <tr>
                                                    <td align="center" style="width: 100px">
                                                        <span style="font-size: 8pt; color: white; font-family: Arial">
                                                            <asp:Label ID="lbl143" runat="server" Font-Names="Arial" ForeColor="Navy"></asp:Label></span>
                                                    </td>
                                                </tr>
                                                <tr>
                                                    <td align="center" style="width: 100px">
                                                        <asp:HyperLink ID="lbl144" runat="server" Visible="False">[lbl144]</asp:HyperLink>
                                                    </td>
                                                </tr>
                                            </table>
                                        </td>
                                        <td align="center" style="width: 12%; height: 31px" valign="top">
                                            <table id="table15" runat="server" cellpadding="0" cellspacing="0" class="border11 metro-overview  clearfix"
                                                width="100">
                                                <tr>
                                                    <td align="center"></td>
                                                </tr>
                                                <tr>
                                                    <td align="center">
                                                        <span runat="server" id="sp151"><a runat="server" id="anc151" style="color: White;"
                                                            title="Click To Details Of Distributor">
                                                            <asp:ImageButton ID="Img15" Height="40px" Width="40px" runat="server" OnClick="Img2_Click" /><asp:Label
                                                                ID="LBLT151" runat="server" Font-Names="Arial" ForeColor="Navy"></asp:Label>
                                                        </a></span>
                                                    </td>
                                                </tr>
                                                <tr>
                                                    <td align="center">
                                                        <asp:Label ID="lbl151" runat="server" Font-Names="Arial" ForeColor="Navy"></asp:Label>
                                                        <asp:Label ID="lbl152" runat="server" Font-Names="Arial" ForeColor="Navy"></asp:Label>
                                                    </td>
                                                </tr>
                                                <tr>
                                                    <td align="center">
                                                        <span style="font-size: 8pt; color: white; font-family: Arial">
                                                            <asp:Label ID="lbl153" runat="server" Font-Names="Arial" ForeColor="Navy"></asp:Label></span>
                                                    </td>
                                                </tr>
                                                <tr>
                                                    <td align="center">
                                                        <asp:HyperLink ID="lbl154" runat="server" Visible="False">[lbl154]</asp:HyperLink>
                                                    </td>
                                                </tr>
                                            </table>
                                        </td>
                                        <td style="width: 2%; height: 31px"></td>
                                    </tr>
                                </table>
                            </div>
                      </div>    

                  <div class="form-actions center">
								 <input id="Button2" class="btn btn-outline-dark btn-min-width btn-glow mr-1 mb-1" onclick="javascript: history.go(-1);"
                                    type="button" value="Back" style="background-color: black;" />
                                <asp:HiddenField ID="HFctr" runat="server" />
							</div>
 </div>
  </div>
</div>
</div> </div>
  </div>
</div>
</div>

</div>


</asp:Content>
<%--<asp:Content ID="Content3" ContentPlaceHolderID="ContentPlaceHolder2" runat="Server">
</asp:Content>--%>

