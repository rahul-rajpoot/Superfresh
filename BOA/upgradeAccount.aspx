<%@ Page Language="C#" AutoEventWireup="true" CodeFile="upgradeAccount.aspx.cs" Inherits="BOA_upgradeAccount" EnableViewState="true"
    MasterPageFile="~/BOA/adminDynamic.master" %>

<%--<%@ Register Src="~/BOM/UserControl/DistributorDetails.ascx" TagPrefix="UserControl"
    TagName="Distributor" %>--%>
    <asp:Content ID="content1" ContentPlaceHolderID="head" runat="server">
        <link href="../assets/fancybox/source/jquery.fancybox.css" rel="stylesheet" />
    <link rel="stylesheet" type="text/css" href="../assets/uniform/css/uniform.default.css" />
    <link rel="stylesheet" type="text/css" href="../assets/gritter/css/jquery.gritter.css" />
    <link href="http://ajax.googleapis.com/ajax/libs/jqueryui/1.8.1/themes/base/jquery-ui.css"
    rel="stylesheet" type="text/css" />
    <script type="text/javascript" src="http://ajax.googleapis.com/ajax/libs/jqueryui/1.8.1/jquery-ui.min.js"></script>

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
                 getKit('0');
             }
         });

         /* function created to validate user */
         /* Date:28/04/2015*/
         function userdetails() {
             var regno = '<%=  Session["MaxReg"] %>';
             $.ajax({
                 type: "POST",
                 url: "../BOM/GetData_member.asmx/Checkuser",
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
             if (jsondata =='1') {                 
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
                 $('#forge-errorDiv').html("Successful Upgrade to IBO Executive.");
                 $('#forge-errorDiv').show();
                 return false;
             }
             if (jsondata == '3') {
                 $('#<%=btnstep2.ClientID %>').attr('disabled', 'disabled');
                 $('html body').animate({ scrollTop: 0 }, 0.2);
                 $('#forge-errorDiv').removeClass().addClass(" alert alert-success");
                 $('#forge-errorDiv').html("Successful Upgrade to Professional IBO .");
                 $('#forge-errorDiv').show();
                 return false;
             }
             if (jsondata == '0') {
                 //$('#<%=btnstep2.ClientID %>').attr('disabled', 'disabled');
                  $('html body').animate({ scrollTop: 0 }, 0.2);
                  $('#forge-errorDiv').removeClass().addClass("alert alert-success");
                  $('#forge-errorDiv').html("Successful Upgrade to IBO Executive.");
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
                 url: "../BOM/GetData_member.asmx/upgradekitdetail",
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
                 row += '<td >' +(iCount+1)+'</td>';
                 row += '<td>' + jsondata[iCount].kitCode + '</td>';
                 row += '<td>' + jsondata[iCount].kitPV + '</td>';
                 row += '<td>' + jsondata[iCount].kitPrice + '</td>';
                 row += '<td>' + jsondata[iCount].kitDesc + '</td>';
                 row += '</tr>';
                 table += row;
             }
             $('#repMsg').html(table);
             //$('#example').dataTable().val(table);
         }


    </script>

    <script>
        function getKit(s) {
            $.ajax({
                type: "POST",
                url: "../BOM/Getdata_member.asmx/GetKitsell",
                data: "{kid:'" + s + "', kitType:'-1', loginid:'" + mloginid + "'}",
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
            var table = '<option  value="0" >--Select--</option>';
            var jsonData = msg.d;
            for (var iCount = 0; iCount < jsonData.length; iCount++) {
                table += '<option value=' + jsonData[iCount].kID + '>' + jsonData[iCount].kitCode + ' - ' + jsonData[iCount].kitPrice + '</option>';
            }
            $('#<%=selkit.ClientID%>').html(table);
        }
        //*************************************getselectedkitdetail()**********************
        function getselectedkitdetail(kid) {
            var a = $('#<%=selkit.ClientID%>').val();

            if (a == 0) {
                $("#lblkitcode").html('');
                $("#lblkitdesc").html('');
                $("#lblkitproduct").html('');
                $("#lblkitpv").html('');
                $("#lblkitprice").html('');
                $("#<%=lbltotalamount.ClientID%>").html(0.00);
                
            }
            else {

                $("#<%=kid.ClientID%>").val(a);
                $.ajax({
                    type: "POST",
                    url: "../BOM/Getdata_member.asmx/GetKitCombo",
                    data: "{kid:'" + kid + "', kitType:'0', loginid:'" + mloginid + "'}",
                    contentType: "application/json; charset=utf-8",
                    dataType: "json",
                    success: Functionselectedkitdetail,
                    error: function (xhr, status, error) {
                        alert(xhr.statusText);
                    }
                });
            }
        }
        function Functionselectedkitdetail(msg) {
            
            
            
            var jsonData = msg.d;
            if (jsonData.length > 0) {               
                $("#lbldirectIncome").html(jsonData[0].directIncome);
                $("#lblkitdesc").html(jsonData[0].kitDesc);
                $("#lblkitpv").html(jsonData[0].kitPV);
                $("#lblkitprice").html(jsonData[0].kitPrice);
                $("#<%=lbltotalamount.ClientID%>").html(jsonData[0].kitPrice);
                
            }
            else {
                $("#lbldirectIncome").html('');
                $("#lblkitdesc").html('');
                $("#lblkitproduct").html('');
                $("#lblkitpv").html('');
                $("#lblkitprice").html('');
                $("#<%=lbltotalamount.ClientID%>").html(0.00);
                
            }

                   }


           function Upgrade() {
               var kitid = $('#<%=selkit.ClientID%>').val();
                       var totalamt = $("#<%=lbltotalamount.ClientID%>").val();
                       var paymode = $("#<%=selpaymode.ClientID%>").val();
                       if (kitid == "0") {
                           alert("Please_select_Kit");
                           return false;
                       }
                       else if (parseFloat(totalamt) < 1) {
                           alert("Amount Cant be less then kit Price");
                           return false;
                       }
                       else if (paymode == "0") {
                           alert("Please Select Payment Mode");
                           return false;
                       }
                       else {
                           return true;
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
                    <h3 class="page-title">
                    <asp:Literal ID="Literal1" runat="server" Text="Activate Account" />
                         <small></small>
                    </h3>
                    <ul class="breadcrumb">
                        <li><a href="Default.aspx"><i class="icon-home"></i></a><span class="divider">&nbsp;</span></li>
                        <li><a href="#"> <asp:Literal ID="Literal2" runat="server" Text="Activate" /></a> <span class="divider">&nbsp;</span></li>
                        <li><a href="#"> <asp:Literal ID="Literal3" runat="server" Text="Activate Account" /></a><span class="divider-last">&nbsp;</span></li>
                        
                    </ul>
                </div>
            </div>
            <%-- <div class="row-fluid">
                <div class="span12">
                    <div class="widget">
                        <div class="widget-title">
                            <div class="span4 widget-title">
                                <h4 align="center">
                                    <asp:Label ID="lbl_totalevoucher" runat="server" Visible="false" Text=""></asp:Label>
                                </h4>
                            </div>
                            <div class="span4 widget-title">
                                <h4>
                                    <asp:Label ID="lbl_soldevoucher" runat="server" Visible="false" Text=""></asp:Label>
                                </h4>
                            </div>
                            <div class="span4 widget-title">
                                <h4>
                                    <asp:Label ID="lbl_freeevoucher" runat="server" Visible="false" Text=""></asp:Label>
                                </h4>
                            </div>
                        </div>
                    </div>
                </div>
            </div>--%>
            <!-- END PAGE HEADER-->
            <!-- BEGIN PAGE CONTENT-->
            <!-- BEGIN FORM-->
            <!-- USER DETAILS -->
            <div class="row-fluid">
                <div class="span12">
                    <div class="widget">
                        <div class="widget-title">
                            <h4>
                                <i class="icon-user"></i> <asp:Literal ID="Literal4" runat="server" Text="" /></h4>
                            <span class="tools"><a href="javascript:;" class="icon-chevron-down"></a></span>
                        </div>
                        <div id="forge-errorDiv">
                        </div>
                        <div id="Div_memberDetails" class="widget-body">
                           <%-- <UserControl:Distributor ID="Userdetails" runat="Server" />--%>
                        </div>
                    </div>    
                    <!-- END SAMPLE FORM widget-->
                </div>
            </div>
            <!-- END USER DETAILS -->
            <!--BEGIN UPGRADE DETAILS-->
          <div class="row-fluid">
                <div class="span12">
                    <!-- BEGIN SAMPLE FORM widget-->
                    <div  class="widget">
                        <div class="widget-title">
                            <h4>
                                <i class="icon-credit-card"></i> <asp:Literal ID="Literal5" runat="server" Text="Account Details" /></h4>
                            <span class="tools"><a href="javascript:;" class="icon-chevron-down"></a></span>
                        </div>
                        <div class="widget-body" id="printT" style="overflow-x:hidden">
                            <table class="table table-striped table-bordered table-advance table-hover" id="example">
                                <thead>
                                    <tr style="background-color: #F0F0F0">
                                        <th width="10%">
                                           <asp:Literal ID="Literal6" runat="server" Text="SL." />  
                                        </th>
                                        <th width="10%">
                                           <asp:Literal ID="Literal7" runat="server" Text="Kit Code" />   
                                        </th>
                                        <th width="10%">
                                           <asp:Literal ID="Literal8" runat="server" Text="PV" />
                                        </th>
                                        <th  width="10%">
                                           <asp:Literal ID="Literal9" runat="server" Text="Price" />  
                                        </th>
                                        <th width="15%">
                                            <asp:Literal ID="Literal10" runat="server" Text="Type" /> 
                                        </th>
                                    </tr>
                                </thead>
                                <tbody id="repMsg">
                              
                                </tbody>
                            </table>
                        </div>
                    </div>
                    <!-- END SAMPLE FORM widget-->
                </div>
            </div>
             <div id="di" class="span12" style="margin-left: 0px">
			 <div id="divselkit" class="span6" style="margin-left: 0px">
                    <!-- End In Account -->
                    <!-- Start Out Account -->
                    <div class="row-fluid">
                        <div class="widget">
                            <div class="widget-title">
                                <h4>
                                    <i class=" icon-money"></i> <asp:Literal ID="Literal11" runat="server" Text="Select Kit" /> :
                                </h4>
                                <span class="tools"><a href="javascript:;" id="A11" class="icon-chevron-down"></a>
                                </span>
                            </div>
                            <div class="widget-body">
                                <div class="form-horizontal">
                                    <div>
                                        <div class="control-group">
                                            <label class="control-label" style="width: 250px;">
                                               <asp:Literal ID="Literal12" runat="server" Text="Select Kit" />  </label>
                                            <div class="controls">
                                                <select id="selkit" runat="server" onchange="getselectedkitdetail(this.value)">
                                                </select>
                                            </div>
                                        </div>
                                        
             
                                    </div>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
                <div id="divkitdetail" class="span6">
                    <!-- End In Account -->
                    <!-- Start Out Account -->
                    <div class="row-fluid">
                        <div class="widget">
                            <div class="widget-title">
                                <h4>
                                    <i class=" icon-money"></i> <asp:Literal ID="Literal14" runat="server" Text="Kit detail" /> :
                                </h4>
                                <span class="tools"><a href="javascript:;" id="A1" class="icon-chevron-down"></a>
                                </span>
                            </div>
                            <div class="widget-body">
                                <div class="form-horizontal">
                                    <div>
                                        
                                        <div class="control-group">
                                            <label class="control-label">
                                                <asp:Literal ID="Literal16" runat="server" Text="Kit PV" /></label>
                                            <div class="controls">
                                                <label id="lblkitpv" class="control-label">
                                                    0.00</label>
                                            </div>
                                        </div>
                                        <div class="control-group">
                                            <label class="control-label">
                                                <asp:Literal ID="Literal17" runat="server" Text="Price" /> </label>
                                            <div class="controls">
                                                <label id="lblkitprice" class="control-label">
                                                    0.00</label>
                                            </div>
                                        </div>

                                        <div class="control-group">
                                            <label class="control-label">
                                               <asp:Literal ID="Literal15" runat="server" Text="Direct Income" />   </label>
                                            <div class="controls">
                                                <label id="lbldirectIncome" class="control-label">0.00</label>
                                            </div>
                                        </div>

                                        
                                    </div>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
				</div>
                <div class="row-fluid" id="Div1">
                    <div class="span12">
                        <div class="widget">
                            <div class="widget-title">
                                <h4>
                                    <i class="icon-list-ol"></i> <asp:Literal ID="Literal19" runat="server" Text="Upgrade Member" />
                                </h4>
                                <span class="tools"><a href="javascript:;" class="icon-download-alt element" runat="server" data-original-title="Download"
                                    data-toggle="tooltip" data-placement="top"></a><a href="javascript:;" class="icon-print element"
                                        data-original-title="Print" runat="server" onclick="callPrint();" data-toggle="tooltip" data-placement="top">
                                    </a><a href="javascript:;" class="icon-chevron-down"></a>
                                    <!--<a href="javascript:;" class="icon-remove"></a>-->
                                </span>
                            </div>
                            <div class="widget-body" style="min-height: 50px;">
                            <div>
                            <asp:Label runat="server" ID="lblMsg"></asp:Label>
                            </div>
                          <div class="span12">
                                <div class="span5">
                                    <div id="div_border_Epin" class="control-group">
                                        <!--Border Color-->
                                        <label class="control-label">
                                           <asp:Literal ID="Literal20" runat="server" Text="Total Amount" />  <span class="text-error">*</span></label>
                                        <div class="controls input-icon">
                                            <!--Icon put within Textbox-->
                                      <label id="lbltotalamount" runat="server">0.00</label>
                                           
                                        </div>
                                    </div>
                                </div>
                                <div class="span5">
                                    <div id="div2" class="control-group">
                                        <!--Border Color-->
                                        <label class="control-label">
                                          <asp:Literal ID="Literal21" runat="server" Text="Payment Mode" />   <span class="text-error">*</span></label>
                                        <div class="controls input-icon">
                                            <!--Icon put within Textbox-->
                                            <select id="selpaymode" runat="server">
                                                <option value="0">Select Payment Mode</option>
                                                <option value="1">E-Pin</option>
                                                <%--<option value="2">E-Wallet</option>
                                                <option value="3">Payment Gateway</option>--%>
                                            </select>
                                            <!--Icon--><span>
                                            </span>
                                        </div>
                                    </div>
                                </div>
                                </div>
                            </div>
                            <div class="widget-body" style="min-height: 50px;">
                                <div class="span12" style="text-align: center">
                                    <asp:HiddenField id="kid" runat="server"/>
                                    <asp:HiddenField id="ComboId" runat="server"/>
                                    <asp:HiddenField ID="Paymode" runat="server" />
                                    <asp:HiddenField ID="Total_amount"  runat="server" />
                                    <asp:ScriptManager ID="updatepanel2" runat="server"></asp:ScriptManager>
                                <asp:UpdatePanel runat="server" ID="updatepanel1"><ContentTemplate>
                                    <asp:Button runat="server" ID="btnUpgradeData" OnClick="UpgradeData" style="display:none" />
                                    </ContentTemplate></asp:UpdatePanel>
                                   <%-- <button class="btn btn-success" type="button" id="btnsubmit" onclick="javascrip:Upgrade();">
                                        <i class=" icon-plus icon-white"></i>Upgrade</button>--%>
                                      <asp:Button ID="btnstep2" runat="server" OnClientClick="return Upgrade();"
                                                CssClass="btn btn-primary blue button-next  " TabIndex="33" Text="Proceed"
                                                OnClick="btnstep2_Click" />
                                </div>
                            </div>
                        </div>
                    </div>
                    
                </div>
             <!--END upgrade details-->
            <!-- eVoucher DETAILS -->
            
            <!-- END eVoucher DETAILS -->
            <!-- PAYMENT DETAILS -->
            <!-- END PAYMENT DETAILS -->
            <!-- END FORM-->
            <!-- END PAGE CONTENT-->
        </div>
        <!-- END PAGE CONTAINER-->
    </div>

</asp:Content>
