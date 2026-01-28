<%@ Page Title="" Language="C#" MasterPageFile="~/BOA/AdminMaster.master" AutoEventWireup="true" CodeFile="DistrictManage.aspx.cs" Inherits="BOA_DistrictManage_aspx" %>

<%@ Register Assembly="AjaxControlToolkit" Namespace="AjaxControlToolkit" TagPrefix="ajax" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="Server">
    <script src="d_newdhr/js/jquery-2.1.3.js"></script>
    
    <style>

        body {
            background: #e8edf2 none repeat scroll 0 0 !important;
        }
    </style>
    <!-- jQuery library -->
    <script src="https://ajax.googleapis.com/ajax/libs/jquery/3.3.1/jquery.min.js"></script>

    <!-- Latest compiled JavaScript -->
    <script src="https://maxcdn.bootstrapcdn.com/bootstrap/3.3.7/js/bootstrap.min.js"></script>
    <script>
        //________________________ Document Ready
        $(document).ready(function () {


            getcountry(0);
            Ddl_Category_SelectedIndexChanged(173);
            //  $('#progressdiv').html('<img src="../img/progress_loading.GIF" />');
            //   setTimeout(function () { getDistrictlist(0, 0); }, 200);
            //           
            //            Ddl_ProductCode_SelectedIndexChanged(0);
            $('#hidedistlist').addClass('DisplayNone');
            $('#hidetitle').addClass('DisplayNone');
            $("#btn_update").hide();
            $("#btn_add").show();
            $('#div_md').hide();
            $('#ManageProductBox').attr('DisplayNone');
            $('#fileuploadDiv').addClass('DisplayNone');

        });

        function ProductmangeBox() {
            $('#hidetitle').removeClass('DisplayNone');
            $('#div_md').show();
            $('#ManageProductBox').removeAttr('DisplayNone');
            $("#btn_update").hide();
            $("#btn_add").show();
            $('#Ddl_Category').val(173);
            return false;
        }

        var coucid, cousid;
        function SearchSpacifyField() {
            if (Validate() == true) {
                $('#example').dataTable().fnDestroy();
                $('#progressdiv').html('<img src="../img/progress_loading.GIF" />');
                setTimeout(function () { getDistrictlist(173, $('#ddlsearchstate').val()); }, 200);
            }
        }

        function Validate() {
            var errorText = "";
            var country = "";
            var state = "";
            var city = "";
            var isChecked = "";


            var country = $('#ddlsearchCountry').val();
            var state = $('#ddlsearchstate').val();
            if (country <= 0) {
                errorText += '&nbsp;<strong>* </strong> Please Select Counrty</br>';
                $('#Ddl_Category').focus();
            }
            if (state<=0) {
                errorText += '<strong>*</strong>Please select State';
                $('#ddlsearchstate').val();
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



        function getDistrictlist(cid, sid) {

            $.ajax({
                type: "POST",
                url: "getData.asmx/filtercountryState",
                //Pass the "Count" parameter, via JSON object.
                data: "{CID:'" + cid + "',SID:'" + sid + "'}",

                contentType: "application/json; charset=utf-8",
                dataType: "json",
                success: BuildTable,
                error: function (xhr, status, error) {

                }

            });
        }

        function BuildTable(msg) {
            $('#hidedistlist').removeClass('DisplayNone');
            $('#div_md').hide();
            var table = '';
            var jsonData = msg.d;
            for (var iCount = 0; iCount < jsonData.length; iCount++) {
                var row = '<tr>';

                row += '<td>' + (iCount + 1) + '</td>';
                row += '<td>' + jsonData[iCount].Statename + ' </td>';
                row += '<td>' + jsonData[iCount].DistName + '</td>';
                row += '<td> <span class="label label-' + jsonData[iCount].Activeclass + '">' + jsonData[iCount].Active + '</span></td>';
                row += '<td><a href="#!" onclick="return Edit(' + jsonData[iCount].distID + ',' + jsonData[iCount].SID + ',' + jsonData[iCount].CID + ');" style="text-decoration:none;"><i class="icon-pencil"></i><span class="hidden-phone"> Edit</span> </a> | <a href="#myModal2" data-toggle="modal" onclick="return ChangeStatus(' + jsonData[iCount].distID + ',' + jsonData[iCount].SID + ',' + jsonData[iCount].CID + ');" style="text-decoration:none;"><i class="' + jsonData[iCount].statusIcon + '"></i><span class="hidden-phone"> ' + jsonData[iCount].statusText + '</span> </a></td>';
                row += '</tr>';

                table += row;


            }

            $('#RepMsg').html(table);
            $('#example').dataTable().val(table);
            $('#progressdiv').html("");

        }

        //______________   Bind CountryList ________________

        function getcountry(CountryId) {

            $.ajax({
                type: "POST",
                url: "getData.asmx/GetCountryList",
                //Pass the "Count" parameter, via JSON object.
                data: "{CountryId:'0'}",

                contentType: "application/json; charset=utf-8",
                dataType: "json",
                success: BuildCategoryDropDownList,
                error: function (xhr, status, error) {

                }

            });
        }
        function BuildCategoryDropDownList(result) {

            var JoinCtr = 0;
            var RechargeCtr = 0;
            var table = '<option  value="0" >  Select country  </option>';
            var jsonData = result.d;
            for (var iCount = 0; iCount < jsonData.length; iCount++) {
                table += '<option value=' + jsonData[iCount].cid + '>' + jsonData[iCount].Countryname + '</option>';
            }
            $('#Ddl_Category').html(table);
            $('#ddlsearchCountry').html(table);
            $('#ddlsearchCountry').val(173);

        }

        //______________________ Category  Dropdownlist Selected Index Changed _____________________

        function Ddl_Category_SelectedIndexChanged(value) {

            $('#Ddl_Pcode').html('<option value=0>Loading...</option>');
            var _Category = {};
            _Category.CountryId = value;
            $.ajax({
                type: "POST",
                url: "getData.asmx/getStateList",
                data: "{CountryId:'" + value + "' }",
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                success: BuildProductCodeDropDownList,
                error: function (xhr, status, error) {
                    $('html, body').animate({ scrollTop: 0 }, '0.2');
                    $('#errorDiv').show();
                    $('#errorDiv').removeClass().addClass('alert alert-danger ');
                    $('#errorDiv').html("<button data-dismiss='alert' class='close'>×</button> <strong>Error , </strong>There are some technical error. Please Try Again2.");
                }
            });
        }
        function BuildProductCodeDropDownList(PcodeResult) {
            $('#Ddl_Pcode').html('');
            var JoinCtr = 0;
            var RechargeCtr = 0;
            var table = '<option  value="0" >  Select State  </option>';
            var jsonData = PcodeResult.d;
            if (jsonData.length > 0) {
                $('#Ddl_Pcode').removeAttr("disabled");
                $('#ddlsearchstate').removeAttr("disabled");
                for (var iCount = 0; iCount < jsonData.length; iCount++) {
                    table += '<option value=' + jsonData[iCount].sid + '>' + jsonData[iCount].Statename + '</option>';
                }
            }
            else {
                $('#Ddl_Pcode').html('');
                $('#ddlsearchstate').html('');
                $('#Ddl_Pcode').attr("disabled", "disabled");
                $('#ddlsearchstate').attr("disabled", "disabled");
                table = '<option  value="0" >  Not Found  </option>';
            }
            $('#Ddl_Pcode').html(table);
            $('#ddlsearchstate').html(table);



        }


        //______________________ Category  Dropdownlist Selected Index Changed _____________________

        function Ddl_ProductCode_SelectedIndexChanged(value) {

            $('#Select1').html('<option value=0>Loading...</option>');
            var _Category = {};

            _Category.CountryId = value;
            $.ajax({
                type: "POST",
                url: "getData.asmx/getdistrictList",
                data: "{CountryId:'" + value + "' }",
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                success: BuilddistricDropDownList,
                error: function (xhr, status, error) {
                    $('html, body').animate({ scrollTop: 0 }, '0.2');
                    $('#errorDiv').show();
                    $('#errorDiv').removeClass().addClass('alert alert-danger ');
                    $('#errorDiv').html("<button data-dismiss='alert' class='close'>×</button> <strong>Error , </strong>There are some technical error. Please Try Again2.");
                }
            });
        }
        function BuilddistricDropDownList(pResult) {
            $('#Select1').html('');
            var JoinCtr = 0;
            var RechargeCtr = 0;
            var table = '<option  value="0" >  Select District  </option>';
            var jsonData = pResult.d;
            if (jsonData.length > 0) {
                $('#Select1').removeAttr("disabled");
                for (var iCount = 0; iCount < jsonData.length; iCount++) {
                    table += '<option value=' + jsonData[iCount].distID + '>' + jsonData[iCount].DistName + '</option>';
                }
            }
            else {
                $('#Select1').html('');
                $('#Select1').attr("disabled", "disabled");
                table = '<option  value="0" >  Not Found  </option>';
            }
            $('#Select1').html(table);
        }

        //__________________________________AddCity_________________________   

        function AddProduct() {
            if (ValidateForm() == true) {
                var Product = {};
                Product.distID = "0";
                Product.Querytype = "Insert";
                Product.CID = $('#Ddl_Category').val();
                Product.SID = $('#Ddl_Pcode').val();
                //                Product.distID = $('#Select1').val();
                Product.DistName = $("#<%=txtstatename.ClientID%>").val();
                var isChecked = $('#StatusCheckbox:checked').val() ? true : false;
                Product.Active = isChecked;

                $.ajax({
                    type: "POST",
                    url: "getData.asmx/InsertDistrict",
                    data: "{proParam:" + JSON.stringify(Product) + " }",
                    contentType: "application/json; charset=utf-8",
                    dataType: "json",
                    success: citySucessInsert,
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

        function citySucessInsert(statesuccessmsg) {
            //alert("Insert in Sucess Message");
            $("#btn_add").attr("disabled", "disabled");
            var resultss = statesuccessmsg.d;
            if (resultss == 1) {
                $('html, body').animate({ scrollTop: 0 }, '0.2');
                $('#errorDiv').show();
                $('#errorDiv').removeClass().addClass('alert alert-success');
                $('#errorDiv').html("<button data-dismiss='alert' class='close'>×</button> <strong>Success , </strong>District Added Successfully.");
                $('#example').dataTable().fnDestroy();
                getDistrictlist($('#Ddl_Category').val(), $('#Ddl_Pcode').val());

            }
            else if (resultss == 2) {
                $('html, body').animate({ scrollTop: 0 }, '0.2');
                $('#errorDiv').show();
                $('#errorDiv').removeClass().addClass('alert alert-danger ');
                $('#errorDiv').html("<button data-dismiss='alert' class='close'>×</button> <strong></strong>Sorry !!! District Already Exist .");
                $('#example').dataTable().fnDestroy();
                getDistrictlist($('#Ddl_Category').val(), $('#Ddl_Pcode').val());

            }

            else {


                $('html, body').animate({ scrollTop: 0 }, '0.2');
                $('#errorDiv').show();
                $('#errorDiv').removeClass().addClass('alert alert-danger ');
                $('#errorDiv').html("<button data-dismiss='alert' class='close'>×</button> <strong>Failed , </strong>District Not Added Successfully.");
            }
        }


        //____________________ Check District Whether district is available on same city or not_____________________



        //_______________***************************************____________________________________________________

        // _________________________ Validate Form _____________

        function ValidateForm() {
            var errorText = "";
            var country = "";
            var state = "";
            var dist = "";
            var isChecked = "";

            var country = $('#Ddl_Category').val();
            var state = $('#Ddl_Pcode').val();
            //            var dist = $('#Select1').val();
            var dist = $("#<%=txtstatename.ClientID%>").val();
            var isChecked = $('#StatusCheckbox:checked').val() ? true : false;



            if (country <= 0) {
                errorText += '&nbsp;<strong>* </strong> Please Select Counrty</br>';
                $('#Ddl_Category').focus();
            }
            if (state <= 0) {
                errorText += '&nbsp;<strong>* </strong>Please Select State</br>';
                $('#Ddl_Pcode').focus();
            }
            //            if (dist <= 0) {
            //                errorText += '&nbsp;<strong>* </strong> Enter the District Name </br>';
            //                $('#Select1').focus();
            //            }
            if (dist == '') {
                errorText += '&nbsp;<strong>* </strong> Enter District Name </br>';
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


        //______________________________ Edit  ____________________

        var productID = 0;
        function Edit(distid, SID, CID) {
            //            Ddl_Category_SelectedIndexChanged(0);
            //            Ddl_ProductCode_SelectedIndexChanged(0);
            coucid = CID;
            cousid = SID;
            $('#hidetitle').removeClass('DisplayNone');
            $('#ManageProductBox').removeAttr('DisplayNone');
            $('#div_md').show();
            $('html, body').animate({ scrollTop: 0 }, '0.2');
            $("#btn_update").removeAttr("disabled");

            productID = distid;

            $.ajax({
                type: "POST",
                url: "getData.asmx/GetDist",
                data: "{CID:'" + distid + "'}",
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                success: BindProductTextBox,
                error: function (xhr, status, error) {

                    $('html, body').animate({ scrollTop: 0 }, '0.2');
                    $('#errorDiv').show();
                    $('#errorDiv').removeClass().addClass('alert alert-danger ');
                    $('#errorDiv').html("<button data-dismiss='alert' class='close'>×</button> <strong>Error , </strong>On Edititing are some technical error accurs. Please Try Again.");
                }

            });
        }

        function BindProductTextBox(productResult) {

            $("#btn_update").show();
            $("#btn_add").hide();
            $('#errorDiv').hide();
            var jsonData = productResult.d;
            $('#Ddl_Category').val(jsonData[0].CID);
            $('#Ddl_Pcode').val(jsonData[0].SID);
            //            $('#Select1').val(jsonData[0].distID);
            $("#<%=txtstatename.ClientID%>").val(jsonData[0].DistName);

            StatusCheckbox
            if (jsonData[0].Active == "Active") {
                $('#uniform-StatusCheckbox').addClass("focus");
                $("#StatusCheckbox1").parent("span").removeClass().addClass("checked");
                $("#StatusCheckbox1").attr('checked', 'checked');
                $('#uniform-StatusCheckbox1').removeClass("focus");
                $("#StatusCheckbox").parent("span").removeClass();
                $("#StatusCheckbox").removeAttr('checked')
            }
            else {
                $('#uniform-StatusCheckbox').addClass("focus");
                $("#StatusCheckbox").parent("span").removeClass().addClass("checked");
                $("#StatusCheckbox").attr('checked', 'checked');
                $('#uniform-StatusCheckbox').removeClass("focus");
                $("#StatusCheckbox1").parent("span").removeClass();
                $("#StatusCheckbox1").removeAttr('checked')
            }


        }







        //_______________________________UpdateState ____________________________

        function updateProduct() {
            if (ValidateForm() == true) {

                var Product = {};
                Product.Querytype = "UPDATED";
                Product.distID = productID;
                Product.CID = $('#Ddl_Category').val();
                Product.SID = $('#Ddl_Pcode').val();
                //                Product.distID = $('#Select1').val();
                Product.DistName = $("#<%=txtstatename.ClientID%>").val();
                var isChecked = $('#StatusCheckbox:checked').val() ? true : false;
                Product.Active = isChecked;


                $.ajax({
                    type: "POST",
                    url: "getData.asmx/InsertDistrict",
                    data: "{proParam:" + JSON.stringify(Product) + " }",
                    contentType: "application/json; charset=utf-8",
                    dataType: "json",
                    success: ProductUpdateSuccessMsg,
                    error: function (xhr, status, error) {
                        $("#btn_update").removeAttr("disabled");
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
        function ProductUpdateSuccessMsg(successmsg2) {
            $("#btn_update").attr("disabled", "disabled");
            var result = successmsg2.d;

            if (result == 1) {
                $('html, body').animate({ scrollTop: 0 }, '0.2');
                $('#errorDiv').show();
                $('#errorDiv').removeClass().addClass('alert alert-success');
                $('#errorDiv').html("<button data-dismiss='alert' class='close'>×</button> <strong>Success , </strong>District Updated Successfully.");
                $('#example').dataTable().fnDestroy();
                getDistrictlist(coucid, cousid);

            }
            else if (result == 3) {
                $('html, body').animate({ scrollTop: 0 }, '0.2');
                $('#errorDiv').show();
                $('#errorDiv').removeClass().addClass('alert alert-danger ');
                $('#errorDiv').html("<button data-dismiss='alert' class='close'>×</button> <strong>Sorry</strong>District already exist.");
                $('#example').dataTable().fnDestroy();
                getDistrictlist($('#Ddl_Category').val(), $('#Ddl_Pcode').val());

            }
            else {
                $('html, body').animate({ scrollTop: 0 }, '0.2');
                $('#errorDiv').show();
                $('#errorDiv').removeClass().addClass('alert alert-danger ');
                $('#errorDiv').html("<button data-dismiss='alert' class='close'>×</button> <strong>Failed , </strong>District Not Updated Successfully.");
            }
        }








        //____________________________ ChangeStatus ________________
        var UpdateStatusproductid = 0;
        function ChangeStatus(distID, SID, CID) {
            coucid = CID;
            cousid = SID;

            UpdateStatusproductid = distID;
        }
        function UpdateConfirmation() {
            var Product = {};
            Product.QueryType = "ChangeStatus";
            Product.distID = UpdateStatusproductid;

            $.ajax({
                type: "POST",
                url: "getData.asmx/InsertDistrict",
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
                $('#errorDiv').html("<button data-dismiss='alert' class='close'>×</button> <strong>Success , </strong>District status change successfully.");
                $('#example').dataTable().fnDestroy();
                getDistrictlist(coucid, cousid);
            }
            else {
                $('html, body').animate({ scrollTop: 0 }, '0.2');
                $('#errorDiv').show();
                $('#errorDiv').removeClass().addClass('alert alert-danger ');
                $('#errorDiv').html("<button data-dismiss='alert' class='close'>×</button> <strong>Failed , </strong>District status not changed.");
            }
        }




        //_____________________ Reset Button _______

        function Reset() {
            window.location = "AdistrictManage.aspx";
        }
        //_______________________________________________ Print _________________________________________


        function callPrint() {
            w = window.open("printwelcome.htm?name=Product Category List", "", "location=0,status=1,scrollbars=1,width=1000,height=650");
            w.moveTo(0, 0);
        }

    </script>

</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="Server">

   <div class="main-content">
        <div class="breadcrumbs">
            <ul>
                <li><a href="#/" title="">Home</a></li>
                <li><a href="#/" title="">Manage District</a></li>
            </ul>
        </div>
        <div class="heading-sec">
    <div class="row">
      <div class="col-md-4 column">
        <div class="heading-profile">
          <h2>Manage District</h2>
          <span>Manage District</span> </div>
      </div>
      <div class="col-md-8 column">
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

            <div>
                <!-- BEGIN PAGE CONTAINER-->
                
                
                            <ul class="breadcrumb" style="display:none;">
                                <li><a href="Default.aspx"><i class="icon-home"></i></a><span class="divider">&nbsp;</span>
                                </li>
                                <li><a href="#">Master</a><span class="divider">&nbsp;</span></li>
                                <li><a href="districtManage.aspx">Manage district</a><span class="divider-last">&nbsp;</span></li>
                                <li class="pull-right search-wrap">
                                    <form class="hidden-phone" action="MemberSearch.aspx" method="get">
                                        <div class="search-input-area">
                                            <input id="Quick_member_Serch" class="search-query" type="text" placeholder="Quick Member Search">
                                            <i class="icon-search" id="btn_QuickMemberSearch"></i>
                                        </div>
                                    </form>
                                </li>
                            </ul>
                         
                    <!-- END PAGE HEADER-->
                    <!--Enter Evoucher -->
                    <div id="errorDiv">
                    </div>
                    <div id="errorT" runat="server">
                    </div>


                    <div class="row">
		<div class="col-md-12" >
			<div class="inbox-sec">
				<div class="row">
					
					<div class="col-sm-12">
						<div class="inbox-lists">
                                <div class="inbox-action mainheading" id="Div2">
                                    <h4>
                                        <i class="fa fa-filter"></i>Search And Filter</h4>
                                   
                                </div>
                              </div>
                            <div class="mesages-lists">
                                <div class=""  id="searchDir" >
                                <div class="stepsForm sf-theme-red " id="Div3">
                                    
                                    <div class="widget-body  form-horizontal ng-pristine ng-valid">
                                        <div class="row">
                                        <div class="col-sm-6">
                                            <div class="sf_columns">
                                                <label>
                                                    Country</label>
                                            
                                                    <select class="form-control" id="ddlsearchCountry" onchange="Ddl_Category_SelectedIndexChanged(this.value);"
                                                        tabindex="1">
                                                    </select>
                                               
                                            
                                                </div>
                                        </div>
                                        <div class="col-sm-6">
                                           
                                            <div id="div5" class="sf_columns">
                                                <label>
                                                    State</label>
                                                <div>
                                                    <select class="form-control" id="ddlsearchstate" tabindex="1">
                                                        <option value="0">Select State </option>
                                                    </select>
                                                </div>
                                            </div>
                                           </div>
                                        <div class="col-sm-12" align="center">
                                            <label style="width:100%; color:#fff;">.
                                                    </label>

                                            <button class="btn btn-success" type="button" id="Button1" onclick="javascript:SearchSpacifyField();"
                                                tabindex="1" style="height: 44px;">
                                                <i class=" icon-search icon-white"></i>Search</button>
                                        </div>
                                    </div>
                                        </div>
                                        </div>
                                    <div>
                                        <div id="progressdiv" class="span12 center" style="text-align: center;">
                                        </div>
                                    </div>
                                    <br clear="all">
                                    <p align="center" id="p1">
                                    </p>
                                    <p align="center">
                                    </p>
                                </div>
                            
                             </div>



                            <%--  






                <div class="span12">--%>
                            
           <!-- Inbox lists -->
					</div>
				</div>
			</div>
		</div>
	</div>
                  <div class="row">
		<div class="col-md-12" >
			<div class="inbox-sec">
				<div class="row">
					
					<div class="col-sm-12" id="div_md" style="display:none">
                        <div class="inbox-lists">
                                <div  class="inbox-action mainheading" id="hidetitle">
                                    <h4>
                                        <i class="fa fa-map-signs"></i> Manage District</h4>
                                   
                                </div>
                            </div>
                        <div class="mesages-lists">
                                <div class="widget-body" id="ManageProductBox" >
                                    <div class="form-horizontaal stepsForm sf-theme-red" id="searchDir">
                                            <div class="col-sm-4">
                                                <div class="sf_columns">
                                                <label>
                                                    Country</label>
                                                <div class="">
                                                    <select class="form-control" id="Ddl_Category" onchange="Ddl_Category_SelectedIndexChanged(this.value);"
                                                        tabindex="1">
                                                    </select>
                                                </div>
                                                    </div>
                                            </div>
                                            <div class="col-sm-4">
                                                <div class="sf_columns">
                                                <label> Select Status</label>
                                                <div class="sf-radio">
                                                    <label>
                                                        <input type="radio" id="StatusCheckbox" tabindex="3" name="Status" checked="checked" /><span></span>
                                                        Activate
                                                    </label>
                                                    <label>
                                                        <input type="radio" id="StatusCheckbox1" tabindex="4" name="Status" /><span></span>
                                                        De-Active
                                                    </label>
                                                    </div>
                                                </div>
                                            </div>
                                  


                                            <div id="div8" class="col-sm-4">
                                                <div class="sf_columns">
                                                <label>
                                                    State</label>
                                                <div class="controls">
                                                    <select class="form-control" id="Ddl_Pcode" onchange="Ddl_ProductCode_SelectedIndexChanged(this.value);"
                                                        disabled="disabled" tabindex="2">
                                                        <option value="0">Select State </option>
                                                    </select>
                                                </div>
                                                    </div>
                                            </div>
                                            <div class="col-sm-4">
                                                <div class="sf_columns">
                                                <label>
                                                    Enter District</label>
                                                <div class="controls">
                                                    <asp:TextBox ID="txtstatename" TabIndex="5" CssClass="form-control" runat="server"
                                                        data-placement="right" data-original-title="Enter name Of district"></asp:TextBox>
                                                </div>
                                                    </div>
                                            </div>
                                    
                                    <p align="center" id="progressbar">
                                    </p>
                                    <div class="col-sm-12 center" align="center">
                                        <button class="btn btn-success" type="button" id="btn_add" onclick="javascrip:AddProduct();"
                                            tabindex="6">
                                            Add District</button>
                                        <button class="btn btn-primary" type="button" id="btn_update" onclick="javascrip:updateProduct();"
                                            tabindex="7">
                                             Update</button>
                                        <button class="btn btn-danger" tabindex="8" runat="server" type="reset" id="btn_reset"
                                            onclick="Reset();">
                                             Reset</button>
                                    </div>


                                   
                                </div></div>
                        
</div>
                        </div>
				</div>
			</div>
		</div>
	</div>

                    <!-- END Enter Evoucher -->
                    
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

             
                                <div class="col-sm-6" id="hidedistlist">
                                    <h4>
                                        <i class="icon-list-ol"></i>District List
                                    </h4>
                                    </div>
                                <div class="col-sm-6">
                                    <span class="tools"><a href="#" class="icon-download-alt element" onclick="tableToExcel('example', 'District' , 'DISTRICT LIST')"
                                        data-original-title="Download" data-toggle="tooltip" data-placement="top"></a><a
                                            href="javascript:;" class="icon-print element" data-original-title="Print" onclick="callPrint();"
                                            data-toggle="tooltip" data-placement="top"></a><a href="javascript:;" class="icon-chevron-down"></a>
                                        <!--<a href="javascript:;" class="icon-remove"></a>-->
                                    </span>

                                    <div class="d-rightbuttonadd">
                                    <button id="Button3" onclick="return ProductmangeBox();" class="btn purple-skin">
                                                Add New <i class="icon-plus"></i>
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
                                <div class="widget-body" id="printT">
                                    <table class="table table-striped table-hover table-bordered" id="example">
                                        <thead>
                                            <tr style="background-color: #F0F0F0">
                                                <th>#
                                                </th>
                                                <th>StateName
                                                </th>
                                                <th>DistrictName
                                                </th>
                                                <th>Status
                                                </th>
                                                <th>Option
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
                            <h3 id="myModalLabel2">Change District Status</h3>
                        </div>
                        <div class="modal-body">
                            <p>
                                Are you sure you want to change the status.
                            </p>
                        </div>
                        <div class="modal-footer">
                            <button data-dismiss="modal" class="btn btn-primary" onclick="UpdateConfirmation();">
                                Yes</button>
                            <button type="button" class="btn btn-primary" data-dismiss="modal" aria-hidden="true">
                                NO</button>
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
			</div>
		</div>
	</div>
</div>
    
</div>
  
  
</div>
</asp:Content>

