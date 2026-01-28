<%@ Page Title="" Language="C#" MasterPageFile="~/BOA/AdminMaster.master" AutoEventWireup="true" CodeFile="GSTReport.aspx.cs" Inherits="BOA_GSTReport" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
   <script>
        var CurrencyCode = '<%= Session["A_CurrencyCode"] %>';
        var CurrencyRate = '<%= Session["A_CurrencyRate"] %>';
        var CurrencySymbol = '<%= Session["A_CurrencySymbol"] %>';

        //---------------- Get data--------------------//
        jQuery(document).ready(function () {
            getGSTDeatils();
        });
       function getGSTDeatils() {
           var M = $('#<%=SelectMonth.ClientID %>').val();
           var Y = $('#<%=SelectYear.ClientID %>').val();
           $('#<%=hl1.ClientID%>').attr("href",'GSTReportDownload.aspx?M=' + M + '&Y=' + Y);
           //alert($('#<%=hl1.ClientID%>').href);
           $.ajax({
               type: "POST",
               url: "getData.asmx/getGSTReport",
               data: "{Month:'" + M + "', Year:'" + Y + "',Qtype:'GetTax'}",
               contentType: "application/json; charset=utf-8",
               dataType: "json",
               success: bindDetail2,
               error: function (xhr, status, error) {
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
               row += '<td>' + jsonData[iCount].Inv_Date + '</td>';
               row += '<td>' + jsonData[iCount].Branch + '</td>';
               row += '<td>' + jsonData[iCount].CustID + '</td>';
               row += '<td>' + jsonData[iCount].CustName + '</td>';
               row += '<td>' + jsonData[iCount].CustGSTNo + '</td>';
               row += '<td>' + jsonData[iCount].LoginID + '</td>';
               row += '<td>' + jsonData[iCount].Name + '</td>';
               row += '<td>GST Sales</td>';
               row += '<td>' + jsonData[iCount].Inv_No + '</td>';
               row += '<td>' + jsonData[iCount].OrderNo + '</td>';

               row += '<td align="right">' + jsonData[iCount].GrossTotal + '</td>';
               row += '<td align="right">' + jsonData[iCount].Discount + '</td>';
               row += '<td align="right">' + jsonData[iCount].TaxableAmt + '</td>';

               row += '<td align="right">' + jsonData[iCount].SalesGST12 + '</td>';
               row += '<td align="right">' + jsonData[iCount].SGST12 + '</td>';
               row += '<td align="right">' + jsonData[iCount].CGST12 + '</td>';
               row += '<td align="right">0.00</td>';

               row += '<td align="right">' + jsonData[iCount].SalesGST18 + '</td>';
               row += '<td align="right">' + jsonData[iCount].SGST18 + '</td>';
               row += '<td align="right">' + jsonData[iCount].CGST18 + '</td>';
               row += '<td align="right">0.00</td>';

               row += '<td align="right">' + jsonData[iCount].SalesIGST12 + '</td>';
               row += '<td align="right">' + jsonData[iCount].IGST12 + '</td>';
               row += '<td align="right">0.00</td>';
               row += '<td align="right">' + jsonData[iCount].SalesIGST18 + '</td>';
               row += '<td align="right">' + jsonData[iCount].IGST18 + '</td>';
               row += '<td align="right">0.00</td>';
               row += '<td align="right">' + jsonData[iCount].RoundOff + '</td>';
               row += '<td align="right">' + jsonData[iCount].GrossTotal + '</td>';

               row += '</tr>';
               table += row;
           }
           $('#repMsg').html(table);
           $('#example').dataTable().val(table);

       }

   </script>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">
     <div class="main-content">
         <div class="breadcrumbs">
            <ul>
                <li><a href="Default.aspx" title="">Reports</a></li>
                <li><a href="#" title="">GST Report</a></li>              
            </ul>
        </div>
       
         <div class="heading-sec">
            <div class="row">
                <div class="col-md-4 column">
                    <div class="heading-profile">
                        <h2>GST Report</h2>
                    </div>
                </div>
            </div>
       </div>
        
         <div class="panel-content ng-scope">
            <div id="main-content">

                <div class="inbox-sec">
				<div class="row">
					
					<div class="col-sm-12">
						<div class="inbox-lists">
                
                             <div class="row-fluid">
                       
                                <div class="inbox-action mainheading">
                                    <h4><i class="icon-edit"></i>GST Report</h4>                                
                                </div>

                                <div class="mesages-lists">
								<div id="searchDir" class="stepsForm sf-theme-red">
                                    <div action="#" class="ng-pristine ng-valid"> 
                                        <div class="row">

                                        <div class="col-md-3">
                                        <div id="div1" class="control-group">
                                            <label class="control-label">
                                                Month</label>
                                            <div class="controls input-icon">
                                                <asp:DropDownList ID="SelectMonth" runat="server">
                                                    <asp:ListItem Text="Month" Value="0"></asp:ListItem>
                                                    <asp:ListItem Text="01" Value="1"></asp:ListItem>
                                                    <asp:ListItem Text="02" Value="2"></asp:ListItem>
                                                    <asp:ListItem Text="03" Value="3"></asp:ListItem>
                                                    <asp:ListItem Text="04" Value="4"></asp:ListItem>
                                                    <asp:ListItem Text="05" Value="5"></asp:ListItem>
                                                    <asp:ListItem Text="06" Value="6"></asp:ListItem>
                                                    <asp:ListItem Text="07" Value="7"></asp:ListItem>
                                                    <asp:ListItem Text="08" Value="8"></asp:ListItem>
                                                    <asp:ListItem Text="09" Value="9"></asp:ListItem>
                                                    <asp:ListItem Text="10" Value="10"></asp:ListItem>
                                                    <asp:ListItem Text="11" Value="11"></asp:ListItem>
                                                    <asp:ListItem Text="12" Value="12"></asp:ListItem>
                                                </asp:DropDownList>
                                                    
                                            </div>
                                        </div>
                                    </div>
                                        <div class="col-md-3">
                                        <div id="div2" class="control-group">
                                            <label class="control-label">
                                                Year</label>
                                            <div class="controls input-icon">
                                                <select data-placeholder="-- Select Month --" class="span10" tabindex="-1" id="SelectYear" runat="server">
                                                    <option>Year</option>
                                                    <option>2021</option>
                                                    <option>2022</option>
                                                    <option>2023</option>
                                                    <option>2024</option>
                                                    <option>2025</option>
                                                    <option>2026</option>
                                                </select>
                                            </div>
                                        </div>
                                    </div>
                                        <div class="col-md-2">
                                        <div id="div_border_b" class="control-group">
                                            <label class="control-label"></label>
                                            <div class="controls input-icon">
                                            <button class="btn btn-success" runat="server" type="button" id="Button1" onclick="getGSTDeatils();">
                                                <i class="icon-remove icon-white"></i>Submit</button>
                                                </div>
                                        </div>
                                    </div>
                                        <div class="col-md-2">
                                        <div id="div_border_bc" class="control-group">
                                            <label class="control-label"></label>
                                            <div class="controls input-icon">
                                                                <asp:HyperLink ID="hl1" Target="_blank" runat="server" Text="Download"><img src="../images/Excel-32-d.gif" /></asp:HyperLink>
                                                </div>
                                        </div>
                                    </div>
                                            
                                        </div>
                                        <p align="center" id="progressbar"></p>
                                    </div>
                                </div>
                            </div>

                              </div>
                        </div>
                    
                    <div id="error_Div2" runat="server"></div>
                    <div id="error_bal"></div>
                    <div id="progressdiv" align="center"></div>
                </div>

                 <div class="inbox-sec">
				    <div class="row">					
					    <div class="col-sm-12">
						<div class="inbox-lists">
                
                             <div class="row-fluid">
                                 <div class="inbox-action mainheading">
                                <h4>
                                    <i class="icon-list-ol"></i>GST Report
                                </h4>
                                <span class="tools"><a href="#" onclick="tableToExcel('example', 'GSTReport' , 'GST REPORT ALL LIST')" class="icon-download-alt element" data-original-title="Download"
                                    data-toggle="tooltip" data-placement="top"></a><a href="javascript:;" class="icon-print element"
                                        data-original-title="Print" onclick="callPrint();" data-toggle="tooltip" data-placement="top">
                                    </a><a href="javascript:;" class="icon-chevron-down"></a>
                                    <!--<a href="javascript:;" class="icon-remove"></a>-->
                                </span>
                            </div>
                            
                                 <div class="mesages-lists">
								<div id="searchDir" class="stepsForm sf-theme-red">
                                    <div action="#" class="ng-pristine ng-valid"> 
                                        <div class="widget-body" id="printT" style="overflow:scroll">
                                <table class="table table-bordered table-hover" id="example">
                                    <thead>
                                        <tr style="background-color: #F0F0F0">
                                            <th>
                                                #
                                            </th>
                                            <th>
Inv Date
                                            </th>
                                             <th>
        SP Name
                                            </th>
                                            <th class="hidden-phone">
               Cust No
                                            </th>
                                            <th class="hidden-phone">
   Cust Name
                                            </th>
                                            <th class="hidden-phone">
   GST No
                                            </th>
                                            <th class="hidden-phone">
            Dist ID
                                            </th>
                                            <th class="hidden-phone">
            Dist Name
                                            </th>
                                              <th class="hidden-phone">
            Sales Type
                                            </th>
                                            <th class="hidden-phone">
            Inv No.
                                            </th>
                                         <th class="hidden-phone">
            Order No
                                            </th>
                                          <th class="hidden-phone">
            Gross Total
                                            </th>
                                             <th class="hidden-phone">
            Discount
                                            </th>
                                          <th class="hidden-phone">
            Taxable Amount
                                            </th>
                                                <th class="hidden-phone">
            Sales GST (12%)
                                            </th>
                                                <th class="hidden-phone">
            Output CGST (6%)
                                            </th>
                                                <th class="hidden-phone">
            Output SGST (6%)
                                            </th>
                        <th class="hidden-phone">
            Set Discount GST12%
                                            </th>                       
                                   <th class="hidden-phone">
            Sales GST (18%)
                                            </th>            
                                                <th class="hidden-phone">
            Output CGST (9%)
                                            </th>
                                                <th class="hidden-phone">
            Output SGST (9%)
                                            </th>
                                                <th class="hidden-phone">
            Set Discount GST (18%)
                                            </th>
                                                <th class="hidden-phone">
            Sales IGST (12%)
                                            </th>
                                                <th class="hidden-phone">
            Output IGST (12%)
                                            </th>
                                                <th class="hidden-phone">
            Set Discount IGST (12%)
                                            </th>
                                                <th class="hidden-phone">
            Sales IGST (18%)
                                            </th>
                                                <th class="hidden-phone">
            Output IGST (18%)
                                            </th>
                                                <th class="hidden-phone">
            Set Discount IGST (18%)
                                            </th>
                                                <th class="hidden-phone">
            Rounding Off
                                            </th>
                                                <th class="hidden-phone">
            Total Value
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
                                <!-- END PAGE CONTAINER-->
                        </div>
                    </div>
                    </div>
                 </div>
                    </div>
                    </div>
                </div>
             </div>
         
     </div>
    
        <script type="text/javascript" src="../assets/chosen-bootstrap/chosen/chosen.jquery.min.js"></script>
        <script type="text/javascript" src="../assets/uniform/jquery.uniform.min.js"></script>
        <script type="text/javascript" src="../assets/data-tables/jquery.dataTables.js"></script>
        <script type="text/javascript" src="../assets/data-tables/DT_bootstrap.js"></script>
        <script type="text/javascript" src="../assets/bootstrap-datepicker/js/bootstrap-datepicker.js"></script>
        <script type="text/javascript" src="../assets/bootstrap-daterangepicker/date.js"></script>
        <script type="text/javascript" src="../assets/bootstrap-daterangepicker/daterangepicker.js"></script>
        <script src="../js/scripts.js"></script>
        <!-- END JAVASCRIPTS -->
    

</asp:Content>

