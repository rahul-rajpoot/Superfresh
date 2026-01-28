<%@ Page Title="" Language="C#" MasterPageFile="~/BOM/newMaster.master" AutoEventWireup="true" CodeFile="levelDetails.aspx.cs" Inherits="BOM_levelDetails" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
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
                url: "Getdata_member.asmx/getLevelDetails",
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
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">
<div class="app-content content">
    <div class="content-wrapper">
        <div class="content-header row">
      <div class="content-header-left col-md-6 col-12 mb-2 breadcrumb-new">
       <h3 class="content-header-title mb-0 d-inline-block">Level Details</h3>
        <div class="row breadcrumbs-top d-inline-block">
          <div class="breadcrumb-wrapper col-12">
            <ol class="breadcrumb">
              <li class="breadcrumb-item"><a href="#">Network Manager</a> </li>
              <li class="breadcrumb-item active">Level Details</li>
            </ol>
          </div>
        </div>
      </div>
    </div>

        <div class="col-xl-12 col-lg-12">
          <div class="card">

                <div class="card-header">
              <h4 class="card-title">Level Details for Level : <label id="lblL"></label></h4>
              <a class="heading-elements-toggle"><i class="la la-ellipsis-v font-medium-3"></i></a>
              <div class="heading-elements">
                <ul class="list-inline mb-0">
                  <li><a data-action="collapse"><i class="ft-minus"></i></a></li>
                  <li><a data-action="reload"><i class="ft-rotate-cw"></i></a></li>
                  <li><a data-action="expand"><i class="ft-maximize"></i></a></li>
                  <li><a data-action="close"><i class="ft-x"></i></a></li>
                </ul>
              </div>
            </div>

                <div class="card-content collpase show">
                    <div class="card-body card-bodyother">
                        <div id="progressdiv"></div>
                        <div class="widget">                        
                            <div class="widget-body" id="printT"  >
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
          </div>
        </div>
    </div>
</div>
</asp:Content>
<asp:Content ID="Content3" ContentPlaceHolderID="ContentPlaceHolder2" Runat="Server">
</asp:Content>

