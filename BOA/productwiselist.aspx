<%@ Page Title="" Language="C#" MasterPageFile="~/BOA/adminDynamic.master" AutoEventWireup="true" CodeFile="productwiselist.aspx.cs" Inherits="BOA_productwiselist" %>


<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="Server">
    <link rel="stylesheet" type="text/css" href="../assets/uniform/css/uniform.default.css" />
    <script src="../assets/bootstrap-inputmask/bootstrap-inputmask.min.js" type="text/javascript"></script>
    <link href="http://ajax.googleapis.com/ajax/libs/jqueryui/1.8.1/themes/base/jquery-ui.css" rel="stylesheet" type="text/css" />
    <script type="text/javascript" src="http://ajax.googleapis.com/ajax/libs/jqueryui/1.8.1/jquery-ui.min.js"></script>
    <!--- PAGE SPECIFIC SCRIPTS ENDS -->
    <script type="text/javascript">

        jQuery(document).ready(function () {
          Searchuser();
          getMonth('0');
          getYearMonth('0');
        
          

        });

        // 
        function getMonth(year) {
        $.ajax({
            type: "POST",
            url: "../BOA/getData.asmx/getCutoffMonth",
            //Pass the "Count" parameter, via JSON object.
            data: "{YearMonthType:'Month',YearString:'" + year + "'}",
            contentType: "application/json; charset=utf-8",
            dataType: "json",
            success: BuildTableMonth,
            error: function (xhr, status, error) {
                alert(xhr.statusText);
            }
        });
        }
        function BuildTableMonth(msg) {

            var JoinCtr = 0;
            var RechargeCtr = 0;
            var table = '<option  value="0" >--To Cutoff-Month--</option>';

            var jsonData = msg.d;
            for (var iCount = 0; iCount < jsonData.length; iCount++) {
                table += '<option value=' + jsonData[iCount].MonthID + '>' + jsonData[iCount].Year + '</option>';

            }
            maxpayid = parseInt(jsonData.length) + 1
            table += '<option value=' + maxpayid + '>Current Month</option>';

            $("#<%=ddmonth.ClientID%>").html(table);

             $("#<%=ddmonth.ClientID%>").val(maxpayid);
        }
        function getYearMonth(yy) {
            $.ajax({
                type: "POST",
                url: "../BOA/getData.asmx/getCutoffMonth",
                //Pass the "Count" parameter, via JSON object.
                data: "{YearMonthType:'Month',YearString:'" + yy + "'}",
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                success: BuildTable,
                error: function (xhr, status, error) {
                    alert(xhr.statusText);
                }
            });
        }
        function BuildTable(msg) {
            var JoinCtr = 0;
            var RechargeCtr = 0;
            var table = '<option  value="0" >--From Cutoff-Month--</option>';
            var jsonData = msg.d;
            for (var iCount = 0; iCount < jsonData.length; iCount++) {
                table += '<option value=' + jsonData[iCount].MonthID + '>' + jsonData[iCount].Year + '</option>';
            }
            maxpayid = parseInt(jsonData.length) + 1
            table += '<option value=' + maxpayid + '>Current Month</option>';
            $("#<%=ddYear.ClientID%>").html(table);
            $("#<%=ddYear.ClientID%>").val(maxpayid);

            var fromid = $("#<%=ddYear.ClientID%>").val();
            var toid = $("#<%=ddmonth.ClientID%>").val();


            getPendingdispatch('', fromid, toid);

        }
        function getPendingdispatch(state, fromid, toid) {

            $.ajax({
                type: "POST",
                url: "../BOA/getData.asmx/GetProductwiselist",
                data: "{state:'" + state + "',fromid:'" + fromid + "',toid:'" + toid + "' }",
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                success: BindActivetionRequest,
                error: function (xhr, status, error) {

                }
            });
        }
        function BindActivetionRequest(msg) {

            var table = '';
            var jsonData = msg.d;
            $('#abcd').dataTable().fnDestroy();
            for (var iCount = 0; iCount < jsonData.length; iCount++) {
                
                var row = '<tr>';
                row += '<td>' + (iCount + 1) + '</td>';
                row += '<td class="hidden-phone">' + jsonData[iCount].CashBack + '</td>';
                row += '<td class="hidden-phone">' + jsonData[iCount].changestatus + '</td>';
                row += '<td class="hidden-phone">' + jsonData[iCount].Username + '</td>';
                row += '<td> ' + jsonData[iCount].gp2 + '</td>';

                row += '</tr>';
                table += row;

            }
            $('#repMsg').html(table);
            $('#progressdiv').html("");
            $('#abcd').dataTable().val(table);
        }


        function Reset() {

        }


        function Searchuser() {
            $(".autosuggest1").autocomplete({
                source: function (request, response) {
                    $.ajax({
                        type: "POST",
                        contentType: "application/json; charset=utf-8",
                        url: "getdata.asmx/GetAutoCompleteproduct",
                        data: "{'username':'" + $("#ctl00_ContentPlaceHolder1_txtusername").val() + "'}",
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









        function FilterListProductOrder() {



            var YearValue = $("#<%=ddYear.ClientID%>").val();
             var MonthValue = $("#<%=ddmonth.ClientID%>").val();
             if (YearValue == '0') {

                 $('html, body').animate({ scrollTop: 0 }, '0.2');
                 $('#errorDiv').show();
                 $('#errorDiv').removeClass().addClass('alert alert-error');
                 $('#errorDiv').html("<button data-dismiss='alert' class='close'>×</button> <strong>Error , </strong>Please select From Cutoff-Month !!");
                 return;
             }

             if (MonthValue == '0') {

                 $('html, body').animate({ scrollTop: 0 }, '0.2');
                 $('#errorDiv').show();
                 $('#errorDiv').removeClass().addClass('alert alert-error');
                 $('#errorDiv').html("<button data-dismiss='alert' class='close'>×</button> <strong>Error , </strong>Please select To Cutoff-Month !!");
                 return;
             }
             if (parseInt(MonthValue) < parseInt(YearValue)) {
                 $('html, body').animate({ scrollTop: 0 }, '0.2');
                 $('#errorDiv').show();
                 $('#errorDiv').removeClass().addClass('alert alert-error');
                 $('#errorDiv').html("<button data-dismiss='alert' class='close'>×</button> <strong>Error , </strong>From Cutoff-Month Will be Less or Equal Than To Cutoff-Month ");
                 return;

             }
             if ((parseInt(MonthValue) - parseInt(YearValue)) >= 6) {
                 $('html, body').animate({ scrollTop: 0 }, '0.2');
                 $('#errorDiv').show();
                 $('#errorDiv').removeClass().addClass('alert alert-error');
                 $('#errorDiv').html("<button data-dismiss='alert' class='close'>×</button> <strong>Error , </strong> Cutoff-Month Difference Will Be Less Than 6 !!");
                 return;

             }




             var fromid = $("#<%=ddYear.ClientID%>").val();
            var toid = $("#<%=ddmonth.ClientID%>").val();
             var state = $("#ctl00_ContentPlaceHolder1_txtusername").val();

             var username = '';

             $('#progressdiv').html('<img src="../img/progress_loadings.GIF" />');
             setTimeout(function FilterListProductOrder() { getPendingdispatch(state, fromid, toid) }, 100);
         }
        function callPrint() {
            w = window.open("printwelcome.htm?name=Team List", "", "location=0,status=1,scrollbars=1,width=1000,height=650");
            w.moveTo(0, 0);
        }

        function checkQD() {
            checkqd = $("input[type='checkbox'].messageCheckbox1:checked").val() ? 1 : 0;




        }

        function checkQDirector() {
            var desig = $('#ctl00_ContentPlaceHolder1_Select2').val();
            if (desig >= 7) {
                $('#spdirector').show();
                $('#chkspan').show();
                checkqd = 0;


            }
            else {
                checkqd = 0;

                $('#spdirector').hide();
                $('#chkspan').hide();
                $('#uniform-Checkbox1').removeClass("focus");
                $("#Checkbox1").parent("span").removeClass();
                $("#Checkbox1").removeAttr('checked')
                $('#uniform-ctl00_ContentPlaceHolder1_radio1').removeClass("focus");
                $("#ctl00_ContentPlaceHolder1_radio1").parent("span").removeClass();
                $("#ctl00_ContentPlaceHolder1_radio1").removeAttr('checked')
            }

        }
    </script>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="Server">
    <!-- start:breadcrumb -->
    <div id="main-content">
        <!-- BEGIN PAGE CONTAINER-->
        <div class="container-fluid">
            <!-- BEGIN PAGE HEADER-->
            <div class="row-fluid">
                <div class="span12">
                    <h3 class="page-title">
                        Product Wise List<small>View your Product Wise List.</small>
                    </h3>
                    <ul class="breadcrumb">
                        <li><a href="Default.aspx"><i class="icon-home"></i></a><span class="divider">&nbsp;</span><a href="javascript:;">Daily Reports </a><span class="divider">&nbsp;</span><a href="ProductWiselist.aspx">Product Wise List</a><span class="divider-last">&nbsp;</span></li>
                        <li class="pull-right search-wrap">
                            <form class="hidden-phone" action="MemberSearch.aspx" method="get">
                            <div class="search-input-area">
                                <input id="Quick_member_Serch" class="search-query" type="text" placeholder="Quick Customer Search">
                                <i class="icon-search" id="btn_QuickMemberSearch"></i>
                            </div>
                            </form>
                        </li>
                    </ul>
                    <!-- END PAGE TITLE & BREADCRUMB-->
                </div>
            </div>
            <div id="errorDiv">
            </div>
            <!-- end:breadcrumb -->
            <div class="row-fluid">
                <div class="col-lg-12">
                   <div class="col-lg-3" style="font-size: 11px ; ">
                        <div class="widget">
                            <div class="widget-title">
                                <h4>
                                    <i class="icon-search"></i>Filter
                                </h4>
                                <span class="tools"><a href="javascript:;" class="icon-chevron-down"></a>
                                    <!--<a href="javascript:;" class="icon-remove"></a>-->
                                </span>
                            </div>
                            <div class="widget-body">
                               
                                   
                                    <div class="form-group span3">
                                        <select data-placeholder="-- From Cutoff Month  --" id="ddYear" class="form-control input-sm m-bot15 span11" runat="server">
                                        </select>
                                    </div>
                                    <div class="form-group span3">
                                        <select data-placeholder="--To Cutoff Month --" id="ddmonth" class="form-control input-sm m-bot15 span11" runat="server">
                                        </select>
                                    </div>
                                    <div class="form-group span2">
                                        <input type="text" id="txtusername" class="autosuggest1 span11  classic-search" placeholder="Enter Product Name" runat="server" />
                                        <span id="span_id_fname" class="input-warning "><i id="progressicon_text"></i></span>
                                    </div>
                                    <div class="form-group span2" style="display: none;">
                                        <input class="form-control m-bot15 span10" type="text" id="txtorderno" runat="server" placeholder="Order No." />
                                    </div>
                                    <div class="form-group span4">
                                        <button type="button" class="btn btn-success  " data-original-title="" title="" onclick="return FilterListProductOrder();">
                                            <i class="icon-search"></i> Apply Filter</button>
                                          <button type="button" class="btn btn-danger  " data-original-title="" title="" onclick="return reset();">
                                       <i class="icon-refresh"></i> Reset</button>
                                        
                                    </div>
                                <div class="form-group span3">
                                            <div id="progressdiv" class="span12">
                                            </div>
                                        </div>
                                    <div class=" span12" id="uh">
                                        <div class=" span12" id="Div1">
                                        </div>
                                    </div>
                               <br clear="all" />
                            </div>
                        </div>
                    </div>
                    <div class="col-lg-9" style="font-size: 11px;">
                        <div class="row-fluid">
                            <div class="span12">
                                <div class="widget">
                                    <div class="widget-title">
                                        <h4>
                                            <i class="icon-list-ol"></i>Product Wise List
                                        </h4>
                                        <span class="tools"><a href="javascript:;" onclick="tableToExcel('abcd', 'Product Wise List' , 'Product Wise List')" class="icon-download-alt element" data-original-title="Download" data-toggle="tooltip" data-placement="top"></a><a href="javascript:;" class="icon-print element" data-original-title="Print" onclick="callPrint();" data-toggle="tooltip" data-placement="top"></a><a href="javascript:;" class="icon-chevron-down"></a>
                                            <!--<a href="javascript:;" class="icon-remove"></a>-->
                                        </span>
                                    </div>
                                    <div class="widget-body" id="printT" style="overflow-x: scroll; overflow-y: hidden; min-height: 340px;">
                                        <table class="table table-bordered table-hover" id="abcd">
                                            <thead>
                                                <tr style="background-color: #F0F0F0">
                                                    <th>
                                                        #
                                                    </th>
                                                    <th>
                                                        Month
                                                    </th>
                                                    <th>
                                                        SKU No.
                                                    </th>
                                                    <th>
                                                        Product Name
                                                    </th>
                                                    <th>
                                                      Sold Quantity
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
        </div>
    </div>
    <script type="text/javascript" src="../assets/data-tables/jquery.dataTables.js"></script>
    <script type="text/javascript" src="../assets/data-tables/DT_bootstrap.js"></script>
    <script src="../js/scripts.js"></script>
    <script type="text/javascript" src="../assets/uniform/jquery.uniform.min.js"></script>
    <script type="text/javascript" src="../assets/data-tables/jquery.dataTables.js"></script>
</asp:Content>

