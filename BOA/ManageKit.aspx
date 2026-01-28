<%@ Page Title="" Language="C#" MasterPageFile="~/BOA/AdminMaster.master" AutoEventWireup="true"
    CodeFile="ManageKit.aspx.cs" Inherits="BOA_ManageKit" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="Server">
    <script type="text/javascript" src="http://ajax.googleapis.com/ajax/libs/jqueryui/1.8.1/jquery-ui.min.js"></script>
     <script>

         $(window).load(function () {
             $('#95').addClass('active');
             $('#58').addClass('active1111');
         });

</script>  
    <style>
        .active1111 {
        background-color:#f9f9f9 !important;
        }
    </style> 
    <style>
        .DisplayNone{
            display:none;
        }
    </style>

    <script type="text/javascript">    
        
        var newstype = '0';
        jQuery(document).ready(function () {
            $('#packageEdit').addClass('DisplayNone');
            getkitlist();

        });
        function getkitlist() {
            $.ajax({
                type: "POST",
                url: 'getdata.asmx/getkitlist',
                data: "{kid:'0'}",
                contentType: "application/json; charset=utf-8",
                datatype: 'json',
                success: bindtable,
                error: function (xhr, status, error) {
                    alert(xhr.statusText);
                }
            });
        }
        function bindtable(msg) {
            var jsonData = msg.d;
            var table = '';
            for (var iCount = 0; iCount < jsonData.length; iCount++) {
                var row = '<tr>';
                row += '<td>' + (iCount + 1) + '</td>';
                row += '<td>' + jsonData[iCount].kitcode + '</td>';
                row += '<td class="text-right">' + jsonData[iCount].kitprice + '</td>';
                row += '<td class="text-right">' + jsonData[iCount].kitpv + '</td>';
           //     row += '<td class="text-right">' + jsonData[iCount].kitDirectIncome +'%'+ '</td>';
               // row += '<td class="text-right">' + jsonData[iCount].kitInDirectIncome + '</td>';
                //row += '<td class="text-right">' + jsonData[iCount].kitBinaryIncome + '%'+'</td>';
               // row += '<td class="text-right">' + jsonData[iCount].kitLeadershipIncome + '</td>';
               // row += '<td class="text-right">' + jsonData[iCount].kitRewardIncome + '</td>';
                //row += '<td class="text-right">' + jsonData[iCount].kitMaxPair + '</td>';
               // row += '<td class="text-right">' + jsonData[iCount].kitProductMaintenance + '</td>';
                row += '<td><a href="#!" onclick="return Edit(' + jsonData[iCount].kid + ');" style="text-decoration:none;"><i class="icon-pencil"></i><span class="hidden-phone"> Edit</span> </a> </td>';
                row += '</tr>';
                table += row;                
            }

            $('#RepMsg').html(table);
            $('#example').dataTable().val(table);

            // $('#progressicon_text').html("");
        }
        var Kid = 0;
        function Edit(kid) {
            $('#packageEdit').removeClass('DisplayNone');
            $('html, body').animate({ scrollTop: 0 }, '0.2');
            $("#btn_update").removeAttr("disabled");
            Kid =kid;

            $.ajax({
                type: "POST",
                url: "getData.asmx/getkitlist",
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

            $("#btn_update").show();
            $("#btn_add").hide();
            $('#errorDiv').hide();
            var jsonData = productResult.d;
            
            $("#<%=txtkitcode.ClientID%>").val(jsonData[0].kitcode);
            $("#<%=txtkitpv.ClientID %>").val(jsonData[0].kitpv);
            $("#<%=txtkitprice.ClientID %>").val(jsonData[0].kitprice);
            $("#<%=txtkitdirect.ClientID %>").val(jsonData[0].kitDirectIncome);
            $("#<%=txtkitindirect.ClientID %>").val(jsonData[0].kitInDirectIncome);
            $("#<%=txtkitbinary.ClientID %>").val(jsonData[0].kitBinaryIncome);
            $("#<%=txtkitleadership.ClientID %>").val(jsonData[0].kitLeadershipIncome);
            $("#<%=txtkitreward.ClientID %>").val(jsonData[0].kitRewardIncome);
            $("#<%=txtmaxpair.ClientID %>").val(jsonData[0].kitMaxPair);
            $("#<%=txtmaintenance.ClientID %>").val(jsonData[0].kitProductMaintenance);
        }


        function insertkit()
        {
            var errortext = '';
            var kitcode = $('#<%=txtkitcode.ClientID%>').val();
            var kitprice = $('#<%=txtkitprice.ClientID %>').val();
            var kitpv = $("#<%=txtkitpv.ClientID %>").val();
            var kitdirect = $("#<%=txtkitdirect.ClientID %>").val();
            var kitinDirect = $("#<%=txtkitindirect.ClientID %>").val();
            var kitbinary = $("#<%=txtkitbinary.ClientID %>").val();
            var kitleadership = $("#<%=txtkitleadership.ClientID %>").val();
            var kitreward = $("#<%=txtkitreward.ClientID %>").val();
            var kitmaxpair = $("#<%=txtmaxpair.ClientID %>").val();
            var kitmaintenance = $("#<%=txtmaintenance.ClientID %>").val();
            var kitbv = '0';
            var kitdesc = '';
            if (kitcode == "") {
                errortext += "" + '<%= MSG.Show("Fill_KitCode")  %>' + "<br>";
            }
            if (kitpv == "") {
                errortext += "" + '<%= MSG.Show("Fill_KitPv") %>' + "<br>";
            }
            if (kitprice == "") {
                errortext += "" + '<%= MSG.Show("Fill_KitPrice") %>' + "<br>";
            }
            if (kitdirect == "") {
                errortext += "" + '<%= MSG.Show("Fill_KitDirect") %>' + "<br>";
            }
            if (kitinDirect == "") {
                errortext += "" + '<%= MSG.Show("Fill_KitInDirect") %>' + "<br>";
            }
            if (kitbinary == "") {
                errortext += "" + '<%= MSG.Show("Fill_KitBinary") %>' + "<br>";
            }
            if (kitleadership == "") {
                errortext += "" + '<%= MSG.Show("Fill_KitLeadership") %>' + "<br>";
            }
            if (kitreward == "") {
                errortext += "" + '<%= MSG.Show("Fill_KitReward") %>' + "<br>";
            }
            if (kitmaxpair == "") {
                errortext += "" + '<%= MSG.Show("Fill_KitMaxPair") %>' + "<br>";
            }
            if (kitmaintenance == "") {
                errortext += "" + '<%= MSG.Show("Fill_KitMaintenance") %>' + "<br>";
            }
            
            if (errortext != '') {
                $('html,body').animate({ scroltop: 0 }, '0.2');
                $('#errorDiv').html(errortext);
                $('#errorDiv').addClass("alert alert-danger");
                $('#errorDiv').show();
                return false;
            }
            else {
                $('#erroDiv').hide();
            }
            //   ***************** Save Details In database
            //string direct, string indirect, string binaryRate, string maxBinary, string leadership, string reward, string maintenance
            $.ajax({
                type: "POST",
                url: "getData.asmx/managekit",
                data: "{kid:'"+ Kid +"',kitcode:'" + kitcode + "',kitprice:'" + kitprice + "',kitpv:'" + kitpv + "',kibv:'" + kitbv + "', kitdesc:'" + kitdesc + "', kitproduct:'" + kitdesc + "',newstype:'1', direct:'" + kitdirect + "', indirect:'" + kitinDirect + "', binaryRate:'" + kitbinary + "', maxBinary:'" + kitmaxpair + "', leadership:'" + kitleadership + "', reward:'" + kitreward + "', maintenance:'" + kitmaintenance + "'  }",
                dataType: "json",
                contentType: "application/json; charset=utf-8",
                success: binddetail,
                error: function (xhr, status, error) {
                    alert(error);
                }
            });
            function binddetail() {
                $('html, body').animate({ scrollTop: 0 }, '0.2');
                $('#errorDiv').html("" + '<%=  MSG.Show("update_kit") %>' + "");
                $('#errorDiv').removeClass().addClass("<button data-dismiss='alert' class='close'>×</button> alert alert-success");
                $('#errorDiv').show();
            }
        }



        //____________________ Enter only Numeric_______________________

        var specialKeys = new Array();
        specialKeys.push(8); //Backspace
        function IsNumeric(e) {
            var keyCode = e.which ? e.which : e.keyCode
            var ret = ((keyCode >= 48 && keyCode <= 57) || specialKeys.indexOf(keyCode) != -1);
            document.getElementById("span_id_ifsccode").style.display = ret ? "none" : "inline";
            return ret;
        }

    </script>
    <script>
        function NewsTypFuncation(type) {
            newstype = type;
        }
    </script>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="Server">
    <div class="main-content">
        <div class="breadcrumbs">
            <ul>
                <li><a href="Default.aspx" title="">Home</a></li>
                <li><a href="#" title="">Settings</a></li>
                <li><a href="#" title="">Manage Package</a></li>
            </ul>                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                          
        </div>

        <div class="heading-sec">
            <div class="row">
                <div class="col-md-4 column">
                    <div class="heading-profile">
                        <h2>Package List</h2>
                        <span>List of all packages</span>
                    </div>
                </div>                
            </div>
        </div>

                           
        
            <!-- END PAGE HEADER-->
            <!-- BEGIN Kit Detail-->
          <div class="panel-content ng-scope">
             <div class="row" id="packageEdit">
                    <div class="col-md-12">
                        <div class="inbox-sec">
                            <div class="row">
                                <div class="col-sm-12">
                                    <div class="inbox-lists">
                                        <div class="inbox-action mainheading">
                                            <h4><i class="icon-money"></i>Manage Package</h4>
                                                <span class="tools">
                                                    <a href="javascript:;" class="icon-chevron-up"></a>
                                                 </span>
                                        </div>

                                        <div class="mesages-lists">
                                            <div id="searchDir" class="stepsForm sf-theme-red">
                                                <div id="errorDiv"></div>
                                                <div id="errorT" runat="server"></div>

                                                <div class="row">
                                                        <div class="col-sm-6">
                                                            <div class="control-group">
                                                                <label class="control-label">
                                                                    Package Code</label>
                                                                <div class="controls input-icon">

                                                                    <input type="text" class="span10" runat="server" id="txtkitcode" />
                                                                </div>
                                                            </div>
                                                        </div>
                                                    <div class="col-sm-6">
                                                        <div class="control-group">
                                                        <label class="control-label">
                                                            Package PV</label>
                                                        <div class="controls">
                                                            <div class="controls input-icon">
                                                                <input type="text" class="span11" runat="server" id="txtkitpv" onkeypress="return IsNumeric(event);" />
                                                            </div>
                                                        </div>
                                                        </div>
                                                    </div>
                                              </div>

                                                <div class="row">   
                                                 <div class="col-sm-6">
                                                    <div class="control-group">
                                                        <label class="control-label">
                                                            Kit Price</label>
                                                        <div class="controls">
                                                            <%= Session["A_CurrencySymbol"]%><input class="span10 " runat="server" id="txtkitprice" type="text" />
                                                        </div>
                                                    </div>
                                                </div>
                                                 <div class="col-sm-6 hidden">
                                                    <div class="control-group">
                                                        <label class="control-label">
                                                            Direct Referral Bonus (%)</label>
                                                        <div class="controls">
                                                           <input class="span10 " runat="server" id="txtkitdirect" type="text" />
                                                        </div>
                                                    </div>
                                                 </div>   
                                            </div>
        
                                                <div class="row  hidden">   
                                                    <div class="col-sm-6 hidden">
                                                            <div class="control-group">
                                                                <label class="control-label">
                                                                   Pass up Bonus</label>
                                                                <div class="controls">
                                                                    <div class="input-prepend input-append span10">
                                                                        <%= Session["A_CurrencySymbol"]%><input type="text" class="span11" runat="server" id="txtkitindirect" onkeypress="return IsNumeric(event);" />
                                                                    </div>
                                                                </div>
                                                            </div>
                                                        </div>
                                        
                                                    <div class="col-sm-6  hidden">
                                                       <div class="control-group">
                                                        <label class="control-label">
                                                            Binary Bonus (%)</label>
                                                        <div class="controls">
                                                            <div class="input-prepend input-append span10">
                                                                <input type="text" class="span11" runat="server"  id="txtkitbinary" onkeypress="return IsNumeric(event);" />
                                                            </div>
                                                        </div>
                                                    </div>
                                                </div>
												
												                                                    <div class="col-sm-6  hidden">
                                                            <div class="control-group">
                                                                <label class="control-label">
                                                                   Binary Capping per Day</label>
                                                                <div class="controls">
                                                                    <div class="input-prepend input-append span10">
                                                                        <input type="text" class="span11" runat="server" id="txtmaxpair" onkeypress="return IsNumeric(event);" />
                                                                    </div>
                                                                </div>
                                                            </div>
                                                        </div>
                                             </div>


                                                <div class="row hidden">   
                                                    <div class="col-sm-6 ">
                                                            <div class="control-group">
                                                                <label class="control-label">
                                                                   Leadership Bonus</label>
                                                                <div class="controls">
                                                                    <div class="input-prepend input-append span10">
                                                                        <%= Session["A_CurrencySymbol"]%><input type="text" class="span11" runat="server" id="txtkitleadership" onkeypress="return IsNumeric(event);" />
                                                                    </div>
                                                                </div>
                                                            </div>
                                                        </div>
                                        
                                                    <div class="col-sm-6">
                                                       <div class="control-group">
                                                        <label class="control-label">
                                                            Lifestyle Reward</label>
                                                        <div class="controls">
                                                            <div class="input-prepend input-append span10">
                                                                <input type="text" class="span11" runat="server"  id="txtkitreward" onkeypress="return IsNumeric(event);" />
                                                            </div>
                                                        </div>
                                                    </div>
                                                </div>
                                             </div>

                                                <div class="row">   

                                        
                                                    <div class="col-sm-6 hidden">
                                                       <div class="control-group">
                                                        <label class="control-label">
                                                            Product Maintenance</label>
                                                        <div class="controls">
                                                            <div class="input-prepend input-append span10">
                                                                <input type="text" class="span11" runat="server"  id="txtmaintenance" onkeypress="return IsNumeric(event);" />
                                                            </div>
                                                        </div>
                                                    </div>
                                                </div>
                                             </div>


                                            
                                      
                                                <div class="row">
                                                    <div class="col-sm-12" align="right">
                                                        <div class="control-group">
                                                            <div class="controls right">
                                                                <button type="button" id="btSubmit" onclick="return insertkit();" class="btn btn-success">
                                                                    <i class="icon-ok icon-white"></i>Submit</button>
                                                                <button class="btn btn-danger" runat="server" id="btCancel">
                                                                    <i class="icon-ban-circle icon-white"></i>Cancel</button>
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
            <!-- END Kit Detail-->
            <!-- EVOUCHER LIST  -->
            <div class="row">
                <div class="span12">
                    <div class="widget">
                        <div class="widget-title">
                            <h4>
                                <i class="icon-list-ol"></i>Kit Details
                            </h4>
                            <span class="tools"><a href="javascript:;" class="icon-download-alt element" data-original-title="Download"
                                data-toggle="tooltip" data-placement="top"></a><a href="javascript:;" class="icon-print element"
                                    data-original-title="Print" onclick="callPrint();" data-toggle="tooltip" data-placement="top">
                                </a><a href="javascript:;" class="icon-chevron-down"></a>
                                <!--<a href="javascript:;" class="icon-remove"></a>-->
                            </span>
                        </div>
                        <div class="widget-body">
                                    <table class="table table-striped table-bordered table-advance table-hover" id="example">
                                        <thead>
                                            <tr>
                                                <th>
                                                    #
                                                </th>
                                                <th>
                                                    Kit Code
                                                </th>
                                                <th>
                                                    Kit Price
                                                </th>
                                                <th>
                                                    Kit PV
                                                </th>
                                                <!--<th style="width: 190px;">
                                                    Direct Referral Bonus
                                                </th>
                                                <th>
                                                     Pass up Bonus
                                                </th>
                                                <th>
                                                     Binary Bonus
                                                </th>
                                                <th>
                                                      Leadership Bonus
                                                </th>
                                                <th>
                                                      Lifestyle Reward Points
                                                </th>
                                                <th style="width: 190px;">
                                                      Binary Capping per Day
                                                </th>
                                                <th>
                                                      Product Maintenance (PV)
                                                </th>-->
                                                <th>Edit</th>
                                            </tr>
                                        </thead>
                                        <tbody id="RepMsg">                                
                                            
                                    </tbody> </table>
                                
                            <div class="space7">
                            </div>
                        </div>
                    </div>
                </div>
            </div>
            <!-- END EVOUCHER LIST -->
            <!--Start Pop uP Window-->
            <!-- END PAGE CONTAINER-->
        </div>

    </div>
</asp:Content>
