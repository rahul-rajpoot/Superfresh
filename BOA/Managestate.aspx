<%@ Page Title="" Language="C#" MasterPageFile="~/BOA/AdminMaster.master" AutoEventWireup="true" CodeFile="Managestate.aspx.cs" Inherits="BOA_Managestate" %>
<%@ Register Assembly="AjaxControlToolkit" Namespace="AjaxControlToolkit" TagPrefix="ajax" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
     <script src="d_newdhr/js/jquery-2.1.3.js"></script>
    <script>


        function ProductmangeBox() {

            $('#ManageProductBox').removeClass('DisplayNone');
            $("#btn_update").hide();
            $("#btn_add").show();
            return false;
        }

        //________________________ Document Ready
        $(document).ready(function () {

            getallstate(0);
            $("#btn_update").hide();
            $("#btn_add").show();
            $('#ManageProductBox').addClass('DisplayNone');
            $('#fileuploadDiv').addClass('DisplayNone');

        });

        function getallstate(CID) {

            $.ajax({
                type: "POST",
                url: "getData.asmx/Getstate",
                //Pass the "Count" parameter, via JSON object.
                data: "{CID:'0'}",

                contentType: "application/json; charset=utf-8",
                dataType: "json",
                success: BuildTable,
                error: function (xhr, status, error) {

                }

            });
        }

        function BuildTable(msg) {

            var table = '';
            var jsonData = msg.d;
            $('#example').dataTable().fnDestroy(table);
            for (var iCount = 0; iCount < jsonData.length; iCount++) {
                var row = '<tr>';

                row += '<td>' + (iCount + 1) + '</td>';
                row += '<td>' + jsonData[iCount].countryname + ' </td>';
                row += '<td>' + jsonData[iCount].Statename + '</td>';
                row += '<td> <span class="label label-' + jsonData[iCount].Activeclass + '">' + jsonData[iCount].Active + '</span></td>';
                row += '<td><a href="#!" onclick="return Edit(' + jsonData[iCount].SID + ');" style="text-decoration:none;"><i class="icon-pencil"></i><span class="hidden-phone"> Edit</span> </a> | <a href="#myModal2" data-toggle="modal" onclick="return ChangeStatus(' + jsonData[iCount].SID + ');" style="text-decoration:none;"><i class="' + jsonData[iCount].statusIcon + '"></i><span class="hidden-phone"> ' + jsonData[iCount].statusText + '</span> </a></td>';
                row += '</tr>';

                table += row;

            }

            $('#RepMsg').html(table);
            $('#example').dataTable().val(table);
        }




        //__________________________________AddState_________________________   

        function AddProduct() {

            if (ValidateForm() == true) {
                var Product = {};
                Product.SID = "0";
                Product.Querytype = "Insert";
                Product.CID = $("#<%=ddlcountry.ClientID%>").val();
                Product.stateName = $("#<%=txtstatename.ClientID%>").val();
                var isChecked = $('#StatusCheckbox:checked').val() ? true : false;
                Product.Active = isChecked;


                $.ajax({
                    type: "POST",
                    url: "getData.asmx/Insertstate",
                    data: "{proParam:" + JSON.stringify(Product) + " }",
                    contentType: "application/json; charset=utf-8",
                    dataType: "json",
                    success: stateSucessInsert,
                    error: function (xhr, status, error) {
                        $("#btn_add").removeAttr("disabled");
                        $('html, body').animate({ scrollTop: 0 }, '0.2');
                        $('#errorDiv').show();
                        $('#errorDiv').removeClass().addClass('alert alert-danger ');
                        $('#errorDiv').html("<button data-dismiss='alert' class='close'>×</button> <strong>Error , </strong>There are some technical error. Please Try Again.");
                    }

                });
            }
            else {

            }

        }

        function stateSucessInsert(statesuccessmsg) {
            //     alert("Insert in Sucess Message");
            $("#btn_add").attr("disabled", "disabled");
            var resultss = statesuccessmsg.d;
            if (resultss > 0) {
                $('html, body').animate({ scrollTop: 0 }, '0.2');
                $('#errorDiv').show();
                $('#errorDiv').removeClass().addClass('alert alert-success');
                $('#errorDiv').html("<button data-dismiss='alert' class='close'>×</button> <strong>Success , </strong>State Added Successfully.");
                // alert(resultss);
                getallstate(0);
            }
            else {
                // alert("mithkk");
                //   alert(resultss);
                $('html, body').animate({ scrollTop: 0 }, '0.2');
                $('#errorDiv').show();
                $('#errorDiv').removeClass().addClass('alert alert-danger ');
                $('#errorDiv').html("<button data-dismiss='alert' class='close'>×</button> <strong>Failed , </strong>State Not Added Successfully.");
            }
        }



        //______________________________ Edit  ____________________

        var productID = 0;
        function Edit(CID) {
            //alert("dsfdhfjh");
            $('#ManageProductBox').removeClass('DisplayNone');
            $('html, body').animate({ scrollTop: 0 }, '0.2');
            $("#btn_update").removeAttr("disabled");
            productID = CID;
            $.ajax({
                type: "POST",
                url: "getData.asmx/Getstate",
                data: "{CID:'" + CID + "'}",
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                success: BindProductTextBox,
                error: function (xhr, status, error) {

                    $('html, body').animate({ scrollTop: 0 }, '0.2');
                    $('#errorDiv').show();
                    $('#errorDiv').removeClass().addClass('alert alert-danger ');
                    $('#errorDiv').html("<button data-dismiss='alert' class='close'>×</button> <strong>Error , </strong>There are some technical error. Please Try Again.");
                }

            });
        }

        function BindProductTextBox(productResult) {
            // alert("hello");
            $("#btn_update").show();
            $("#btn_add").hide();
            $('#errorDiv').hide();
            var jsonData = productResult.d;
            $("#<%=ddlcountry.ClientID%>").val(jsonData[0].CID);
            //alert(jsonData[0].CID);
            $("#<%=txtstatename.ClientID%>").val(jsonData[0].Statename);
            // alert(jsonData[0].Statename);
            StatusCheckbox1

            if (jsonData[0].Active == "Active") {
                $('#uniform-StatusCheckbox').addClass("focus");
                $("#StatusCheckbox").parent("span").removeClass().addClass("checked");
                $("#StatusCheckbox").attr('checked', 'checked');
                $('#uniform-StatusCheckbox1').removeClass("focus");
                $("#StatusCheckbox1").parent("span").removeClass();
                $("#StatusCheckbox1").removeAttr('checked')
            }
            else {
                $('#uniform-StatusCheckbox1').addClass("focus");
                $("#StatusCheckbox1").parent("span").removeClass().addClass("checked");
                $("#StatusCheckbox1").attr('checked', 'checked');
                $('#uniform-StatusCheckbox').removeClass("focus");
                $("#StatusCheckbox").parent("span").removeClass();
                $("#StatusCheckbox").removeAttr('checked')
            }


        }



        //_______________________________UpdateState ____________________________

        function updateProduct() {
            if (ValidateForm() == true) {
                var Product = {};
                Product.Querytype = "update";
                Product.SID = productID;
                Product.CID = $("#<%=ddlcountry.ClientID%>").val();
                Product.stateName = $("#<%=txtstatename.ClientID%>").val();
                var isChecked = $('#StatusCheckbox:checked').val() ? true : false;
                Product.Active = isChecked;


                $.ajax({
                    type: "POST",
                    url: "getData.asmx/Insertstate",
                    data: "{proParam:" + JSON.stringify(Product) + " }",
                    contentType: "application/json; charset=utf-8",
                    dataType: "json",
                    success: ProductUpdateSuccessMsg,
                    error: function (xhr, status, error) {
                        $("#btn_update").removeAttr("disabled");
                        $('html, body').animate({ scrollTop: 0 }, '0.2');
                        $('#errorDiv').show();
                        $('#errorDiv').removeClass().addClass('alert alert-danger ');
                        $('#errorDiv').html("<button data-dismiss='alert' class='close'>×</button> <strong>Error , </strong>Update are some technical error. Please Try Again.");
                    }

                });
            }
            else {

            }
        }
        function ProductUpdateSuccessMsg(successmsg2) {
            $("#btn_update").attr("disabled", "disabled");
            var result = successmsg2.d;
            if (result > 0) {
                $('html, body').animate({ scrollTop: 0 }, '0.2');
                $('#errorDiv').show();
                $('#errorDiv').removeClass().addClass('alert alert-success');
                $('#errorDiv').html("<button data-dismiss='alert' class='close'>×</button> <strong>Success , </strong>State Updated Successfully.");
                getallstate(0);

            }
            else {
                $('html, body').animate({ scrollTop: 0 }, '0.2');
                $('#errorDiv').show();
                $('#errorDiv').removeClass().addClass('alert alert-danger ');
                $('#errorDiv').html("<button data-dismiss='alert' class='close'>×</button> <strong>Failed , </strong>State Not Updated Successfully.");
            }
        }








        //____________________________ ChangeStatus ________________
        var UpdateStatusproductid = 0;
        function ChangeStatus(SID) {

            UpdateStatusproductid = SID;
        }
        function UpdateConfirmation() {
            var Product = {};
            Product.QueryType = "ChangeStatus";
            Product.SID = UpdateStatusproductid;

            $.ajax({
                type: "POST",
                url: "getData.asmx/Insertstate",
                data: "{proParam:" + JSON.stringify(Product) + " }",
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                success: ChangeStatusSuccessMsg,
                error: function (xhr, status, error) {
                    $('html, body').animate({ scrollTop: 0 }, '0.2');
                    $('#errorDiv').show();
                    $('#errorDiv').removeClass().addClass('alert alert-danger ');
                    $('#errorDiv').html("<button data-dismiss='alert' class='close'>×</button> <strong>Error , </strong>There are some technical error. Please Try Again.");
                }

            });
        }
        function ChangeStatusSuccessMsg(succRes) {
            var result = succRes.d;
            if (result > 0) {
                $('html, body').animate({ scrollTop: 0 }, '0.2');
                $('#errorDiv').show();
                $('#errorDiv').removeClass().addClass('alert alert-success');
                $('#errorDiv').html("<button data-dismiss='alert' class='close'>×</button> <strong>Success , </strong>State status change successfully.");
                getallstate(0);
            }
            else {
                $('html, body').animate({ scrollTop: 0 }, '0.2');
                $('#errorDiv').show();
                $('#errorDiv').removeClass().addClass('alert alert-danger ');
                $('#errorDiv').html("<button data-dismiss='alert' class='close'>×</button> <strong>Failed , </strong>State status not changed.");
            }
        }








        // _________________________ Validate Form _____________

        function ValidateForm() {
            var errorText = "";
            var country = "";
            var state = "";
            var isChecked = "";

            var country = $("#<%=ddlcountry.ClientID%>").val();
            var state = $("#<%=txtstatename.ClientID%>").val();
            var isChecked = $('#StatusCheckbox:checked').val() ? true : false;



            if (country == '') {
                errorText += '&nbsp;<strong>* </strong> Select the counrty</br>';
                $("#<%=ddlcountry.ClientID%>").focus();
            }
            if (state == '') {
                errorText += '&nbsp;<strong>* </strong> Enter the State Name </br>';
                $("#<%=txtstatename.ClientID%>").focus();
            }


            if (errorText != '') {
                $('html, body').animate({ scrollTop: 0 }, '0.2');
                $('#errorDiv').show();
                $('#errorDiv').removeClass().addClass('alert alert-danger ');
                $('#errorDiv').html("<button data-dismiss='alert' class='close'>×</button> <strong>Required ,</strong> Some field empty...<br/>" + errorText);
                return false;
            }
            else {
                $('#errorDiv').removeClass();
                $('#errorDiv').html('');
                $('#errorDiv').hide();
                return true;
            }

        }

        // ************  Duplicate State Check

        function CheckusernameaAvailbilty(statename) {
            var loginid = statename;
            var countryID = $("#<%=ddlcountry.ClientID%>").val();

            $.ajax({
                type: "POST",
                url: "getdata.asmx/StateCheck",
                data: "{ username:'" + loginid + "' , countryID:'" + countryID + "' }",
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                success: Successfun,
                error: function (xhr, status, error) {
                    alert(xhr);
                }

            });
        }
        function Successfun(Result) {

            var jsonData = Result.d;

            switch (Result.d) {
                case "true":
                    $('#div_border').removeClass().addClass("control-group success");
                    $('#span_id').removeClass("input-error tooltips input-warning tooltips").addClass("input-success tooltips");
                    $('#icon_id').removeClass("icon-warning-sign icon-exclamation-sign").addClass("icon-ok");
                    return false;
                    break;
                case "false":
                    $('#div_border').removeClass().addClass("control-group error");
                    $('#span_id').removeClass("input-warning tooltips input-success tooltips").addClass("input-error tooltips");
                    $('#icon_id').removeClass("icon-warning-sign icon-ok").addClass("icon-exclamation-sign");
                    return false;
                    break;
            }

        }






        //_____________________ Reset Button _______

        function Reset() {
            window.location = "Managestate.aspx";
        }
        //_______________________________________________ Print _________________________________________


        function callPrint() {
            w = window.open("printwelcome.htm?name=State List", "", "location=0,status=1,scrollbars=1,width=1000,height=650");
            w.moveTo(0, 0);
        }
 
    </script>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">
    <asp:ScriptManager ID="sc1" runat="server"></asp:ScriptManager>
<div class="main-content">
   <div class="breadcrumbs">
    <ul>
      <li><a href="Default.aspx" title="">Dashboard</a></li>
        <li><a href="#" title="">Masters</a></li>
      <li><a href="#" title="">Manage State </a></li>
    </ul>
  </div>
  <div class="heading-sec">
    <div class="row">
      <div class="col-md-4 column">
        <div class="heading-profile">
          <h2>Manage State </h2>
          <span>Manage your State</span> </div>
      </div>
      <div class="col-md-8 column hidden">
        <div class="top-bar-chart">
          <div class="quick-report">
            <div class="quick-report-infos">
               <p>Total Business</p>
                <h3><%= Session["A_CurrencySymbol"]%><asp:Label ID="lblTotalAmount" runat="server" Text="XXXXX"></asp:Label></h3>
            </div>
            <span class="bar2">5,7,4,6,9,10,13,6,5,4,7,6,5,3</span> </div>
          <div class="quick-report">
            <div class="quick-report-infos">
               <p>Amount Distributed</p>
                                <h3><%= Session["A_CurrencySymbol"]%><asp:Label ID="lblAmountDistributed" runat="server" Text="XXXXX"></asp:Label></h3>
            </div>
            <span class="bar">2,3,7,4,6,9,5,4,3,4,6,4,2</span> </div>
        </div>
        <!-- Top Bar Chart --> 
      </div>
    </div>
  </div>
  <!-- Top Bar Chart -->
  
  
  <!-- Panel Content --> 
  
  <div class="panel-content ng-scope">
            <!-- BEGIN PAGE HEADER-->
           
                 
                    <ul class="breadcrumb" style="display:none;">
                        <li><a href="Default.aspx"><i class="icon-home"></i></a><span class="divider">&nbsp;</span>
                        </li>
                        <li><a href="#">Master</a><span class="divider">&nbsp;</span></li>
                        <li><a href="CategoryManage.aspx">Manage State</a><span class="divider-last">&nbsp;</span></li>
                        <li class="pull-right search-wrap">
                            <form class="hidden-phone" action="MemberSearch.aspx" method="get">
                            <div class="search-input-area">
                                <input id="Quick_member_Serch" class="search-query" type="text" placeholder="Quick Member Search">
                                <i class="icon-search" id="btn_QuickMemberSearch"></i>
                            </div>
                            </form>
                        </li>
                    </ul>
                    <!-- END PAGE TITLE & BREADCRUMB-->
                
            <!-- END PAGE HEADER-->
            <!--Enter Evoucher -->
            <div id="errorDiv">
            </div>
            <div id="errorT" runat="server">
            </div>
            <div class="row">
		<div class="col-md-12">
			<div class="inbox-sec">
				<div class="row">
                    <div class="col-sm-12">
						<div class="inbox-lists">
                        <div  class="inbox-action mainheading">
                            <h4><i class="fa fa-filter"></i> Manage State</h4>
                        </div>
                        <div class="mesages-lists" id="ManageProductBox">
                            <div class="form-horizontal stepsForm sf-theme-red" id="searchDir">
                                <div class="row">

                                <div class="col-sm-6">
                                    <div class="sf_columns">
                                        <label>
                                            Select Country</label>
                                        <div class="controls">
                                            <asp:DropDownList ID="ddlcountry" runat="server" CssClass="form-control" data-placement="right"
                                                data-original-title="Select Country">
                                            </asp:DropDownList>
                                            <ajax:CascadingDropDown ID="CascadingDropDown4" runat="server" TargetControlID="ddlcountry"
                                                PromptText="  Select Country  " Category="Country" LoadingText="Loading Country...."
                                                ServiceMethod="ddlcountryServices">
                                            </ajax:CascadingDropDown>
                                        </div>
                                    </div>

                                    </div>
                                <div class="col-sm-6">
                                    <div id="div_border" class="sf_columns">
                                        <!--Border Color-->
                                        <label class="">
                                            Select State</label>
                                            <!--Icon put within Textbox-->
                                            <asp:TextBox ID="txtstatename" onkeyup="CheckusernameaAvailbilty(this.value);" CssClass="form-control"
                                                runat="server" data-placement="right" data-original-title="Enter name Of State"></asp:TextBox>
                                            <span id="span_id" data-original-title="Please enter State Name">
                                                <!--Tooltip-->
                                                <i id="icon_id"></i>
                                                <!--Icon-->
                                            </span>
                                    </div>
                                </div>
                                <div class="col-sm-4">
                                        <label class="">
                                            Select Status</label>
                                        <div class="sf-radio">
                                            <label>
                                                <input type="radio" id="StatusCheckbox" tabindex="9" name="Status" checked="checked" /><span></span>
                                                Activate</label>
                                            <label>
                                                <input type="radio" id="StatusCheckbox1" tabindex="9" name="Status" /><span></span>
                                                De-Active</label>
                                        
                                        </div>
                                </div>
                                 <p align="center" id="progressbar">
                                </p>
                                <div class="col-sm-12  textbuttondiv" align="center">
                                    <button class="btn btn-success" type="button" id="btn_add" onclick="javascrip:AddProduct();"
                                        tabindex="10">Add State</button>
                                    <button class="btn btn-primary" type="button" id="btn_update" onclick="javascrip:updateProduct();"
                                        tabindex="10">Update</button>
                                    <button class="btn btn-danger" runat="server" type="reset" id="btn_reset" onclick="Reset();">
                                        Reset</button>
                                </div>
                            
                               
                                    </div>
                             </div>
                        </div>
                    </div>
                </div> </div>
                </div> </div>
                </div>
                
                <div id="error_Div2" runat="server">
                </div>
                <div id="error_bal">
                </div>
                <!-- Deposit In Account CONTENT -->



       <div class="row">
		<div class="col-md-12">
			<div class="inbox-sec">
				<div class="row">
					
					<div class="col-sm-12">
						<div class="inbox-lists">
                        <div class="inbox-action mainheading">
                            <div class="row">

               
                            <div class="col-sm-6">
                                <h4>
                                    <i class="fa fa-list"></i>District List
                                </h4>
                                </div>
                            <div class="col-sm-6">
                                <span class="tools"><a href="javascript:;" class="icon-download-alt element" data-original-title="Download"
                                    data-toggle="tooltip" data-placement="top"></a><a href="javascript:;" class="icon-print element"
                                        data-original-title="Print" onclick="callPrint();" data-toggle="tooltip" data-placement="top">
                                    </a><a href="javascript:;" class="icon-chevron-down"></a>
                                    <!--<a href="javascript:;" class="icon-remove"></a>-->
                                </span>
                                <div class="d-rightbuttonadd">
                            <button id="Button3" onclick="return ProductmangeBox();" class="btn purple-skin">
                                          <i class="fa fa-plus"></i>   Add New
                                        </button>
                            </div>
                                
                            </div>
                            </div>
                            </div>


                            <div class="mesages-lists">
                                 <div class="row">
                            <div class="col-sm-12">
                            <div class="table-d">
                            <div class="table-responsive">
                            <div class="" id="printT">
                                
                                <table class="table table-striped table-hover table-bordered" id="example">
                                    <thead>
                                        <tr style="background-color: #F0F0F0">
                                            <th>
                                                #
                                            </th>
                                            <th>
                                                Country Name
                                            </th>
                                            <th>
                                                State
                                            </th>
                                            <th>
                                                Status
                                            </th>
                                            <th>
                                                Option
                                            </th>
                                        </tr>
                                    </thead>
                                    <tbody id="RepMsg">
                                    </tbody>
                                </table>
                            </div>
                       
                <div id="myModal2" class="modal fade" tabindex="-1" role="dialog" aria-labelledby="myModalLabel2"
                    aria-hidden="true">
                    <div class="modal-dialog">
                        <div class="modal-content">
                    <div class="modal-header">
                        <button type="button" class="close" data-dismiss="modal" aria-hidden="true">
                            ×</button>
                        <h4 id="myModalLabel2">
                            Change State Status</h4>
                        
                    </div>
                    <div class="modal-body">
                        <h5>
                            Are you sure you want to change the status.</h5>
                    </div>
                    <div class="modal-footer">
                        <button data-dismiss="modal" class="btn sky-skin" onclick="UpdateConfirmation();">
                            Yes</button>
                        <button type="button" class="btn btn-danger" data-dismiss="modal" aria-hidden="true">
                            NO</button>
                    </div>
                            </div>
                        </div>
                </div>
                <!-- END Deposit In Account CONTENT -->
                <%--Success Div Begin--%>
                <%--  Success Div End--%>
            </div>
            <!-- END PAGE CONTAINER-->
       </div>
                            </div>
                            </div>
                                    
                                    
									</div>
<!-- Inbox lists -->
					</div>
				</div>
			</div>
		</div>
	</div>
</div>
    
</div>
  
  
</div>

</asp:Content>

