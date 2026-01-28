<%@ Page Title="" Language="C#" MasterPageFile="~/BOA/AdminMaster.master" AutoEventWireup="true" CodeFile="levelDetails.aspx.cs" Inherits="BOA_levelDetails" %>
<%@ Register Src="~/BOM/UserControl/DistributorDetails.ascx" TagPrefix="UserControl" TagName="Distributor" %>
<asp:Content ID="Content2" ContentPlaceHolderID="head" runat="Server">
<link rel="stylesheet" href="../assets/data-tables/DT_bootstrap.css" />

<script type="text/javascript">
    var ADID = '<%= Session["MaxReg"] %>';
    var orderno = '1';
    jQuery(document).ready(function () {
        orderno = getUrlVars()["level"];
        $('#lblL').html(orderno);
        if (orderno == undefined) {
            $('#progressdiv').html('<img src="../img/progress_loadings.GIF" />');
            setTimeout(function FilterListProductOrder() { getLevelDetails(ADID, orderno) }, 100);
        }
        else {
            $('#progressdiv').html('<img src="../img/progress_loadings.GIF" />');
            setTimeout(function FilterListProductOrder() { getLevelDetails(ADID, orderno) }, 100);
        }
    });
    function getUrlVars() {
        var vars = [], hash;
        var hashes = window.location.href.slice(window.location.href.indexOf('?') + 1).split('&');
        for (var i = 0; i < hashes.length; i++) {
            hash = hashes[i].split('=');
            vars.push(hash[0]);
            vars[hash[0]] = hash[1];
        }
        return vars;
    }
    function FilterListProductOrder() {
        $('#progressdiv').html('<img src="../img/progress_loadings.GIF" />');
        setTimeout(function FilterListProductOrder() { getLevelDetails(ADID, orderno) }, 100);
    }

    function getLevelDetails(loginid, orderno) {
        $.ajax({
            type: "POST",
            url: "../BOM/Getdata_member.asmx/getLevelDetails",
            data: "{loginid:'" + loginid + "', levels:'" + orderno + "'}",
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
        $('#example').dataTable().fnDestroy();
        for (var iCount = 0; iCount < jsonData.length; iCount++) {
            var row = '<tr>';
            row += '<td>' + (iCount + 1) + '</td>';
            row += '<td   style="text-align:left;">' + jsonData[iCount].msgType + '</td>';
            row += '<td  style="text-align:Right;">' + jsonData[iCount].Message + '</td>';
            row += '<td>' + jsonData[iCount].seen + '</td>';
            row += '<td   style="text-align:Right;">' + jsonData[iCount].activeFlag + '</td>';
            row += '</tr>';
            table += row;
        }
        $('#repMsg').html(table);
        $('#progressdiv').html("");
        $('#example').dataTable().val(table);
    }


    </script> 
</asp:Content>


<asp:Content ID="Content1" ContentPlaceHolderID="ContentPlaceHolder1" runat="Server">
  <div class="main-content">
        <div class="breadcrumbs">
            <ul>
                <li><a href="Default.aspx" title="">Home</a></li>
                <li><a href="#" title="">User Network</a></li>
                <li><a href="#" title="">Level Details</a></li>
            </ul>                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                          
        </div>
        <div class="heading-sec">
            <div class="row">
                <div class="col-md-4 column">
                    <div class="heading-profile">
                        <h2>Level Details</h2>
                        <span>Business on different levels</span>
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

       <UserControl:Distributor ID="Distributor1" runat="server" />

       <div class="panel-content ng-scope">
            <div class="row-fluid">
               <div class="span12">
                  <div class="widget">
                        <div class="widget-title">
                           <h4><i class=" icon-group"></i>Level Details for Level : <label id="lblL"></label></h4>
                        <span class="tools"><a href="javascript:;" class="icon-download-alt element" data-original-title="Download" data-toggle="tooltip" data-placement="top"></a><a href="javascript:;" class="icon-print element" data-original-title="Print" onclick="callPrint();" data-toggle="tooltip" data-placement="top"></a><a href="javascript:;" class="icon-chevron-down"></a> 
                            </span>
                        </div>
                            <div class="widget-body" id="printT" >
                                <table class="table table-striped table-bordered table-advance table-hover" id="example">
                                    <thead>
                                        <tr>
                                            <th>#</th>
                                            <th>User Name</th>
                                            <th>BV</th>
                                            <th  class="right-align-text"  style="text-align:right; padding-right:75px;">
                                                    <i class="icon-plus-sign"></i> Rate(%)
                                            </th>
                                            <th  class="right-align-text"  style="text-align:right; padding-right:75px;">
                                               <i class="  icon-money"></i> Total Income (<%= Session["CurrencySymbol"]%>)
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
            <!-- END PAGE CONTENT-->         
         </div>
       
       </div>      
    
       <script src="../js/scripts.js"></script>
      
</asp:Content>

