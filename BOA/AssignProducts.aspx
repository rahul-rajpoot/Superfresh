<%@ Page Title="" Language="C#" MasterPageFile="~/BOA/AdminMaster.master" AutoEventWireup="true" EnableEventValidation="false" CodeFile="AssignProducts.aspx.cs" Inherits="BOA_Default2" %>
<%@ Register Assembly="AjaxControlToolkit" Namespace="AjaxControlToolkit" TagPrefix="ajax" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">

      <script src="d_newdhr/js/jquery-2.1.3.js"></script>
   <%--  Date pivker csss--%>
  <link rel="stylesheet" href="//code.jquery.com/ui/1.12.1/themes/base/jquery-ui.css">
	<link rel="stylesheet" href="/resources/demos/style.css">
	<script src="https://code.jquery.com/jquery-1.12.4.js"></script>
	<script src="https://code.jquery.com/ui/1.12.1/jquery-ui.js"></script>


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
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">
      <asp:ScriptManager ID="sc1" runat="server"></asp:ScriptManager>
    <div class="main-content">
         
        <div class="heading-sec">
            <div class="row">
                <div class="col-md-4 column">
                    <div class="heading-profile">
                        <h2>Manage Category</h2>
                        <span>Assign Product</span>
                    </div>
                </div>
                <div class="col-md-8 column">
                    <div class="top-bar-chart">
                        <div class="quick-report">
                            <div class="quick-report-infos">
                                <p>Total Business</p>
                                <h3><%= Session["A_CurrencySymbol"]%>
                                    <asp:Label ID="lblTotalAmount" runat="server" Text="XXXXX"></asp:Label></h3>

                            </div>
                            <span class="bar2">5,7,4,6,9,10,13,6,5,4,7,6,5,3</span>
                        </div>
                        <div class="quick-report">
                            <div class="quick-report-infos">
                                <p>Amount Distributed</p>
                                <h3><%= Session["A_CurrencySymbol"]%>
                                    <asp:Label ID="lblAmountDistributed" runat="server" Text="XXXXX"></asp:Label></h3>
                            </div>
                            <span class="bar">2,3,7,4,6,9,5,4,3,4,6,4,2</span>
                        </div>
                    </div>
                    <!-- Top Bar Chart -->
                </div>
            </div>
        </div>
        <!-- Top Bar Chart -->


        <!-- Panel Content -->

        <div class="panel-content ng-scope">
	   <div id="main-content">
        <!-- BEGIN PAGE CONTAINER-->
    
            <!-- BEGIN PAGE HEADER-->
    
            <div class="form-horizontal">
           
                            
                       
                <!-- EVOUCHER DETAILS -->

                	<div class="row">
		<div class="col-md-12" >
			<div class="inbox-sec">
				<div class="row">
					
					<div class="col-sm-12">
						<div class="inbox-lists">
              
                            <div class="inbox-action mainheading">
                                <h4><i class="fa fa-credit-card"></i> Add Product</h4>
                            </div>
                            <div id="errorDiv">
                                <asp:Label ID="error" runat="server" style="color:green;margin-left:35%"></asp:Label>
                            </div>
                            <div class="mesages-lists">
								<div id="searchDir" class="stepsForm sf-theme-red">
                            <div class="ng-pristine ng-valid">
                                <div class="row">
                                    <div class="col-sm-6">
                                        <label class=" ">
                                           Select Category</label>
                                        <div class="controls">

                                            <asp:DropDownList  runat="server" class="span8" ID="ddlcountry" AutoPostBack="true" OnSelectedIndexChanged="ddlcountry_SelectedIndexChanged"></asp:DropDownList>
                                             <ajax:CascadingDropDown ID="CascadingDropDown4" runat="server" TargetControlID="ddlcountry"
                                                PromptText="  Select Category  " Category="Country" LoadingText="Loading Category...."
                                                ServiceMethod="ddlcountryServices">
                                            </ajax:CascadingDropDown>
                                          <%--  <select data-placeholder="-- Select Package --" class="span8" tabindex="-1" id="sel1"
                                                onchange="return GetListEVoucher_ByKitID();">
                                            </select>--%>
                                        </div>
                                    </div>
                                    <div class="col-sm-6">
                                        <label class=" ">
                                            Select Product</label>
                                        <div class="sf_columns input-icon">
                                            <asp:DropDownList  runat="server" class="span8" ID="Proname" AutoPostBack="true" ></asp:DropDownList>
                                           <%-- <input class="span8" size="16" type="text" value="" id="ui_date_picker_range_from" />
                                            <span id="span1" class="input-warning "><i id="I1"></i></span>--%>
                                        </div>
                                    </div>
                                    </div>

                                     
                        
                       
                            <div class="text-center textbuttondiv col-sm-12">
                             
                                
                                   <button type="button" class="btn btn-success" id="sub_btn"  runat="server" onserverclick="Unnamed_ServerClick" >
                                                            <i class="la la-plus"></i>ADD Product In Category</button>
                                            <%--<button type="button" class="btn btn-success" onclick="return FilterListEvoucher();">
                                                 Add Product In Category</button>--%>
                                         
                                     
                                        <div id="progressdiv" class="sf_columns">
                                        </div>
                         
    </div>



    </div>
                            <br clear="all">
                        </div>
                    </div> </div>
                    </div>
                </div>
                <!-- END EVOUCHER DETAILS -->
            </div>
            <!-- END FORM-->






                <div class="row">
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
   </div> </div>
</div>
   </div>
</div>
   </div>
        <script src="d_newdhr/js/jquery.dataTables.min.js"></script> 
<script src="d_newdhr/js/dataTables.bootstrap4.min.js"></script> 
<script>
    $(document).ready(function () {

        if ($.fn.dataTable.isDataTable('#example')) {
            table = $('#example').DataTable();
        }
        else {
            table = $('#example').DataTable({
                paging: True,
                searching:True
            });
        }
     
    });


    function checkAll(bx) {
        var cbs = document.getElementsByTagName('input');
        for (var i = 0; i < cbs.length; i++) {
            if (cbs[i].type == 'checkbox') {
                cbs[i].checked = bx.checked;
            }
        }
    }
</script>
</asp:Content>

