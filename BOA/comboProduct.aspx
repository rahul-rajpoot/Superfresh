<%@ Page Title="" Language="C#" MasterPageFile="~/BOA/AdminMaster.master" AutoEventWireup="true" CodeFile="comboProduct.aspx.cs" Inherits="BOA_comboProduct" %>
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
            $('#43').addClass('active');
            $('#45').addClass('active1111');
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
            var k = $('#ctl00_ContentPlaceHolder1_ddlpackage').val();
            
            $.ajax({
                type: "POST",
                url: "getData.asmx/getComboProduct",
                data: "{kpid:'"+ k +"'}",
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
                        row += '<td>' + jsonData[iCount].CategoryName + '</td>';
                        row += '<td>' + jsonData[iCount].pName + '</td>';
                        row += '<td align="right">' + jsonData[iCount].mrp + '</td>';
                        row += '<td align="right">' + jsonData[iCount].dp + '</td>';
                        row += '<td>' + jsonData[iCount].min_qty + '</td>';
                        row += '<td><span class="' + jsonData[iCount].optionText + '">' + jsonData[iCount].optional + '</span></td>';
                        row += '<td><span class="' + jsonData[iCount].statusText + '">' + jsonData[iCount].orderstatus + '</span></td>';
                        row += '<td><a href="#!" onclick="return Edit(' + jsonData[iCount].categoryid + ');" style="text-decoration:none;"><i class="icon-pencil"></i><span class="hidden-phone"> Edit</span> </a><a  class="" href="#!" onclick="return deleteproduct(' + jsonData[iCount].categoryid + ');" style="text-decoration:none;"> | <i class=" icon-remove-sign"></i><span class="hidden-phone"> Delete</span></a>   </td>';                       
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
                data: "{kpid:'" + Kid + "'}",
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
            
            $("#<%=ddlpackage.ClientID%>").val(jsonData[0].CategoryName);
            $("#<%=ddlproduct.ClientID %>").val(jsonData[0].pName);
            $("#<%=txtquant.ClientID %>").val(jsonData[0].min_qty);
            $("#<%=txtDP.ClientID %>").val(jsonData[0].dp);
            $("#<%=txtBV.ClientID %>").val(jsonData[0].bv);
            $("#<%=lblCDP.ClientID %>").text(jsonData[0].netprofit);
            $("#<%=lblCMRP.ClientID %>").text(jsonData[0].NonTaxAmount);
            $("#<%=lblCBV.ClientID %>").text(jsonData[0].handling);

            $("#<%=lblPMRP.ClientID %>").text(jsonData[0].mrp);
            $("#<%=lblPDP.ClientID %>").text(jsonData[0].offered_price);
            $("#<%=lblPBV.ClientID %>").text(jsonData[0].handlingCost);

            $("#<%=ddlQty.ClientID%>").val(jsonData[0].max_qty);

            if (jsonData[0].orderstatus == "Active") {
                $("#<%=rd1.ClientID%>").attr('checked', '');
                $("#<%=rd2.ClientID%>").removeAttr('checked');
            }
            else 
                {
                    $("#<%=rd2.ClientID%>").attr('checked', '');
                    $("#<%=rd1.ClientID%>").removeAttr('checked');
            }
            if (jsonData[0].optional === "YES") {
                $("#<%=chB.ClientID%>").attr('checked', '');                
                
            }
            else {
                $("#<%=chB.ClientID%>").removeAttr('checked');
            }
            
            $("#<%=txtCond.ClientID %>").val(jsonData[0].pDesc);
            
            //$("#<%=ddlpackage.ClientID%>").attr('disabled', 'disabled');
            //$("#<%=ddlproduct.ClientID %>").attr('disabled', 'disabled');
            

    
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
              <li><a href="Default.aspx" title="">Product Manager</a></li>
                <li><a href="#" title="">Combo Product</a></li>
              
            </ul>


        </div>
       
       <div class="heading-sec">
        <div class="row">
      <div class="col-md-4 column">
        <div class="heading-profile">
          <h2>Combo Product</h2>
           </div>
      </div></div></div>

        <div class="panel-content ng-scope">
            <div id="main-content">
               
                   <div class="inbox-sec">
				<div class="row">
					
					<div class="col-sm-12">
						<div class="inbox-lists">
                
                    <div class="row-fluid">
                       
                                <div class="inbox-action mainheading">
                                     <div id="errorDiv" runat="server"  ><asp:Label runat="server" ID="lblerror"></asp:Label></div>    <%--class="alert alert-success"--%>
                                    <h4><i class="fa fa-list"></i>Combo Package</h4>
                                </div>

                            <div class="mesages-lists">
								<div id="searchDir" class="stepsForm sf-theme-red">
                                    <div action="#" class="ng-pristine ng-valid"> 
                                        
                        
                                                                               
                                        <div class="row">
                                            <div class="col-xs-12 col-sm-12 col-md-6 col-lg-6">
                                                <div class="col-xs-12 col-sm-12 col-md-12 col-lg-12">
                                                    <label class="">Combo Package </label>
                                                    <div class="sf_columns">
                                                        <div class="input-prepend input-append span10">
                                                            <asp:DropDownList CssClass="col-md-11" runat="server" TabIndex="-1" ID="ddlpackage" AutoPostBack="true" OnSelectedIndexChanged="ddlpackage_SelectedIndexChanged" ></asp:DropDownList>
                                                        </div>
                                                    </div>
                                                </div>
                                            </div>
                                            <div class="col-xs-12 col-sm-12 col-md-2 col-lg-2">
                                                <div class="col-xs-12 col-sm-12 col-md-12 col-lg-12">
                                                    <label class="">MRP </label>
                                                    <div class="sf_columns">
                                                        <div class="input-prepend input-append span10">
                                                            <asp:Label CssClass="form-control" runat="server"  ID="lblCMRP" ></asp:Label>
                                                        </div>
                                                    </div>
                                                </div>
                                            </div>
                                            <div class="col-xs-12 col-sm-12 col-md-2 col-lg-2">
                                                <div class="col-xs-12 col-sm-12 col-md-12 col-lg-12">
                                                    <label class="">DP </label>
                                                    <div class="sf_columns">
                                                        <div class="input-prepend input-append span10">
                                                            <asp:Label CssClass="form-control" runat="server"  ID="lblCDP" ></asp:Label>
                                                        </div>
                                                    </div>
                                                </div>
                                            </div>
                                            <div class="col-xs-12 col-sm-12 col-md-2 col-lg-2">
                                                <div class="col-xs-12 col-sm-12 col-md-12 col-lg-12">
                                                    <label class="">BV </label>
                                                    <div class="sf_columns">
                                                        <div class="input-prepend input-append span10">
                                                            <asp:Label CssClass="form-control" runat="server"  ID="lblCBV" ></asp:Label>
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
                                                            <asp:DropDownList CssClass="col-md-11" runat="server" TabIndex="-1" ID="ddlproduct" AutoPostBack="true" OnSelectedIndexChanged="ddlproduct_SelectedIndexChanged" ></asp:DropDownList>
                                                            <%--<select data-placeholder="-- Select --" class="span11" tabindex="-1" runat="server" id="ddlproduct"></select>--%>
                                                        </div>
                                                    </div>
                                                </div>
                                            </div>
                                            <div class="col-xs-12 col-sm-12 col-md-2 col-lg-2">
                                                <div class="col-xs-12 col-sm-12 col-md-12 col-lg-12">
                                                    <label class="text-danger"><strong>Quantity</strong></label>
                                                    <div class="sf_columns">
                                                        <div class="input-prepend input-append span10">
                                                            <asp:TextBox runat="server" ID="txtquant" CssClass="span11" onkeypress="return allowOnlyNumber(event);"></asp:TextBox>
                                                           
                                                        </div>
                                                    </div>
                                                </div>
                                            </div>
                                            <div class="col-xs-12 col-sm-12 col-md-2 col-lg-2">
                                                <div class="col-xs-12 col-sm-12 col-md-12 col-lg-12">
                                                    <label class="text-danger"><strong>DP in Combo</strong></label>
                                                    <div class="sf_columns">
                                                        <div class="input-prepend input-append span10">
                                                            <asp:TextBox runat="server" ID="txtDP" CssClass="span11" onkeypress="return allowOnlyNumber(event);"></asp:TextBox>
                                                           
                                                        </div>
                                                    </div>
                                                </div>
                                            </div>
                                            <div class="col-xs-12 col-sm-12 col-md-2 col-lg-2">
                                                <div class="col-xs-12 col-sm-12 col-md-12 col-lg-12">
                                                    <label class="text-danger"><strong>BV in Combo</strong></label>
                                                    <div class="sf_columns">
                                                        <div class="input-prepend input-append span10">
                                                            <asp:TextBox runat="server" ID="txtBV" CssClass="span11" onkeypress="return allowOnlyNumber(event);"></asp:TextBox>
                                                           
                                                        </div>
                                                    </div>
                                                </div>
                                            </div>
                                        </div>

                                        <div class="row">
                                              <div class="col-xs-12 col-sm-12 col-md-3 col-lg-3">
                                                <div class="col-xs-12 col-sm-12 col-md-12 col-lg-12">
                                                    <label class="">Product MRP </label>
                                                    <div class="sf_columns">
                                                        <div class="input-prepend input-append span10">
                                                            <asp:Label CssClass="form-control" runat="server" ID="lblPMRP" ></asp:Label>
                                                        </div>
                                                    </div>
                                                </div>
                                            </div>
                                              <div class="col-xs-12 col-sm-12 col-md-3 col-lg-3">
                                                <div class="col-xs-12 col-sm-12 col-md-12 col-lg-12">
                                                    <label class="">Product DP</label>
                                                    <div class="sf_columns">
                                                        <div class="input-prepend input-append span10">
                                                            <asp:Label CssClass="form-control" runat="server" ID="lblPDP" ></asp:Label>
                                                        </div>
                                                    </div>
                                                </div>
                                            </div>
                                             <div class="col-xs-12 col-sm-12 col-md-3 col-lg-3">
                                                <div class="col-xs-12 col-sm-12 col-md-12 col-lg-12">
                                                    <label class="">Product BV</label>
                                                    <div class="sf_columns">
                                                        <div class="input-prepend input-append span10">
                                                            <asp:Label CssClass="form-control" runat="server" ID="lblPBV" ></asp:Label>
                                                        </div>
                                                    </div>
                                                </div>
                                            </div>
                                             <div class="col-xs-12 col-sm-12 col-md-3 col-lg-3">
                                                <div class="col-xs-12 col-sm-12 col-md-12 col-lg-12">
                                                    <label class="">Status</label>
                                                    <div class="sf_columns">
                                                        <div class="input-prepend input-append span10">
                                                            <div class="col-xs-6 col-sm-6 col-md-6 col-lg-6">
                                                            <asp:RadioButton CssClass="radio" runat="server" ID="rd1" GroupName="g1" Text="Active" TextAlign="Right" ></asp:RadioButton>
                                                                </div>
                                                            <div class="col-xs-6 col-sm-6 col-md-6 col-lg-6">
                                                            <asp:RadioButton CssClass="radio" runat="server" ID="rd2" GroupName="g1" Text="Not Active" TextAlign="Right" ></asp:RadioButton>
                                                                </div>
                                                        </div>
                                                    </div>
                                                </div>
                                            </div>
                                         </div>       

                                        <div class="row" style="margin-top:20px">
                                            <div class="col-xs-12 col-sm-12 col-md-3 col-lg-3">
                                                <div class="col-xs-12 col-sm-12 col-md-12 col-lg-12">
                                                    <label class="">Optional Product </label>
                                                    <div class="sf_columns">
                                                        <div class="input-prepend input-append span10">
                                                            <asp:CheckBox id="chB" runat="server"></asp:CheckBox>
                                                        </div>
                                                    </div>
                                                </div>
                                            </div>
                                            <div class="col-xs-12 col-sm-12 col-md-6 col-lg-6">
                                                <div class="col-xs-12 col-sm-12 col-md-12 col-lg-12">
                                                    <label class="">Conditions </label>
                                                    <div class="sf_columns">
                                                        <div class="input-prepend input-append span10">
                                                            <asp:TextBox id="txtCond" runat="server" CssClass="form-control"></asp:TextBox>
                                                        </div>
                                                    </div>
                                                </div>
                                            </div>
                                            <div class="col-xs-12 col-sm-12 col-md-3 col-lg-3">
                                                <div class="col-xs-12 col-sm-12 col-md-12 col-lg-12">
                                                    <label class="">Total Items in Option </label>
                                                    <div class="sf_columns">
                                                        <div class="input-prepend input-append span10">
                                                            <asp:DropDownList ID="ddlQty" runat="server" CssClass="form-cotrol">
                                                                <asp:ListItem Text="Select" Value="0" Selected="True"></asp:ListItem> 
                                                                <asp:ListItem Text="1" Value="1"></asp:ListItem> 
                                                                <asp:ListItem Text="2" Value="2"></asp:ListItem> 
                                                                <asp:ListItem Text="3" Value="3"></asp:ListItem> 
                                                                <asp:ListItem Text="4" Value="4"></asp:ListItem> 
                                                                <asp:ListItem Text="5" Value="5"></asp:ListItem> 
                                                                <asp:ListItem Text="6" Value="6"></asp:ListItem> 
                                                                <asp:ListItem Text="7" Value="7"></asp:ListItem> 
                                                                <asp:ListItem Text="8" Value="8"></asp:ListItem> 
                                                                <asp:ListItem Text="9" Value="9"></asp:ListItem> 
                                                                <asp:ListItem Text="10" Value="10"></asp:ListItem> 
                                                                <asp:ListItem Text="11" Value="11"></asp:ListItem> 
                                                                <asp:ListItem Text="12" Value="12"></asp:ListItem> 
                                                                <asp:ListItem Text="13" Value="13"></asp:ListItem>
                                                                <asp:ListItem Text="14" Value="14"></asp:ListItem>
                                                                <asp:ListItem Text="15" Value="15"></asp:ListItem>
                                                            </asp:DropDownList>
                                                        </div>
                                                    </div>
                                                </div>
                                            </div>

                                        </div>
                                        <br clear="all"/>

                                         <div align="center" class="text-center textbuttondiv">
                                            <asp:Button runat="server" CssClass="btn btn-success" ID="btSubmit" OnClick="btSubmit_ServerClick" OnClientClick="return validate()" Text="Submit" style="width: auto;"/>
                                            <asp:Button runat="server" CssClass="btn btn-danger" ID="btCancel"  Text="Cancel" style="width: auto;" OnClick="btCancel_Click" />                                            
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
                                                Combo Package
                                            </th>
                                            <th>
                                                Product
                                            </th>
                                            <th>
                                                MRP
                                            </th>
                                            <th>
                                                DP in Combo
                                            </th>
                                            <th>
                                                Quantity
                                            </th>
                                            <th>
                                               Optional
                                            </th>
                                             <th>
                                               Status
                                            </th>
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

     
</asp:Content>
