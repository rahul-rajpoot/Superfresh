<%@ Page Title="" Language="C#" MasterPageFile="~/BOA/AdminMaster.master" AutoEventWireup="true" CodeFile="ProductAssign.aspx.cs" Inherits="BOA_AssProduct" %>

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

        jQuery(document).ready(function () {
            GetProduct()
  
            });
        function GetProduct(sepinid) {
            debugger;
            var sepinid = "10";
            $.ajax({
                type: "POST",
                url: "../BOA/getSellerData.asmx/bindproduct",
                data: "{ sepinid:'" + sepinid + "' }",
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                success: BindProductList,
                error: function (xhr, status, error) {

                    $('html, body').animate({ scrollTop: 0 }, '0.2');
                    $('#errorDiv').html("<button data-dismiss='alert' class='close'>×</button> " + '<%=  MSG.Show("Invalid_DistributorID") %>' + "");
                    $('#errorDiv').removeClass().addClass("alert alert-error");
                    $('#errorDiv').show();
                }

            });
        }
        function BindProductList(result) {
            debugger;
            var table = '';
            var jsonData = result.d;

            for (var iCount = 0; iCount < jsonData.length; iCount++) {
                //      categoryid pid  pCode Pcat PSName pName actualcost expenseRate mrp directdiscount dp netprofit
                var row = '<tr>';
                row += '<td>' + (iCount + 1) + '</td>';
                row += '<td >' + jsonData[iCount].pShoDesc + '</td>';
                row += '<td >' + jsonData[iCount].pName + '</td>';

                if (jsonData[iCount].pCode == 'True') {
                    row += '<td >active</td>';
                }
                row += '</tr>';
                table += row;
            }

            $('#repMsg').html(table);
            $('#example').dataTable().val(table);
            $('#progressdiv').html('');

        }


    </script>






</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="Server">
    <div class="main-content">
        <div class="app-content content">
            <div class="content-wrapper">
                <div class="content-header row">
                    <div class="content-header-left col-md-6 col-12 mb-2 breadcrumb-new">
                        <h3 class="content-header-title mb-0 d-inline-block">Team List </h3>
                        <div class="row breadcrumbs-top d-inline-block">
                            <div class="breadcrumb-wrapper col-12">
                                <ol class="breadcrumb">
                                    <li class="breadcrumb-item"><a href="#">Product Manager</a> </li>
                                    <li class="breadcrumb-item active">Assign Product </li>
                                </ol>
                            </div>
                        </div>
                    </div>
                </div>
                <div class="content-header row"></div>
                <div class="content-body">
                    <!-- eCommerce statistic -->
                    <!-- Basic Horizontal Timeline -->
                    <div class="row match-height">


<div class="col-xl-12 col-lg-12">
                        <div class="card">
                            <div class="card-header">
                                <h4 class="card-title"><i class="ft-filter"></i> Add Product</h4>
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
                                    <form class="form">
                                        <div class="form-body">
                                            <div class="col-sm-12">
                                                 <asp:Label ID="error" runat="server" style="color:green;margin-left:35%"></asp:Label>
                                            <div class="row">
                                                
                                               
                                                    <div class="col-sm-6">
                                                    <div class="form-group mb-2">
                                                    <label>Select Category</label>

                                                       
                                                        <asp:DropDownList runat="server" class="form-control" ID="catname" AutoPostBack="true" OnSelectedIndexChanged="catname_SelectedIndexChanged"></asp:DropDownList>

                                                
                                                      </div>
                                                        </div>

                                                    <div class="col-sm-6">
                                                    <div class="form-group mb-2">
                                                    <label>Select Product</label>
                                                         <asp:DropDownList runat="server" class="form-control" ID="Proname" AutoPostBack="true" ></asp:DropDownList>
                                                      
                                                    </div>
                                                        </div>

                                                        </div>

                                                    <div style="text-align: center" id="progressdiv" class="span6"></div>
                                                        <div class="col-sm-3 p-0">
                                                            <label class="w-100"> &nbsp; &nbsp; &nbsp; &nbsp; </label>
                                                           <%-- <asp:Button ID="addproduct" runat="server" Text="ADD Product In Category" CssClass="btn btn-success box-shadow-2 mr-1 mb-1" />--%>

                                                        <button type="button" class="btn btn-success box-shadow-2 mr-1 mb-1" data-original-title="" title="" runat="server" onserverclick="Unnamed_ServerClick" >
                                                            <i class="la la-plus"></i>ADD Product In Category</button>
                                                     
                                                    </div>



                                                    </div>
                                                    
                                                </div>
                                            </div>


                                        </div>
                        </div>
                    </div>




                    
		<div class="col-md-12">
			<div class="inbox-sec">
				<div class="row">




            <!-- EVOUCHER LIST  -->
                <div class="inbox-action mainheading">
                            <div class="roaw">
                            <div class="col-sm-6">
                            <h4>
                                <i class="fa fa-list"></i> Product List
                            </h4>
                            </div>
                            <div class="col-sm-6">
                            <span class="tools"><a href="#" onclick="tableToExcel('example', 'List eVocher' , ' ALL LIST of  List eVocher')"
                                class="icon-download-alt element" data-original-title="Download" data-toggle="tooltip"
                                data-placement="top"></a><a href="javascript:;" class="icon-print element" data-original-title="Print"
                                    onclick="callPrint();" data-toggle="tooltip" data-placement="top"></a><a href="javascript:;"
                                        class="icon-chevron-down"></a>
                                <!--<a href="javascript:;" class="icon-remove"></a>-->
                            </span>
                                </div>
                                </div>
                        </div>
   	<div class="mesages-lists">
								
								<div class="slimScrollDiv" style="position: relative; overflow: hidden; width: 100%;">
                            
                            <div class="row">
                            <div class="col-sm-12">
                            <div class="table-d">
                        
                        <div class="table-responsive" id="printT"   >
                            <table class="table table-striped table-bordered"  id="example">
                                <thead>
                                    <tr>
                                        <th>
                                            #
                                        </th>
                                        <th>
                                            Category
                                        </th>
                                        <%--<th>
                                            eVoucher Code
                                        </th>--%>
                                        <th>
                                           Product
                                        </th>
                                        <th>
                                           status
                                        </th>
                                       
                                    </tr>
                                </thead>
                                <tbody id="repMsg">
                                </tbody>
                            </table>
                        </div>
                    </div>
                </div>
            </div>
                                    </div>
            </div>
            <!-- END EVOUCHER LIST -->
            <!-- END PAGE CONTENT-->
    
        <!-- END PAGE CONTAINER-->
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

