<%@ Page Title="" Language="C#" MasterPageFile="~/BOA/AdminMaster.master" AutoEventWireup="true" CodeFile="Genealogy.aspx.cs" Inherits="BOA_Genealogy" %>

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

    <%--<script>


        jQuery(function () {
            $('label').tooltip({
                placement: 'top'
            });

            $('.showtooltip').tooltip({
                placement: 'top'
            });


            var prm = Sys.WebForms.PageRequestManager.getInstance();

            prm.add_endRequest(function () {
                // re-bind your jQuery events here
                $('label').tooltip({
                    placement: 'top'
                });

            });
        });
    </script>--%>

</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="Server">


    <div class="main-content">
    <div class="app-content content">
  <div class="content-wrapper">
    <div class="content-header row">
      <div class="content-header-left col-md-6 col-12 mb-2 breadcrumb-new">
       <h3 class="content-header-title mb-0 d-inline-block">My Structure</h3>
        <div class="row breadcrumbs-top d-inline-block">
          <div class="breadcrumb-wrapper col-12">
            <ol class="breadcrumb">
              <li class="breadcrumb-item"><a href="#">Network Manager</a> </li>
              <li class="breadcrumb-item active">My Structure</li>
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
              <h4 class="card-title">My Structure</h4>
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
            <h4>
                <i class="icon-pushpin"></i>My Structure:</h4>
            <span class="tools"><a href="javascript:;" id="A1" class="icon-chevron-down"></a>
            </span>
        </div>
        <div id="Div_memberDetails" class="widget-body" style="overflow-x: scroll; overflow-y: hidden; min-width: 500px">
            <div>
                <strong>Legend:</strong> <span style="color: Green">Name</span> (<span style="color: #B2BC48;">UserID</span>)
            </div>
            <hr />
            <asp:TreeView ID="tView" runat="server" ExpandDepth="100" ShowLines="True" BorderStyle="None"
                ImageSet="Custom" BorderColor="DarkGray" OnTreeNodeExpanded="tView_TreeNodeExpanded">
                <ParentNodeStyle Font-Bold="False" />
                <LeafNodeStyle Font-Bold="False" />
                <RootNodeStyle Font-Bold="False" />
                <NodeStyle Font-Names="Verdana" ForeColor="Black" />
                <HoverNodeStyle Font-Underline="True" BackColor="#CCCCCC" BorderColor="#888888" BorderStyle="Solid" />
                <SelectedNodeStyle Font-Underline="False" BackColor="White" BorderColor="#888888"
                    BorderStyle="Solid" ChildNodesPadding="50px" />
            </asp:TreeView>
            &nbsp;
                            <div class="span5" id="dhtmltooltip" style="left: 0px; top: 0px; position: absolute">
                            </div>
            <div style="font-size: 8pt; display:none">
                <strong>Legends:</strong><span style="color: RED">PBVR: Personal Business Value Repurchase,</span> <span style="color: RED">PBVA: Personal Business Value Activation,</span> <span style="color: RED">OBVR: Organisation Business Value Activation,</span> <span style="color: RED">OBVR: Organisation Business Value Repurchase</span>
            </div>
        </div>
    </div>
 </div>
  </div>
</div>
</div> </div>
  </div>
</div>
</div>
        </div>
      <script type="text/javascript">

          /***********************************************
          * Cool DHTML tooltip script- © Dynamic Drive DHTML code library (www.dynamicdrive.com)
          * This notice MUST stay intact for legal use
          * Visit Dynamic Drive at http://www.dynamicdrive.com/ for full source code
          ***********************************************/

          var offsetxpoint = -60 //Customize x offset of tooltip
          var offsetypoint = 20 //Customize y offset of tooltip
          var ie = document.all
          var ns6 = document.getElementById && !document.all
          var enabletip = false
          if (ie || ns6)
              var tipobj = document.all ? document.all["dhtmltooltip"] : document.getElementById ? document.getElementById("dhtmltooltip") : ""

          function ietruebody() {
              return (document.compatMode && document.compatMode != "BackCompat") ? document.documentElement : document.body
          }

          function ddrivetip(thetext) {
              if (ns6 || ie) {
                  if (typeof thewidth != "undefined") tipobj.style.width = thewidth + "px"
                  if (typeof thecolor != "undefined" && thecolor != "") tipobj.style.backgroundColor = thecolor
                  tipobj.innerHTML = thetext
                  enabletip = true
                  return false
              }
          }

          function positiontip(e) {
              if (enabletip) {
                  var curX = (ns6) ? e.pageX : event.clientX + ietruebody().scrollLeft;
                  var curY = (ns6) ? e.pageY : event.clientY + ietruebody().scrollTop;
                  //Find out how close the mouse is to the corner of the window
                  var rightedge = ie && !window.opera ? ietruebody().clientWidth - event.clientX - offsetxpoint : window.innerWidth - e.clientX - offsetxpoint - 20
                  var bottomedge = ie && !window.opera ? ietruebody().clientHeight - event.clientY - offsetypoint : window.innerHeight - e.clientY - offsetypoint - 20

                  var leftedge = (offsetxpoint < 0) ? offsetxpoint * (-1) : -1000

                  //if the horizontal distance isn't enough to accomodate the width of the context menu
                  if (rightedge < tipobj.offsetWidth)
                      //move the horizontal position of the menu to the left by it's width
                      tipobj.style.left = ie ? ietruebody().scrollLeft + event.clientX - tipobj.offsetWidth + "px" : window.pageXOffset + e.clientX - tipobj.offsetWidth + "px"
                  else if (curX < leftedge)
                      tipobj.style.left = "5px"
                  else
                      //position the horizontal position of the menu where the mouse is positioned
                      tipobj.style.left = curX + offsetxpoint + "px"

                  //same concept with the vertical position
                  if (bottomedge < tipobj.offsetHeight)
                      tipobj.style.top = ie ? ietruebody().scrollTop + event.clientY - tipobj.offsetHeight - offsetypoint + "px" : window.pageYOffset + e.clientY - tipobj.offsetHeight - offsetypoint + "px"
                  else
                      tipobj.style.top = curY + offsetypoint + "px"
                  tipobj.style.visibility = "visible"
              }
          }

          function hideddrivetip() {
              if (ns6 || ie) {
                  enabletip = false
                  tipobj.style.visibility = "hidden"
                  tipobj.style.left = "-1000px"
                  tipobj.style.backgroundColor = 'White'
                  tipobj.style.width = '30%'
                  tipobj.style.height = '30%'
                  tipobj.style.border = '1px solid #0099CC'

                  tipobj.offsetParent = '20%'

              }
          }

          document.onmousemove = positiontip

      </script>
</asp:Content>
<%--<asp:Content ID="Content3" ContentPlaceHolderID="ContentPlaceHolder2" runat="Server">
</asp:Content>--%>

