<%@ Page Title="" Language="C#" MasterPageFile="~/BOA/AdminMaster.master" AutoEventWireup="true" CodeFile="KitProduct.aspx.cs" Inherits="BOA_KitProduct" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
    <script src="d_newdhr/js/jquery-2.1.3.js"></script>
    <%--  Date pivker csss--%>
     <link rel="stylesheet" href="//code.jquery.com/ui/1.12.1/themes/base/jquery-ui.css"/>
	<link rel="stylesheet" href="/resources/demos/style.css"/>
	<script src="https://code.jquery.com/jquery-1.12.4.js"></script>
	<script src="https://code.jquery.com/ui/1.12.1/jquery-ui.js"></script>
    <script src="../js/jquery-1.8.2.min.js"></script>
     <%--  Date pivker csss--%>
    <script>

        $(window).load(function () {
            $('#7').addClass('active');
            $('#9').addClass('active1111');
        });

</script>  
    <style>
        .active1111 {
        background-color:#f9f9f9 !important;
        }

        .alert {
            width: 100%;
            float: left;
            padding: 10px 14px;
            font-size: 12px;
            margin: 8px 0px 15px;
        }

        .btn {
    display: inline-block;
    padding: 4px 25px !important;
    font-size: 14px !important;
    color: #fff !important;
}

        .btn-success {
    color: #fff;
    background-color: #5cb85c;
    border-color: #4cae4c;
}




    </style> 


    <script>
        var CurrencyCode = '<%= Session["A_CurrencyCode"] %>';
        var CurrencyRate = '<%= Session["A_CurrencyRate"] %>';
        var CurrencySymbol = '<%= Session["A_CurrencySymbol"] %>';
        //---------------- Get data--------------------//
        jQuery(document).ready(function () {
            getVoucherDeatils();

            // getKit('0');
            //$('#ctl00_ContentPlaceHolder1_errorDiv').hide();
            
        });
        

        function getVoucherDeatils() {
           
            $.ajax({
                type: "POST",
                url: "getData.asmx/getproductkit",
                data: "{}",
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                success: bindDetail2,
                error: function (xhr, status, error) {
                    $('#errorDiv').html("" + '<%=  MSG.Show("Invalid_UserId") %>' + "");
                        $('#errorDiv').addClass("alert alert-error");
                        $('#errorDiv').show();
                    }
                });
                }
        function bindDetail2(msg) {
           
            
                    var table = '';
                    var jsonData = msg.d;
                    for (var iCount = 0; iCount < jsonData.length; iCount++) {
                        var row = '<tr>';
                        row += '<td>' + (iCount + 1) + '</td>';
                        row += '<td>' + jsonData[iCount].couriername + '</td>';
                        row += '<td>' + jsonData[iCount].receivedby + '</td>';
                        row += '<td>' + jsonData[iCount].Delremark + '</td>';
                        row += '<td>' + jsonData[iCount].Active + '</td>';
                        row += '<td><a href="#!" onclick="return Edit(' + jsonData[iCount].kid + ');" style="text-decoration:none;"><i class="icon-pencil"></i><span class="hidden-phone"> Edit</span> </a><a  class="" href="#!" onclick="return deleteproduct(' + jsonData[iCount].kid + ');" style="text-decoration:none;"> | <i class=" icon-remove-sign"></i><span class="hidden-phone"> Delete</span></a>   </td>';
                       
                        row += '</tr>';
                        table += row;
                    }
                    $('#repMsg').html(table);
                    $('#example').dataTable().val(table);

        }


        function deleteproduct(msgID) {
            $.ajax({
                type: "POST",
                url: "getData.asmx/deleteproduct",
                data: "{AnID:" + msgID + "}",
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                success: deleteSucess2,
                error: function (xhr, status, error) {
                    alert(xhr.statusText);
                    //alert(status);
                    return false;
                }

            });
        }

        function deleteSucess2(msg) {
            debugger;
            var jsonData = msg.d;

            $('html, body').animate({ scrollTop: 0 }, '0.2');
            $('#ctl00_ContentPlaceHolder1_errorDiv').show();
            $('#ctl00_ContentPlaceHolder1_errorDiv').removeClass().addClass('alert alert-success ');
            $('#ctl00_ContentPlaceHolder1_errorDiv').html("<button data-dismiss='alert' class='close'>×</button> <strong>Product deleted Successfully</strong><br/>");

            
            getVoucherDeatils();
            return false;

            
        }


        function changestatus(msgID) {

            changestatusByID(msgID);
        }
        function changestatusByID(msgID) {
            $.ajax({
                type: "POST",
                url: "getData.asmx/changestatus",
                data: "{AnID:" + msgID + "}",
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                success: changeSucess,
                error: function (xhr, status, error) {
                    alert(xhr.statusText);
                    //alert(status);
                    return false;
                }

            });
        }

        function changeSucess(msg) {
            var jsonData = msg.d;
            alert("Product Status Changed Successfully.");
            getVoucherDeatils();
            return false;
        }



        var Kid = 0;
        function Edit(kid) {
            
            $('#packageEdit').removeClass('DisplayNone');
            $('html, body').animate({ scrollTop: 0 }, '0.2');
            $("#btn_update").removeAttr("disabled");
            Kid = kid;

            $.ajax({
                type: "POST",
                url: "getData.asmx/getproductkitlist",
                data: "{kid:'" + kid + "'}",
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                success: BindProductTextBox,
                error: function (xhr, status, error) {
                    $('html, body').animate({ scrollTop: 0 }, '0.2');
                    $('#errorDiv').show();
                    $('#errorDiv').removeClass().addClass('alert alert-danger ');
                    $('#errorDiv').html("<button data-dismiss='alert' class='close'>×</button> <strong>Error, </strong>There are some technical error. Please Try Again.");
                }

            });
        }

        function BindProductTextBox(productResult) {
            debugger;
            $("#btn_update").show();
            $("#btn_add").hide();
            $('#errorDiv').hide();
            var jsonData = productResult.d;

            $("#<%=ddlpackage.ClientID%>").val(jsonData[0].kitcode);
            $("#<%=ddlproduct.ClientID %>").val(jsonData[0].product);
            $("#<%=txtNoOfEpin.ClientID %>").val(jsonData[0].option);
            $("#<%=txtquant.ClientID %>").val(jsonData[0].qty);

            $("#<%=ddlpackage.ClientID%>").attr('disabled', 'disabled');
            $("#<%=ddlproduct.ClientID %>").attr('disabled', 'disabled');
             $("#<%=txtNoOfEpin.ClientID %>").attr('disabled', 'disabled');


    
        }
       

        function allowOnlyNumber(evt) {
            var charCode = (evt.which) ? evt.which : event.keyCode
            if (charCode > 31 && (charCode < 48 || charCode > 57))
                return false;
            return true;
        }


        function validate()
           
        {
            debugger;
            var joining = $("#<%= ddlpackage.ClientID%>").val();
            var option = $("#<%= txtNoOfEpin.ClientID%>").val();
            var product = $("#<%= ddlproduct.ClientID%>").val();
            var quant = $("#<%= txtquant.ClientID%>").val();

            if (joining == "0") {
                $('html, body').animate({ scrollTop: 0 }, '0.2');
                $('#ctl00_ContentPlaceHolder1_errorDiv').show();
                $('#ctl00_ContentPlaceHolder1_errorDiv').removeClass().addClass('alert alert-danger ');
                $('#ctl00_ContentPlaceHolder1_errorDiv').html("<button data-dismiss='alert' class='close'>×</button> <strong>Please Select Joining Package </strong><br/>");
                return false;

            }

            if (option == "") {
                $('html, body').animate({ scrollTop: 0 }, '0.2');
                $('#ctl00_ContentPlaceHolder1_errorDiv').show();
                $('#ctl00_ContentPlaceHolder1_errorDiv').removeClass().addClass('alert alert-danger ');
                $('#ctl00_ContentPlaceHolder1_errorDiv').html("<button data-dismiss='alert' class='close'>×</button> <strong>Please Enter Option</strong><br/>");
                return false;

            }

            if (product == "0") {
                $('html, body').animate({ scrollTop: 0 }, '0.2');
                $('#ctl00_ContentPlaceHolder1_errorDiv').show();
                $('#ctl00_ContentPlaceHolder1_errorDiv').removeClass().addClass('alert alert-danger ');
                $('#ctl00_ContentPlaceHolder1_errorDiv').html("<button data-dismiss='alert' class='close'>×</button> <strong>Please Select product</strong><br/>");
                return false;

            }

            if (quant == "") {
                $('html, body').animate({ scrollTop: 0 }, '0.2');
                $('#ctl00_ContentPlaceHolder1_errorDiv').show();
                $('#ctl00_ContentPlaceHolder1_errorDiv').removeClass().addClass('alert alert-danger ');
                $('#ctl00_ContentPlaceHolder1_errorDiv').html("<button data-dismiss='alert' class='close'>×</button> <strong>Please Enter Quantity</strong><br/>");
                return false;

            }

           

        }

        //function getKit(s) {
        //    $.ajax({
        //        type: "POST",
        //        url: "getData.asmx/GetKitsell",
        //        //Pass the "Count" parameter, via JSON object.
        //        data: "{kid:'" + s + "', kitType:'-1'}",
        //        contentType: "application/json; charset=utf-8",
        //        dataType: "json",
        //        success: BuildTable,
        //        error: function (xhr, status, error) {
        //            alert(xhr.statusText);
        //        }

        //    });
        //}
        //function BuildTable(msg) {
        //    var JoinCtr = 0;
        //    var RechargeCtr = 0;
        //    var table = '<option  value="-1" >--Select Package--</option>';
        //    var jsonData = msg.d;
        //    for (var iCount = 0; iCount < jsonData.length; iCount++) {
        //        table += '<option value=' + jsonData[iCount].kID + '>' + jsonData[iCount].kitCode + '</option>';
        //    }
        //    $('#sel1').html(table);
        //}


        //function getproduct(catalogid) {
        //    debugger;
        //    $.ajax({
        //        type: "POST",
        //        url: "getData.asmx/GetProduct23",
        //        //Pass the "Count" parameter, via JSON object.
        //        data: "{catalogid:'" + catalogid + "'}",
        //        contentType: "application/json; charset=utf-8",
        //        dataType: "json",
        //        success: BuildTable,
        //        error: function (xhr, status, error) {
        //            alert(xhr.statusText);
        //        }

        //    });
        //}
        //function BuildTable(msg) {
        //    var table = '<option  value="-1" >--Select Product--</option>';
        //    var jsonData = msg.d;
        //    for (var iCount = 0; iCount < jsonData.length; iCount++) {
        //        table += '<option value=' + jsonData[iCount].catalogname + '></option>';
        //    }
        //    $('#ddlproduct').html(table);
        //}

          


    </script>


</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">

    <div class="main-content">
         <div class="breadcrumbs">
            <ul>
              <li><a href="Default.aspx" title="">Master</a></li>
                <li><a href="#" title="">Kit Product</a></li>
              
            </ul>


        </div>
       
       <div class="heading-sec">
        <div class="row">
      <div class="col-md-4 column">
        <div class="heading-profile">
          <h2>Kit Product</h2>
           </div>
      </div></div></div>
        <!-- Top Bar Chart -->


        <!-- Panel Content -->

        <div class="panel-content ng-scope">
            <div id="main-content">
                <!-- BEGIN PAGE CONTAINER-->
                    <!-- BEGIN PAGE HEADER-->
                    <%--	<div class="row">
		<div class="col-md-12" >
                    
                            --%>   
                            
                    <!-- END PAGE HEADER-->
                    <!-- BEGIN PAGE CONTENT-->
                    <!-- BEGIN FORM-->
                    <!-- USER DETAILS -->
<%--            <div class="inbox-sec">
				<div class="row">
					
					<div class="col-sm-12">
						<div class="inbox-lists">
                
                
                    </div>
                
                </div>
                        </div>
                    </div>
                </div>--%>
                    <!-- END USER DETAILS -->


                    <!-- EVOUCHER DETAILS -->
                   <div class="inbox-sec">
				<div class="row">
					
					<div class="col-sm-12">
						<div class="inbox-lists">
                
                    <div class="row-fluid">
                       
                                <div class="inbox-action mainheading">
                                     <div id="errorDiv" runat="server"  ><asp:Label runat="server" ID="lblerror"></asp:Label></div>    <%--class="alert alert-success"--%>
                                    <h4><i class="fa fa-list"></i>Joining Package</h4>
                                </div>

                            <div class="mesages-lists">
								<div id="searchDir" class="stepsForm sf-theme-red">
                                    <div action="#" class="ng-pristine ng-valid"> 
                                        
                        
                                                                               
                                        <div class="row">
                                            <div class="col-xs-12 col-sm-12 col-md-6 col-lg-6">
                                                <div class="col-xs-12 col-sm-12 col-md-12 col-lg-12">
                                                    <label class="">Joining Package </label>
                                                    <div class="sf_columns">
                                                        <div class="input-prepend input-append span10">
                                                            <%--<select data-placeholder="-- Select --" class="span11" runat="server" tabindex="-1" id="sel1"  ></select>--%>
                                                            <asp:DropDownList CssClass="col-md-11" runat="server" TabIndex="-1" ID="ddlpackage" ></asp:DropDownList>
                                                        </div>
                                                    </div>
                                                </div>
                                            </div>
                                            <div class="col-xs-12 col-sm-12 col-md-6 col-lg-6">
                                                <div class="col-xs-12 col-sm-12 col-md-12 col-lg-12">
                                                    <label class="">Option</label>
                                                    <div class="sf_columns">
                                                        <div class="input-prepend input-append span10">
                                                            <asp:TextBox runat="server" ID="txtNoOfEpin" CssClass="span11"></asp:TextBox>
                                                            <%--<input type="text" class="span11" runat="server" id="txtNoOfEpin" onkeyup="return calAmount();" />--%>
                                                            <select role="combobox" id="cc">
                                                                <option value="a">a</option>
                                                            </select>
                                                        </div>
                                                    </div>
                                                </div>
                                            </div>

                                        </div>
                                        <div class="row">
                                            <div class="col-xs-12 col-sm-12 col-md-6 col-lg-6">
                                                <div class="col-xs-12 col-sm-12 col-md-12 col-lg-12">
                                                    <label class="">Product </label>
                                                    <div class="sf_columns">
                                                        <div class="input-prepend input-append span10">
                                                            <asp:DropDownList CssClass="col-md-11" runat="server" TabIndex="-1" ID="ddlproduct" ></asp:DropDownList>
                                                            <%--<select data-placeholder="-- Select --" class="span11" tabindex="-1" runat="server" id="ddlproduct"></select>--%>
                                                        </div>
                                                    </div>
                                                </div>
                                            </div>
                                            <div class="col-xs-12 col-sm-12 col-md-6 col-lg-6">
                                                <div class="col-xs-12 col-sm-12 col-md-12 col-lg-12">
                                                    <label class="">Quantity</label>
                                                    <div class="sf_columns">
                                                        <div class="input-prepend input-append span10">
                                                            <asp:TextBox runat="server" ID="txtquant" CssClass="span11" onkeypress="return allowOnlyNumber(event);"></asp:TextBox>
                                                            <%--<input type="text" class="span11" runat="server" id="txtquant"  />--%>
                                                        </div>
                                                    </div>
                                                </div>
                                            </div>
                                        </div>

                                                                                       
                                        <br clear="all"/>


                                         <div align="center" class="text-center textbuttondiv">
                                            <asp:Button runat="server" CssClass="btn btn-success" ID="btSubmit" OnClick="btSubmit_ServerClick" OnClientClick="return validate()" Text="Submit" style="width: auto;"/>
                                            <asp:Button runat="server" CssClass="btn btn-danger" ID="btCancel"  Text="Cancel" style="width: auto;" OnClick="btCancel_Click" />
                                            <%--<asp:Button class="btn btn-success" type="button" id="btSubmit" runat="server" onserverclick="btSubmit_ServerClick">Submit</asp:Button>
                                            <asp:Button class="btn btn-danger" runat="server" id="btCancel">Cancel</asp:Button>--%>
                                        </div>
                                    </div>
                                </div>
                            </div></div>
                            <!-- END SAMPLE FORM widget-->
                        </div>
                    </div>
                     </div>
                    </div>
                    <!-- END EVOUCHER DETAILS -->


                    <!-- PAYMENT DETAILS -->
                    <div class="inbox-sec">
				<div class="row">
					
					<div class="col-sm-12">
						<div class="inbox-lists">
                                <div class="inbox-action mainheading">
                                    <h4><i class="fa fa-money"></i>Product Lists</h4>

                                                    <span class="tools"><a href="#" onclick="tableToExcel('example', 'Munna' , 'TABLE HEADER ALL LIST')"
                                    class="icon-download-alt element" data-original-title="Download" data-toggle="tooltip"
                                    data-placement="top"></a><a href="javascript:;" class="icon-print element" data-original-title="Print"
                                        onclick="callPrint();" data-toggle="tooltip" data-placement="top"></a><a href="javascript:;"
                                            class="icon-chevron-down"></a>
                                    <!--<a href="javascript:;" class="icon-remove"></a>-->
                                </span>
                                </div>
                                <div class="mesages-lists">
								<div id="searchDir" class="stepsForm sf-theme-red">
                                    <div action="#" class="ng-pristine ng-valid">
                                        <div class="row">


                                          <div class="widget-body" id="printT">
                                       
                                <table class="table table-bordered table-hover" id="example"  style="width: 99%;margin-left: 6px;">
                                    <thead>
                                        <tr style="background-color: #F0F0F0">
                                            <th>
                                                #
                                            </th>
                                            <th>
                                                Joining Package
                                            </th>
                                            <th>
                                                Package
                                            </th>
                                            <th>
                                                Product
                                            </th>
                                             <th>
                                               Qty
                                            </th>
                                            <%--<th>
                                               Status
                                            </th>--%>
                                            <th>
                                               Option
                                            </th>
                                          
                                        </tr>
                                    </thead>
                                    <tbody id="repMsg">
                                    </tbody>
                                </table>
                            </div>

                                        </div>
                                        

                                       

                                    </div>
                                </div></div>
                            </div>

                        </div>
                        </div>
                    </div>
                    <!-- END PAYMENT DETAILS -->

                    <!-- END FORM-->
                    <!-- END PAGE CONTENT-->
               
                <!-- END PAGE CONTAINER-->
                <asp:HiddenField ID="hfKitCode" runat="server" />
            </div>

          </div>  

        </div>

      </div>
</asp:Content>

