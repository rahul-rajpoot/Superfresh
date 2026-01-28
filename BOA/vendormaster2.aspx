<%@ Page Title="" Language="C#" MasterPageFile="~/BOA/adminDynamic.master" AutoEventWireup="true"
    CodeFile="vendormaster2.aspx.cs" Inherits="BOA_vendormaster2" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="Server">
 
    <%--   <script type="text/javascript" src="../jquery-3.2.1.js"></script>--%>
   <link href="http://ajax.googleapis.com/ajax/libs/jqueryui/1.8.1/themes/base/jquery-ui.css"
        rel="stylesheet" type="text/css" />
   <%-- <script type="text/javascript" src="http://ajax.googleapis.com/ajax/libs/jquery/1.4.2/jquery.min.js"></script>--%>
    <script type="text/javascript" src="http://ajax.googleapis.com/ajax/libs/jqueryui/1.8.1/jquery-ui.min.js"></script>

    <script type="text/javascript">
        $(document).ready(function () {
            SearchText();
            getvender();
            unittypedropdown();
            //getShipping();
        });

        function vcostfun() {
            debugger;
            var vcost1 = $("#<%= txtvendorcost.ClientID %>").val();
            $("#totprice").val(vcost1);
            var shopchr = $("#<%= txthandlingcharge.ClientID %>").val();
            if (shopchr != 0)
            {
                var a = '0';
                $("#<%=txthandlingcharge.ClientID%>").val(a);
                $("#lblshipcharge").val(a);

            }
            var commi = $("#<%= txtcommission.ClientID %>").val();
            if(commi !=0)
            {
                var a = '0';
                $("#<%=txtcommission.ClientID%>").val(a);
                $("#lblcomission").val(a);
            } txtvendorcost

           // getShipping();
        }

        function savedata() {
            debugger;
            var remark1 = document.getElementById('txtrem').value;
            var unit1 = document.getElementById('ddunit').value;
            // var unit = $('option:selected').attr("ddunit")
            var vprice1 = document.getElementById('totprice').value;
            var vcost1 = $("#<%= txtvendorcost.ClientID %>").val();
            var pname1 = document.getElementById('txtproductname').value;
            var vendor1 = document.getElementById('ddvendor').value;
            // var vendor = $('option:selected').attr("ddvendor")
            var comison1 = document.getElementById('lblcomission').value;
            var shop1 = document.getElementById('lblshipcharge').value;

            if (vendor1 == 0) {
                alert('please select  vendor.!! ');
                return false;
            }
            if (pname1 == "") {
                alert('please select  product name . ');
                return false;
            }
            if (vcost1 == "") {
                alert('please select vcost  . '); return false;
            }
            if (unit1 == 0) {
                alert('please select  unit type . '); return false;
            }
            if (remark1 == "") {
                alert('please fill  remark . '); return false;
            }

            if (comison1 == "") {
                comison1 = 0;
            }
            if (shop1 == "") {
                shop1 = 0;
            }


            $.ajax({
                type: "POST",
                url: "vendormaster2.aspx/insertdata",
                data: "{vcost:'" + vcost1 + "',shipchrge:'" + shop1 + "',remark:'" + remark1 + "' ,panme:'" + pname1 + "',unit:'" + unit1 + "',vprice:'" + vprice1 + "',vendor:'" + vendor1 + "',comison:'" + comison1 + "'}",
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                success: successfullsavedata,
                error: function (xhr, status, error) {
                }
            });
        }


        function successfullsavedata(result) {
            debugger;
            var jsondata = result.d;
            if (jsondata > 0) {
                alert('successfully inserted');
            }
            else {
                alert(' This product is already purchased from this Vendor,you can related values');
            }
        }




        function SearchText() {
            debugger;
            var u = document.getElementById('txtproductname').value;
            $(".autosuggest").autocomplete({
                source: function (request, response) {
                    $.ajax({
                        type: "POST",
                        contentType: "application/json; charset=utf-8",
                        url: "vendormaster2.aspx/GetAutoCompleteData2",
                        data: "{'username':'" + document.getElementById('txtproductname').value + "'}",
                        dataType: "json",
                        success: function (data) {
                            response(data.d);
                        },
                        error: function (result) {
                            alert("Error");
                        }
                    });
                }
            });
        }



        function getvender() {

            $.ajax({
                type: "POST",
                url: "vendormaster2.aspx/bindvendor",
                data: "{}",
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                success: BuildvendorDropDownList,
                error: function (xhr, status, error) {
                }
            });
        }
        function BuildvendorDropDownList(result) {

            var JoinCtr = 0;
            var RechargeCtr = 0;
            var table = '<option  value="0" >  Select vendor  </option>';
            var jsonData = result.d;
            for (var iCount = 0; iCount < jsonData.length; iCount++) {
                table += '<option value=' + jsonData[iCount].vid + '>' + jsonData[iCount].vname + '</option>';
            }
            $('#ddvendor').html(table);

        }

        function getcommision() {

            var commmision = $("#<%= txtcommission.ClientID%>").val();
       var vcost = $("#<%= txtvendorcost.ClientID %>").val();

       $.ajax({
           type: "POST",
           url: "vendormaster2.aspx/bindcommision",
           data: "{commission:'" + commmision + "',vcost:'" + vcost + "'}",
           contentType: "application/json; charset=utf-8",
           dataType: "json",
           success: Buildcommission,
           error: function (xhr, status, error) {
           }
       });
   }
   function Buildcommission(result) {

       var jsonData = result.d;
       if (jsonData > 0) {
           $("#lblcomission").val(jsonData);
       }
       else
       {
           $("#lblcomission").val('0');
       }
   }

   function getShipping() {
       debugger;
       // var shipchrge = document.getElementById('txthandlingcharge').value;

       var shipchrge = $("#<%=txthandlingcharge.ClientID%>").val();
            var vcost = $("#<%= txtvendorcost.ClientID %>").val();
            if (shipchrge == "") {
                shipchrge = 0;
            }

         
            $.ajax({
                type: "POST",
                url: "vendormaster2.aspx/bindshipping",
                data: "{vcost:'" + vcost + "',shipchrge:'" + shipchrge + "' }",
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                success: BuilShipping,
                error: function (xhr, status, error) {
                }
            });
        }
        function BuilShipping(result) {


            var jsonData = result.d;
            if (jsonData > 0) { $('#lblshipcharge').val(jsonData); }
            else {
                $('#lblshipcharge').val('0');
            }
            getvenderprice();

        }


        function getvenderprice() {


            var shipchrge = $("#<%= txthandlingcharge.ClientID%>").val();
            var vcost = $("#<%=txtvendorcost.ClientID %>").val();

            $.ajax({
                type: "POST",
                url: "vendormaster2.aspx/vprice",
                data: "{shipcharge:'" + shipchrge + "',vcost:'" + vcost + "'}",
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                success: Buildvenderprice,
                error: function (xhr, status, error) {
                }
            });
        }
        function Buildvenderprice(result) {


            var jsonData = result.d;
            if (jsonData > 0) {
                $('#totprice').val(jsonData);
                           
             
              
            }


        }



        function unittypedropdown() {


            $.ajax({
                type: "POST",
                url: "vendormaster2.aspx/unittype",
                data: "{}",
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                success: Buildunitype,
                error: function (xhr, status, error) {
                }
            });
        }


        function Buildunitype(result) {

            var jsonData = result.d;
            var table1 = "";
            var JoinCtr = 0;
            var RechargeCtr = 0;
            var table1 = '<option  value="0" >  Select unit type  </option>';
            for (var iCount = 0; iCount < jsonData.length; iCount++) {
                table1 += '<option value=' + jsonData[iCount].uid + '>' + jsonData[iCount].u_code + '</option>';

                $('#ddunit').html(table1);
            }
            if (jsonData = "") {

            }

        }
    </script>
 </asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="Server">
    <div id="main-content">
        <!-- BEGIN PAGE CONTAINER-->
        <div class="container-fluid">
            <!-- BEGIN PAGE HEADER-->
            <div class="row-fluid">
                <div class="span12">

                    <!-- END THEME CUSTOMIZER-->
                    <h3 class="page-title">Member Search <small></small>
                    </h3>
                    <ul class="breadcrumb">
                        <li><a href="Default.aspx"><i class="icon-home"></i></a><span class="divider">&nbsp;</span>
                        </li>
                        <li><a href="list_voucher.aspx">Member Search</a><span class="divider-last">&nbsp;</span>
                        </li>
                    </ul>
                </div>
            </div>
            <!-- END PAGE HEADER-->
            <!-- BEGIN PAGE CONTENT-->
            <!-- BEGIN FORM-->
            <%-- <form action="#"   class="form-horizontal">--%>
            <div class="form-horizontal">
                <!-- EVOUCHER DETAILS -->
                <div class="row-fluid">
                    <div class="span12">
                        <div class="widget">
                            <div class="widget-title">
                                <h4>
                                    <i class="icon-credit-card"></i>Search Member</h4>
                                <span class="tools"><a href="javascript:;" class="icon-chevron-down"></a></span>
                            </div>
                            <div id="errorDiv">
                            </div>
                            <div class="widget-body">



                                <div class="span6">
                                    <div class="control-group">
                                        <label class="control-label">
                                            Vendor:<span style="color: Red;">*</span>
                                        </label>
                                        <div class="controls">

                                            <select id="ddvendor" class="span6" tabindex="-1"></select>


                                        </div>
                                    </div>
                                </div>
                                <div class="span6">
                                    <div class="control-group">
                                        <label class="control-label">
                                            Product:<span style="color: Red;">*</span>
                                        </label>
                                        <div class="controls">
                                            <%--  <input type="text" id="txtproductname"  tabindex="-1" class="autosuggest span10  classic-search" autofocus="true"                                           onkeyup="SearchText();" placeholder="Type Product Name" />--%>
                                            <input type="text" id="txtproductname" class="autosuggest span6  classic-search  "
                                                autofocus="true" placeholder="Type Product Name" />


                                        </div>
                                    </div>
                                </div>



                            </div>

                            <div class="widget-body">
                                <div class="span6">
                                    <div class="control-group">
                                        <label class="control-label">
                                            V.Cost(Rs.):<span style="color: Red;">*</span></label>
                                        <div class="controls input-icon">
                                            <input type="text" id="txtvendorcost" runat="server" class="span6" tabindex="-1"
                                                onkeyup="vcostfun();" />
                                        </div>
                                    </div>
                                </div>
                                <div class="span6">
                                    <div class="control-group">
                                        <label class="control-label">
                                            Commission :</label>
                                        <div class="controls input-icon">
                                            <input type="text" id="txtcommission" runat="server" value="0 " class="span3" tabindex="-1"
                                                placeholder="%"
                                                onkeyup="getcommision();" />%
                                            Rs.<input type="text" id="lblcomission" class="span3" style="font-size: xx-small;"
                                                disabled="disabled" />

                                        </div>
                                    </div>
                                </div>
                            </div>

                            <div class="widget-body">
                                <div class="span6">
                                    <div class="control-group">
                                        <label class="control-label">
                                            Shipping/Other Charges :</label>
                                        <div class="controls input-icon">

                                            <input type="text" id="txthandlingcharge" runat="server" class="span3" value="0 "
                                                placeholder="%" onkeyup="getShipping();" />%

                                            Rs.<input type="text" id="lblshipcharge" class="span3" style="font-size: xx-small;"
                                                disabled="disabled" />


                                        </div>
                                    </div>
                                </div>
                                <div class="span6">
                                    <div class="control-group">
                                        <label class="control-label">
                                            Vendor Price(Rs.):
                                                        <br />
                                            (Exclusive TAX)<span style="color: Red">*</span></label>
                                        <div class="controls input-icon">


                                            <input type="text" id="totprice" class="span6" tabindex="-1" disabled="disabled"></input>



                                        </div>
                                    </div>
                                </div>
                            </div>

                            <div class="widget-body">
                                <div class="span6">
                                    <div class="control-group">
                                        <label class="control-label">
                                            Unit Type:<span style="color: Red;">*</span></label>
                                        <div class="controls input-icon">

                                            <select id="ddunit" class="span6" tabindex="-1"></select>

                                        </div>
                                    </div>
                                </div>
                                <div class="span6">
                                    <div class="control-group">
                                        <label class="control-label">
                                            Remark :<span style="color: Red;">*</span></label>
                                        <div class="controls input-icon">
                                            <textarea name="txtrem" rows="2" cols="20" id="txtrem" onpaste="return false" style="font-size: 15px;
                                                width: 170px;"></textarea>

                                            <%-- <input type="text" id="txtrem" class="span6" runat="server" />--%>
                                        </div>

                                    </div>
                                </div>

                                <div>
                                    <input type="button" name="btnAdd" id="btnAdd" class="button" value="Add"
                                        style="margin-left: 400px"
                                        onclick="savedata();" />
                                </div>


                            </div>

                        </div>
                    </div>
                </div>
            </div>
             </div>
            </div>
</asp:Content>

