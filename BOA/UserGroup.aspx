<%@ Page Title="" Language="C#" MasterPageFile="~/BOA/AdminMaster.master" AutoEventWireup="true" CodeFile="UserGroup.aspx.cs" Inherits="BOA_UserGroup" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
        <script src="d_newdhr/js/jquery-2.1.3.js"></script>
    <%--  Date pivker csss--%>
     <link rel="stylesheet" href="//code.jquery.com/ui/1.12.1/themes/base/jquery-ui.css"/>
	<link rel="stylesheet" href="/resources/demos/style.css"/>
	<script src="https://code.jquery.com/jquery-1.12.4.js"></script>
	<script src="https://code.jquery.com/ui/1.12.1/jquery-ui.js"></script>

    <style>
        .DisplayNone{display:none;}
    </style>
    <script>
        //________________________________________________Document Ready _________________________________
        var CurrencyCode = '<%= Session["A_CurrencyCode"] %>';
        var CurrencyRate = '<%= Session["A_CurrencyRate"] %>';
        var CurrencySymbol = '<%= Session["A_CurrencySymbol"] %>';

        jQuery(document).ready(function () {
            $("#btn_update").hide();
            $("#btn_add").show();
            $('#ManageProductBox').addClass('DisplayNone');
            $('#fileuploadDiv').addClass('DisplayNone');
            
            GetEVoucher('0', '0', '0', '0', '127.0.0.1');
            getUserGroup();
            SearchText();            
        });
        function getUserGroup()
        {
            $.ajax({
                type: "POST",
                contentType: "application/json; charset=utf-8",
                url: "getdata.asmx/GetStockist",
                data: "",
                dataType: "json",
                success: bindUserG,
                error: function (result) {

                }
            });              
        }
         function bindUserG(msg) {
            var JoinCtr = 0;
            var RechargeCtr = 0;
            var table = '<option  value="-1" >--Select User Group--</option>';
            var jsonData = msg.d;
            for (var iCount = 0; iCount < jsonData.length; iCount++) {
                table += '<option value=' + jsonData[iCount].ugid + '>' + jsonData[iCount].GroupName + '</option>';
            }
            $('#sel1').html(table);
        }

        function SearchText() {
            $(".autosuggest").autocomplete({
                source: function (request, response) {
                    $.ajax({
                        type: "POST",
                        contentType: "application/json; charset=utf-8",
                        url: "getdata.asmx/GetAutoCompleteData",
                        data: "{'username':'" + $('#<%=txtUserName.ClientID %>').val() + "'}",
                        dataType: "json",
                        success: function (data) {
                            response(data.d);
                        },
                        error: function (result) {

                        }
                    });
                }
            });
        }


        //_______________________________________________Get All E- Voucher List _________________________________________
        
        function GetEVoucher(loginid, groupName, kid, adid, IP) {
            $.ajax({
                type: "POST",
                url: "getData.asmx/GetStockistUsers",
                data: "{userName:'" + loginid + "', ugid : '" + groupName + "',kid : '" + kid + "',queryType:'List', adid:'" + adid + "', IP:'"+ IP +"'}",
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                success: BindListVoucher,
                error: function (xhr, status, error) {
                    alert(xhr.statusText);
                }

            });
        }
        function BindListVoucher(msg) {
            var table = '';
            var jsonData = msg.d;
            for (var iCount = 0; iCount < jsonData.length; iCount++) {
                var row = '<tr>';

                row += '<td>' + (iCount + 1) + '</td>';
                row += '<td>' + jsonData[iCount].LoginID + '</td>';
                row += '<td >' + jsonData[iCount].Name + '</td>';
                row += '<td >' + jsonData[iCount].GroupName + '</td>';                
                row += '</tr>';
                table += row;
            }

            $('#repMsg').html(table);
            $('#example').dataTable().val(table);
            $('#DisableDiv').html("");
            $('#progressicon_text').html("");
        }

        function ProductmangeBox() {
            $("#btn_add").show();
            $('#ManageProductBox').removeClass('DisplayNone');
            $("#btn_update").hide();
            return false;
        }


         function getMem() {
                if ($("#<%=txtUserName.ClientID%>").val() == "") {
                    $('#errorDiv').html("" + '<%=  MSG.Show("Search_MemberId") %>' + "");
                    $('#errorDiv').addClass("alert alert-danger");
                    $('#errorDiv').show();
                    return false;
                }
                else { $('#errorDiv').hide(); }

                $.ajax({
                    type: "POST",
                    url: "getData.asmx/GetMem",

                    //Pass the "Count" parameter, via JSON object.
                    data: "{LoginID:'" + $("#<%=txtUserName.ClientID%>").val() + "'}",
                    contentType: "application/json; charset=utf-8",
                    dataType: "json",
                    success: bindDetail,
                    error: function (xhr, status, error) {
                        $('#errorDiv').html("" + '<%=  MSG.Show("Invalid_UserId") %>' + "");
                        $('#errorDiv').addClass("alert alert-danger");
                        $('#errorDiv').show();
                    }

                });
                }
                function bindDetail(msg) {
                    var jsonData = msg.d;
                    if (jsonData.length > 0) {
                        $("#<%=txtName.ClientID%>").val(jsonData[0].fullName);
                    $('#errorDiv').hide();
                }
                else {
                    $("#<%=txtName.ClientID%>").val("");
                    
                    $('#errorDiv').html("" + '<%=  MSG.Show("Invalid_UserId") %>' + "");
                    $('#errorDiv').addClass("alert alert-danger");
                    $('#errorDiv').show();
                }
            }

        //-----------------------------------
        function AddProduct() {
                if (ValidateForm() == true) {
                    var query = "Insert";
                    
                    var UserName = "";
                    var ugid = "0";
                    UserName = $("#<%=txtUserName.ClientID%>").val();
                    ugid = $("#sel1").val();
                    $.ajax({
                        type: "POST",
                        url: "getData.asmx/GetStockistUsers",
                        data: "{userName:'" + UserName + "',ugid:'" + ugid + "',kid:'1',queryType:'" + query + "',adid:'2',IP:'127.0.0.1'}",
                        contentType: "application/json; charset=utf-8",
                        dataType: "json",
                        success: ProductAddSuccessMsg,
                        error: function (xhr, status, error) {
                            $('html, body').animate({ scrollTop: 0 }, '0.2');
                            $('#errorDiv').show();
                            $('#errorDiv').removeClass().addClass('alert alert-danger ');
                            $('#errorDiv').html("<button data-dismiss='alert' class='close'>×</button> <strong>Error, </strong>There are some technical error. Please Try Again.");
                        }
                    });
                }
                else {

                }
            }

        function ProductAddSuccessMsg(successmsg) {


            $("#btn_add").attr("disabled", "disabled");
            var result = successmsg.d;
            if (result==0) {

                $('html, body').animate({ scrollTop: 0 }, '0.2');
                $('#errorDiv').show();
                $('#errorDiv').removeClass().addClass('alert alert-success');
                $('#errorDiv').html("<button data-dismiss='alert' class='close'>×</button> <strong>Success, </strong>Bank Added Successfully.");
                $("#btn_add").attr("disabled", "disabled");
                GetProduct();

            }
            else {
                $('html, body').animate({ scrollTop: 0 }, '0.2');
                $('#errorDiv').show();
                $('#errorDiv').removeClass().addClass('alert alert-danger ');
                $('#errorDiv').html("<button data-dismiss='alert' class='close'>×</button> <strong>Failed,</strong> User group not assigned.");
            }
        }

        function ValidateForm() {
            var errorText = "";
            var Name = "";
            var UserName = "";
            var ugid = "0";
            UserName = $("#<%=txtUserName.ClientID%>").val();
            Name = $("#<%=txtName.ClientID%>").val();
            ugid = $("#sel1").val();
            if (UserName == '') {
                errorText += '&nbsp;<strong>*</strong>Enter Username </br>';
                $("#<%=txtUserName.ClientID%>").focus();
            }
            if (Name == '') {
                errorText += '&nbsp;<strong>*</strong>Enter Name </br>';
                $("#<%=txtUserName.ClientID%>").focus();
            }
            if (ugid == '-1') {
                errorText += '&nbsp;<strong>*</strong>Select User Group</br>';
                $("#sel1").focus();
            }

                if (errorText != '') {
                $('html, body').animate({ scrollTop: 0 }, '0.2');
                $('#errorDiv').show();
                $('#errorDiv').removeClass().addClass('alert alert-danger ');
                $('#errorDiv').html("<button data-dismiss='alert' class='close'>×</button> <strong>Required,</strong> Some field empty...<br/>" + errorText);
                return false;
            }
            else {
                $('#errorDiv').removeClass();
                $('#errorDiv').html('');
                $('#errorDiv').hide();
                return true;
            }
        }

        </script>

</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">
     <div class="main-content">
        <div class="breadcrumbs">
            <ul>
                <li><a href="Default.aspx" title="">Home</a></li>
                <li><a href="#" title="">User Manager</a></li>
                <li><a href="#" title="">User Group</a></li>
            </ul>                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                          
        </div>
        <div class="heading-sec">
            <div class="row">
                <div class="col-md-4 column">
                    <div class="heading-profile">
                        <h2>Users Group</h2>
                        <span>Summary of stockist users</span>
                    </div>
                </div>
                <div class="col-md-8 column hidden">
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

                           
                    <div class="panel-content ng-scope">
             
      

             <div class="row" id="ManageProductBox">
                    <div class="col-md-12">
                        <div class="inbox-sec">
                            <div class="row">
                                <div class="col-sm-12">
                                    <div class="inbox-lists">
                                        <div class="inbox-action mainheading">
                                            <h4><i class="icon-money"></i>Manage User Group</h4>
                                                <span class="tools">
                                                    <a href="javascript:;" class="icon-chevron-up"></a>
                                                 </span>
                                        </div>
                                        <div class="mesages-lists">
                                            <div id="errorDiv"></div>
                                            <div id="searchDir" class="stepsForm sf-theme-red">
                                                <div class="row">
                                                    <div class="col-sm-6">
                                                        <div class="control-group">
                                                            <label class="control-label">
                                                                Username</label>
                                                            <div class="sf_columns">
                                                            <div class="input-append input-h-append">
                                                                <input type="text" id="txtUserName" runat="server" style="width:80%" class="autosuggest mobile-phone10" />

                                                                <button class="btn sky-skin mobile-phone91" type="button" id="btSearch" runat="server" onclick="return getMem();" style="height: 40px; background: black; margin-bottom: 1px;"><i class="fa fa-search"></i></button>

                                                            </div>
                                                </div>
                                                        </div>
                                                    </div>
                                                    <div class="col-sm-6">
                                                        <div class="control-group">
                                                            <label class="control-label">
                                                               Name</label>
                                                            <div class="controls input-icon">
                                                                <input type="text" id="txtName" class="span8" runat="server" />                                                                
                                                            </div>
                                                        </div>
                                                    </div>
                                                </div>

                                                <div class="row">
                                                    <div class="col-sm-6">
                                                        <div class="control-group">
                                                            <label class="control-label">
                                                                User Group</label>
                                                            <div class="controls input-icon">
                                                               <select data-placeholder="-- Select --" class="span11" tabindex="-1" id="sel1"></select>
                                                            </div>
                                                        </div>
                                                    </div>
                                                    <div class="col-sm-6">
                                                        <div class="control-group">
                                                            <label class="control-label">
                                                              </label>
                                                            <div class="controls input-icon">
                                                                       <button type="button" id="btn_add" runat="server" onclick="javascrip:AddProduct();" class="btn  sky-skin  sml-btn ">Submit</button>
                                                                        <button class="btn btn-info" type="button" id="btn_update" onclick="javascrip:updateProduct();" tabindex="10"><i class="icon-refresh icon-white"></i>Update</button>

                                                                        <button type="reset" onclick="Reset();" class="btn  red-skin  sml-btn ">Reset</button>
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

                    <!-- END FORM-->
                    <!-- EVOUCHER LIST  -->
               <div class="row">
                    <div class="col-md-12">
                        <div class="inbox-sec">
                            <div class="row">
                                <div class="col-sm-12">
                                    <div class="inbox-lists">
                                        <div class="inbox-action mainheading">
                                            <div class="row">
                                                <div class="col-sm-6">

                                                    <h4><i class="fa fa-list"></i>Users List</h4>
                                                </div>
                                                <div class="col-sm-6">
                                                    <div class="d-rightbuttonadd">
                                                        <button type="button" id="Button3" onclick="return ProductmangeBox();" class="btn purple-skin"><i class="fa fa-plus"></i>Add New</button>
                                                    </div>
                                                </div>
                                            </div>
                                        </div>

                                        <div class="mesages-lists">
                                             <table class="table table-striped table-bordered table-advance table-hover" id="example">
                                    <thead>
                                        <tr style="background-color: #F0F0F0">
                                           <th>#</th>
                                            <th >
                                                Username
                                            </th>
                                            <th >
                                                Name
                                            </th>
                                            <th >
                                                Stockist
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
                </div>
            <!-- END PAGE CONTAINER-->
    </div>
         </div>
</asp:Content>

