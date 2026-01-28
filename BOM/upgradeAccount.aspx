<%@ Page Title="" Language="C#" MasterPageFile="~/BOM/newMaster.master" AutoEventWireup="true" CodeFile="upgradeaccount.aspx.cs" Inherits="BOM_newupgradeaccount" EnableEventValidation="false" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="Server">
<script type="text/javascript">
          $(window).load(function () {
              $('.is-shown244').addClass('active');
              $('.nav-item').removeClass('active');
          });
    </script> 
    <script>
        var regno = '<%= Session["MaxReg"] %>';
        var mloginid = '<%= Session["MloginiD"] %>';
        
        $(document).ready(function () {
            if (regno == null) {
                window.location = "BOM/login.aspx";
            }
            else {
                $('#Div_memberDetails').show();
                $('#printT').show();
                $('#tab1').show();
                userdetails();
                upgradekitdetails();
              //  getKit('0');
            }
        });

        /* function created to validate user */
        /* Date:28/04/2015*/
        function userdetails() {
            var regno = '<%=  Session["MaxReg"] %>';
            $.ajax({
                type: "POST",
                url: "GetData_member.asmx/Checkuser",
                data: "{regno:'" + regno + "' }",
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                success: repeatsuccess,
                error: function (xhr, status, error) {
                }

            });
        }

        function repeatsuccess(result) {
            var jsondata = result.d;
            if (jsondata == '1') {
                $('#<%=btnstep2.ClientID %>').attr('disabled', 'disabled');
                $('html body').animate({ scrollTop: 0 }, 0.2);
                $('#forge-errorDiv').removeClass().addClass("<button data-dismiss='alert' class='close'>×</button> alert alert-error");
                $('#forge-errorDiv').html("Please purchase product to upgrade.");
                $('#forge-errorDiv').show();
                return false;
            }
            if (jsondata == '2') {
                //$('#<%=btnstep2.ClientID %>').attr('disabled', 'disabled');
                $('html body').animate({ scrollTop: 0 }, 0.2);
                $('#forge-errorDiv').removeClass().addClass("alert alert-success");
                $('#forge-errorDiv').html("Successful Upgraded.");
                $('#forge-errorDiv').show();
                return false;
            }
            if (jsondata == '3') {
                $('#<%=btnstep2.ClientID %>').attr('disabled', 'disabled');
                $('html body').animate({ scrollTop: 0 }, 0.2);
                $('#forge-errorDiv').removeClass().addClass(" alert alert-success");
                $('#forge-errorDiv').html("Successful Upgraded.");
                $('#forge-errorDiv').show();
                return false;
            }
            if (jsondata == '0') {
                //$('#<%=btnstep2.ClientID %>').attr('disabled', 'disabled');
                $('html body').animate({ scrollTop: 0 }, 0.2);
                $('#forge-errorDiv').removeClass().addClass("alert alert-success");
                $('#forge-errorDiv').html("Successful Upgraded.");
                $('#forge-errorDiv').hide();
                return false;
            }
             <%--if (jsondata == '0') {
                 $('#<%=btnstep2.ClientID %>').attr('disabled', 'disabled');
                 $('html body').animate({ scrollTop: 0 }, 0.2);
                 $('#forge-errorDiv').removeClass().addClass("<button data-dismiss='alert' class='close'>×</button> alert alert-error");
                 $('#forge-errorDiv').html("Server error try again later.");
                 $('#forge-errorDiv').show();
                 return false;
             }--%>
        }

        /* filling data in table of kit details */

        function upgradekitdetails() {

            $.ajax({

                type: "POST",
                url: "GetData_member.asmx/upgradekitdetail",
                data: "{regno:'" + regno + "'}",
                contentType: "application/json;charset=utf-8",
                dataType: "json",
                success: resetsuccess,
                error: function (xhr, status, error) {

                }
            });
        }
        function resetsuccess(result) {
            var jsondata = result.d;
            var table = ''
            for (var iCount = 0; iCount < jsondata.length; iCount++) {
                var row = '<tr>';
                row += '<td >' + (iCount + 1) + '</td>';
                row += '<td>' + jsondata[iCount].kitCode + '</td>';
                row += '<td class="hidden">' + jsondata[iCount].kitPV + '</td>';
                row += '<td class="hidden">' + jsondata[iCount].kitPrice + '</td>';
                row += '<td class="hidden">' + jsondata[iCount].kitDesc + '</td>';
                row += '</tr>';
                table += row;
            }
            $('#repMsg').html(table);
            //$('#example').dataTable().val(table);
        }
        function getKit(s) {
            $.ajax({
                type: "POST",
                url: "Getdata_member.asmx/GetKit",
                //Pass the "Count" parameter, via JSON object.
                data: "{kid:'" + s + "', kitType:'1'}",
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
            var table = '<option  value="0" >--Select Package--</option>';
            var jsonData = msg.d;
            for (var iCount = 0; iCount < jsonData.length; iCount++) {
                table += '<option value=' + jsonData[iCount].kID + '>' + jsonData[iCount].kitCode + '</option>';
            }
            $('#<%=ddlkit.ClientID%>').html(table);
        }



        //_______________________________________________ Print _________________________________________

        function callPrint() {
            w = window.open("printwelcome.htm?name=E-pin List", "", "location=0,status=1,scrollbars=1,width=1300,height=650");
            w.moveTo(0, 0);
        }

        //________________________________________________Cancel   _________________________________


    </script>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="Server">



<div class="app-content content">
  <div class="content-wrapper">

      <div class="content-header row">
      <div class="content-header-left col-md-6 col-12 mb-2 breadcrumb-new">
                   <h3 class="content-header-title mb-0 d-inline-block">Activate Account</h3>
        <div class="row breadcrumbs-top d-inline-block">
          <div class="breadcrumb-wrapper col-12">
            <ol class="breadcrumb">
			<li class="breadcrumb-item"><a href="default.aspx">Home</a></li>                   
              <li class="breadcrumb-item"><a href="#">Profile </a> </li>
              <li class="breadcrumb-item active"Activate Account</li>
            </ol>
          </div>
        </div>
      </div>
    </div>
      
      <div class="content-body"><!-- eCommerce statistic --> 
            <!-- Basic Horizontal Timeline -->
          <div class="row match-height">
          
          <div id="error_back" runat="server" class="col-md-12">
                <asp:Label ID="error_div" runat="server" Style="text-decoration: solid; color: white; font-size: small;"></asp:Label>
          </div>
          <div id="di" class="col-md-12 order-md-1" runat="server">
            <div class="card">
                <div class="card-head">
                <div class="card-header">
                    <h4 class="card-title"><i class="ft-file-text"></i> Package Details</h4>
                    <a class="heading-elements-toggle"><i class="la la-ellipsis-v font-medium-3"></i></a>
                    <div class="heading-elements">
                        <ul class="list-inline mb-0">
                            <li><a data-action="collapse"><i class="ft-minus"></i></a></li>
                            <li><a data-action="reload"><i class="ft-rotate-cw"></i></a></li>
                            <li><a data-action="expand"><i class="ft-maximize"></i></a></li>
                            <li><a data-action="download" onclick="tableToExcel('example', 'KYC-PIN List' , 'ALL LIST of KYC-PIN List ');"><i class="ft-download-cloud"></i></a></li>
                            <li><a data-action="printer" onclick="return callPrint();"><i class="ft-printer"></i></a></li>
                            <li><a data-action="close"><i class="ft-x"></i></a></li>
                        </ul>
                    </div>
                </div>

            </div>            

                <div class="card-content">
                     <div class="card-body card-bodyother">                   
                    <div class="widget">              
                        <div class="widget-body">
                            <div class="row">
                                <div class="col-md-6">
                                    <div class="control-group">
                                        <label class="control-label">
                                            <asp:Literal ID="Literal12" runat="server" Text="Select Product" />
                                        </label>
                                        <div class="controls">
                                            <asp:DropDownList ID="ddlkit" runat="server" CssClass="form-control" AutoPostBack="true" OnSelectedIndexChanged="ddlkit_SelectedIndexChanged"></asp:DropDownList>
                                        </div>
                                    </div>  
                                    </div>
                                <div class="col-md-6">
                                    <div class="control-group">
                                        <label class="control-label"><asp:Literal ID="Literal3" runat="server" Text="Price" /></label>
                                        <div class="controls">
                                        <asp:Label ID="lblKitPrice" runat="server" CssClass="form-control"></asp:Label>
                                        </div>
                                    </div>
                                </div>
                                
                            </div>
                            <div class="row hidden" style="margin-top:15px;">                                   
                                
                                
                                <div class="col-md-6 hidden">
                                    <div class="control-group">
                                    <label class="control-label">
                                        <asp:Literal ID="Literal4" runat="server" Text="GBV" />
                                    </label>
                                    <div class="controls">
                                        <asp:Label ID="lblInDirectIncome" runat="server" CssClass="form-control"></asp:Label>
                                    </div>
                                </div>
                                        
                                </div>
                            </div>
                                                                
                            <div class="row hidden" style="margin-top:15px;">                                   
                                <div class="col-md-6">
                                    <div class="control-group">
                                    <label class="control-label">
                                        <asp:Literal ID="Literal15" runat="server" Text="Direct Income % of 1 OUNCE" />
                                    </label>
                                    <div class="controls">
                                        <asp:Label ID="lbldirectIncome" runat="server" CssClass="form-control"></asp:Label>
                                    </div>
                                </div>
                                        
                                </div>    
                                <div class="col-md-6">
                                    <div class="control-group">
                                    <label class="control-label">
                                        <asp:Literal ID="Literal1" runat="server" Text="Binary Income % TGA" />
                                    </label>
                                    <div class="controls">
                                        <asp:Label ID="lblDailyPair" runat="server" CssClass="form-control"></asp:Label>
                                    </div>
                                </div>
                                </div>
                                
                            </div>
                                                               
                            <asp:HiddenField ID="hdfkit" runat="server" />

                             <div class="row hidden" style="margin-top:15px;">                                   
                                
                                 <div class="col-md-6">
                                    <div class="control-group">
                                        <label class="control-label">Payment Mode</label>
                                        <div class="controls">
                                            <asp:DropDownList ID="ddlPay" runat="server" CssClass="form-control">
                                                <asp:ListItem Text="-Select Payment Mode" Value="0"></asp:ListItem>
                                                <asp:ListItem Text="E-Pin" Value="E-Pin"></asp:ListItem>
                                                <asp:ListItem Text="Online Payment" Value="Online"></asp:ListItem>
                                            </asp:DropDownList>
                                        </div>
                                    </div>
                                </div>
                                 <div class="col-md-6">
                                    <div class="control-group">
                                        <label class="control-label">E-Pin Number</label>
                                        <div class="controls">
                                            <asp:TextBox ID="txtEpin" runat="server" CssClass="form-control"></asp:TextBox>
                                        </div>
                                    </div>
                                </div>
                                
                             </div>
                            <div class="row hidden" style="margin-top:15px;">
                                <div class="col-md-6">
                                    <div class="control-group">
                                        <label class="control-label">Refrence No</label>
                                        <div class="controls">
                                            <asp:TextBox ID="txtRefNo" runat="server" CssClass="form-control"></asp:TextBox>
                                        </div>
                                    </div>
                                </div>
                                <div class="col-md-6">
                                    <div class="control-group">
                                        <label class="control-label">Date</label>
                                        <div class="controls">
                                            <asp:TextBox ID="txtPayDate" runat="server" CssClass="form-control"></asp:TextBox>
                                        </div>
                                    </div>
                                </div>
                            </div>

                            <div class="row" style="margin-top:10px;">                                   
                                <div class="col-md-12">
                                    <div class="control-group">
                                        <label class="control-label">&nbsp;</label>
                                        <div class="controls">
                                            <asp:Button ID="btnstep2" runat="server" CssClass="btn btn-primary" TabIndex="33" Text="Proceed to by product" OnClick="btnstep2_Click" />
                                            </div>
                                    </div>
                                </div>
                            </div>
                            <div class="row" style="margin-top:10px;">                                   
                                <div class="col-md-12">
                                    <asp:GridView ID="GV" runat="server" AutoGenerateColumns="False" BackColor="White" BorderColor="#3366CC" BorderStyle="None" BorderWidth="1px" CellPadding="4" Width="100%">
                                        <Columns>
                                            <asp:BoundField HeaderText="Package" DataField="kitCode" />
                                            <asp:BoundField HeaderText="Price" DataFormatString="{0:f}" DataField="KitPrice" />
                                            
                                        </Columns>
                                        <FooterStyle BackColor="#99CCCC" ForeColor="#003399" />
                                        <HeaderStyle BackColor="#003399" Font-Bold="True" ForeColor="#CCCCFF" />
                                        <PagerStyle BackColor="#99CCCC" ForeColor="#003399" HorizontalAlign="Left" />
                                        <RowStyle BackColor="White" ForeColor="#003399" />
                                        <SelectedRowStyle BackColor="#009999" Font-Bold="True" ForeColor="#CCFF99" />
                                        <SortedAscendingCellStyle BackColor="#EDF6F6" />
                                        <SortedAscendingHeaderStyle BackColor="#0D4AC4" />
                                        <SortedDescendingCellStyle BackColor="#D6DFDF" />
                                        <SortedDescendingHeaderStyle BackColor="#002876" />
                                    </asp:GridView>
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
            
      <div class="col-md-12 order-md-1">
            <div class="card">
            <div class="card-head">
                <div class="card-header">
                    <h4 class="card-title"><i class="ft-file-text"></i> Current Package Details</h4>
                    <a class="heading-elements-toggle"><i class="la la-ellipsis-v font-medium-3"></i></a>
                    <div class="heading-elements">
                        <ul class="list-inline mb-0">
                            <li><a data-action="collapse"><i class="ft-minus"></i></a></li>
                            <li><a data-action="reload"><i class="ft-rotate-cw"></i></a></li>
                            <li><a data-action="expand"><i class="ft-maximize"></i></a></li>
                            <li><a data-action="download" onclick="tableToExcel('example', 'KYC-PIN List' , 'ALL LIST of KYC-PIN List ');"><i class="ft-download-cloud"></i></a></li>
                            <li><a data-action="printer" onclick="return callPrint();"><i class="ft-printer"></i></a></li>
                            <li><a data-action="close"><i class="ft-x"></i></a></li>
                        </ul>
                    </div>
                </div>

            </div>
            
            <div class="card-content">
                <div class="card-body card-bodyother">
                    <!-- Invoices List table -->
                    <div class="table-responsive">
                         <div class="widget-body" id="printT">
                        <table id="example" class="table table-striped table-bordered" style="width: 100%">
                            <thead>
                                <tr role="row">
                                    <th width="10%">
                                        <asp:Literal ID="Literal6" runat="server" Text="SL." />
                                    </th>
                                    <th width="10%">
                                        <asp:Literal ID="Literal7" runat="server" Text="Package" />
                                    </th>
                                    <th width="10%"  style="display: none;">
                                        <asp:Literal ID="Literal8" runat="server" Text="GBV" />
                                    </th>
                                    <th width="10%" style="display: none;">
                                        <asp:Literal ID="Literal9" runat="server" Text="Price" />
                                    </th>
                                    <th width="15%" class="hidden">
                                        <asp:Literal ID="Literal10" runat="server" Text="Type" />
                                    </th>
                                </tr>
                            </thead>
                            <tbody id="repMsg">
                            </tbody>

                        </table>
                    </div>
                        </div>
                    <!--/ Invoices table -->
                </div>
            </div>
            
            </div>
        </div>     
          
 </div>       
</div>

</asp:Content>

