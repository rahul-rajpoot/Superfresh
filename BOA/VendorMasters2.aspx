<%@ Page Title="" Language="C#" MasterPageFile="~/BOA/AdminMaster.master" AutoEventWireup="true" CodeFile="vendormasters2.aspx.cs" Inherits="BOA_vendormasters2" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="Server">
    <script type="text/javascript">
        $(document).ready(function () {

            getvender();
            unittypedropdown();
            //getShipping();
            SearchText();
        });

        function vcostfun() {
            debugger;
            var vcost1 = $("#<%= txtvendorcost.ClientID %>").val();
            $("#totprice").val(vcost1);
            var shopchr = $("#<%= txthandlingcharge.ClientID %>").val();
            if (shopchr != 0) {
                var a = '0';
                $("#<%=txthandlingcharge.ClientID%>").val(a);
                $("#lblshipcharge").val(a);

            }
            var commi = $("#<%= txtcommission.ClientID %>").val();
            if (commi != 0) {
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
                url: "vendormasters2.aspx/insertdata",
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
            
            var u = document.getElementById('txtproductname').value;
            $(".autosuggest").autocomplete({
                source: function (request, response) {
                    $.ajax({
                        type: "POST",
                        contentType: "application/json; charset=utf-8",
                        url: "vendormasters2.aspx/GetAutoCompleteData2",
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
            debugger;
            $.ajax({
                type: "POST",
                url: "vendormasters2.aspx/bindvendor",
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
                url: "vendormasters2.aspx/bindcommision",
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
            else {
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
                url: "vendormasters2.aspx/bindshipping",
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
                url: "vendormasters2.aspx/vprice",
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
                url: "vendormasters2.aspx/unittype",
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
    <div class="main-content">
        <div class="breadcrumbs">
            <ul>
                <li><a href="Default.aspx" title="">Home</a></li>
                <li><a href="#" title="">Product Manager</a></li>
            </ul>
        </div>
        <div class="heading-sec">
            <div class="row">
                <div class="col-md-4 column">
                    <div class="heading-profile">
                        <h2>Vendor Product</h2>
                        <span>Vendor Product</span>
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
        <!-- Top Bar Chart -->

        <!-- Panel Content -->
      
                        <div class="inbox-sec">
                            <div class="row">

                                <div class="col-sm-12">
                                    <div class="inbox-lists">
                                        <div class="inbox-action mainheading">
       
                                        <h4>
                                            <i class="fa fa-search-plus"></i> Details</h4>
                                    </div>
                                    <div id="errorDiv">
                                    </div>


                            <div class="mesages-lists">
									<div id="searchDir" class="stepsForm sf-theme-red">
									<div class=" ng-pristine ng-valid" action="#">

                                    <div class="row">
                                            <div class="col-sm-6">
                                                <label>
                                                    Vendor:<span style="color: Red;">*</span>
                                                </label>
                                                <div class="sf_columns">

                                                    <select id="ddvendor" class="span6" tabindex="-1"></select>
                                                </div>
                                            </div>
                                      
                                            <div class="col-sm-6">
                                                <label>
                                                    Product:<span style="color: Red;">*</span>
                                                </label>
                                                <div class="sf_columns">
                                                    <%--  <input type="text" id="txtproductname"  tabindex="-1" class="autosuggest span10  classic-search" autofocus="true"                                           onkeyup="SearchText();" placeholder="Type Product Name" />--%>
                                                    <input type="text" id="txtproductname" class="autosuggest span6  classic-search  "
                                                        autofocus="true" placeholder="Type Product Name" />
                                                </div>
                                            </div>
                                      
                                            <div class="col-sm-6">
                                                <label>
                                                    V.Cost(Rs.):<span style="color: Red;">*</span></label>
                                                <div class="sf_columns input-icon">
                                                    <input type="text" id="txtvendorcost" runat="server" class="span6" tabindex="-1"
                                                        onkeyup="vcostfun();" />
                                                </div>
                                            </div>
                                      
                                            <div class="col-sm-6">
                                                <label>
                                                    Commission</label>
                                                <div class="sf_columns input-icon">
                                                    <input type="text" id="txtcommission" runat="server" value="0 " class="mobile-phone40" tabindex="-1"
                                                        placeholder="%"
                                                        onkeyup="getcommision();" /><label class="mobile-phone110-left"> % </label><label class="mobile-phone110-right"> Rs. </label>
                                           <input type="text" id="lblcomission" class="mobile-phone40" style="font-size: xx-small;"
                                                disabled="disabled" />
                                                </div>
                                            </div>
                                
                                            <div class="col-sm-6">
                                                <label>
                                                    Shipping/Other Charges</label>
                                                <div class="sf_columns input-icon">

                                                    <input type="text" id="txthandlingcharge" runat="server" class="mobile-phone40" value="0 "
                                                        placeholder="%" onkeyup="getShipping();" /><label class="mobile-phone110-left">%</label> 

                                            <label class="mobile-phone110-right">Rs.</label><input type="text" id="lblshipcharge" class="mobile-phone40" 
                                                disabled="disabled" />
                                                </div>
                                            </div>
                                  
                                            <div class="col-sm-6">
                                                <label>
                                                    Vendor Price(Rs.) <small> (Exclusive TAX)</small> <span style="color: Red">*</span></label>
                                                <div class="sf_columns input-icon">

                                                    <input type="text" id="totprice" class="span6" tabindex="-1" disabled="disabled"></input>
                                                </div>
                                            </div>
                                   

                           
                                            <div class="col-sm-6">
                                                <label>
                                                    Unit Type:<span style="color: Red;">*</span></label>
                                                <div class="sf_columns input-icon">

                                                    <select id="ddunit" class="span6" tabindex="-1"></select>
                                                </div>
                                            </div>
                                 
                                            <div class="col-sm-6">
                                                <label>
                                                    Remark<span style="color: Red;">*</span></label>
                                                <div class="sf_columns input-icon">
                                                    <textarea name="txtrem" rows="2" cols="20" id="txtrem" onpaste="return false"></textarea>

                                                    <%-- <input type="text" id="txtrem" class="span6" runat="server" />--%>
                                                </div>
                                            </div>
                                       

                                        <div class="col-sm-12 text-center">
                                            <input type="button" name="btnAdd" id="btnAdd" class="danger-d-w btn sky-skin" value="Add"
                                               
                                                onclick="savedata();" />
                                        </div>
                                    </div>
                                        </div>
                                        </div>
                                </div>
                                </div>
                            </div>
                        </div>
                    </div> </div>
               
               
</asp:Content>
