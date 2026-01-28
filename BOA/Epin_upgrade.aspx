<%@ Page Language="C#" AutoEventWireup="true" CodeFile="Epin_upgrade.aspx.cs" Inherits="BOA_upgradeAccount"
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
         $(document).ready(function () {
             upgradekitdetails();
             if (regno == null) {
                 window.location = "BOM/login.aspx";
             }
             else {
                 $('#Div_memberDetails').show();
                 $('#printT').show();
                 $('#tab1').show();        
                 
             }
         });
         /* filling data in table of kit details */

         function upgradekitdetails() {
            
             $.ajax({

                 type: "POST",
                 url: "../BOM/GetData_member.asmx/GetKitCombo",
                 data: "{kid:'" + <%=Session["Akid"].ToString() %> + "'}",
                 contentType: "application/json;charset=utf-8",
                 dataType: "json",
                 success: resetsuccess,
                 error: function (xhr, status, error) {
                     alert("hello");
                 }
             });
         }
         function resetsuccess(result) {
             var jsonData = result.d;
           
             if (jsonData.length > 0) {
                 $("#lbldirectIncome").html(jsonData[0].directIncome);
                 $("#lblkitdesc").html(jsonData[0].kitDesc);
                 $("#lblkitpv").html(jsonData[0].kitPV);
                 $("#lblkitprice").html(jsonData[0].kitPrice);    
                 $("#lblkitcode").html(jsonData[0].kitCode);    

            }
         }


    </script>
     <script>
        //________________________________________________ Check Epin  Availbility _________________________________


         function EpinValidate() {
             
            var epinnumber = $("#<%=txt_evoucherno.ClientID%>").val();
             var kitcode ='<%=Session["Akid"].ToString()%>';
             
            $.ajax({
                type: "POST",
                url: "../BOM/GetData_member.asmx/validateEpin",
                data: "{ epinnumber:'" + epinnumber + "', kid:'" + kitcode + "'}",
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                success: EpinnumberSuccess,
                error: function (xhr, status, error) {
                }

            });
        }
         function EpinnumberSuccess(Result) {
             
            
             var jsonData = Result.d;
           
            switch (Result.d) {
                case "true":
                    $('#div_border_Epin').removeClass().addClass("control-group success");
                    $('#span_id_Epin').removeClass("input-error tooltips input-warning tooltips").addClass("input-success tooltips");
                    $('#icon_id_Epin').removeClass("icon-warning-sign icon-exclamation-sign").addClass("icon-ok");
                    return false;
                    break;
                case "false":
                    $('#div_border_Epin').removeClass().addClass("control-group error");
                    $('#span_id_Epin').removeClass("input-warning tooltips input-success tooltips").addClass("input-error tooltips");
                    $('#icon_id_Epin').removeClass("icon-warning-sign icon-ok").addClass("icon-exclamation-sign");
                    return false;
                    break;
            }

        }
        //________________________________________________ Check Epin Code  Availbility _________________________________


        function EpincodeValidate() {
           
            var epinnumber = $("#<%=txt_evoucherno.ClientID%>").val();
            

            $.ajax({
                type: "POST",
                url: "../BOM/Getdata_member.asmx/CheckEpinCode",
                data: "{ epinCode:'" + epincode + "' ,  epinnumber:'" + epinnumber + "'}",
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                success: EpinCodeSuccess,
                error: function (xhr, status, error) {
                }

            });
        }
        function EpinCodeSuccess(Result) {
            var jsonData = Result.d;
            switch (Result.d) {
                case "true":
                    $('#div_border_Epin_Code').removeClass().addClass("control-group success");
                    $('#span_id_Epin_Code').removeClass("input-error tooltips input-warning tooltips").addClass("input-success tooltips");
                    $('#icon_id_Epin_Code').removeClass("icon-warning-sign icon-exclamation-sign").addClass("icon-ok");
                    return false;
                    break;
                case "false":
                    $('#div_border_Epin_Code').removeClass().addClass("control-group error");
                    $('#span_id_Epin_Code').removeClass("input-warning tooltips input-success tooltips").addClass("input-error tooltips");
                    $('#icon_id_Epin_Code').removeClass("icon-warning-sign icon-ok").addClass("icon-exclamation-sign");
                    return false;
                    break;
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
                        Activate Account <small></small>
                    </h3>
                    <ul class="breadcrumb">
                        <li><a href="Default.aspx"><i class="icon-home"></i></a><span class="divider">&nbsp;</span></li>
                        <li><a href="#">Epin Manager</a> <span class="divider">&nbsp;</span></li>
                        <li><a href="#">Activate account</a><span class="divider-last">&nbsp;</span></li>
                        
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
                                                <asp:Literal ID="Literal1" runat="server" Text="Kit Code" /></label>
                                            <div class="controls">
                                                <label id="lblkitcode" class="control-label">
                                                    0.00</label>
                                            </div>
                                        </div>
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
       
            <!-- eVoucher DETAILS -->
            <div class="row-fluid">
                <div class="span12">
                    <!-- BEGIN SAMPLE FORM widget-->
                    <div  class="widget">
                        <div class="widget-title">
                            <h4>
                                <i class="icon-credit-card"></i>e-PIN details</h4>
                            <span class="tools"><a href="javascript:;" class="icon-chevron-down"></a></span>
                        </div>
                        <div class="widget-body" id="tab1">
                            <div class="tab-pane active" >
                              <div id="errorDiv">
                                      <asp:Label ID="lblMsg" runat="server" align="center"></asp:Label>
                                        </div>
                                <h3>
                                    e-Pin Details</h3>
                                <div id="div_border_Epin" class="control-group">
                                    <!--Border Color-->
                                    <label class="control-label">
                                        e-Pin No. <span style="color: #ff0000">*</span>
                                    </label>
                                    <div class="controls input-icon">
                                        <!--Icon put within Textbox-->
                                        <asp:TextBox ID="txt_evoucherno" onkeyup="EpinValidate();" CssClass="span4 tooltips"
                                            runat="server" data-mask="999999999999999" data-placement="right" data-original-title="Enter Evoucher number"></asp:TextBox>
                                        <span id="span_id_Epin" data-original-title="please write a valid eVoucher Code.">
                                            <!--Tooltip-->
                                            <i id="icon_id_Epin"></i>
                                            <!--Icon-->
                                        </span>
                                    </div>
                                </div>
                               
                                <div class="form-actions clearfix">
                                    <br clear="all">
                                    <input type="submit" runat="server" id="btnsave"  class="btn btn-primary blue button-next" onclick="return EpinValidate();" value="Proceed" onserverclick="btnstep2_Click" />
                                     
                                    <asp:Button ID="Button1" runat="server" CssClass="btn btn-primary black button-next  "
                                        Text="Cancel" OnClick="btnstep3_Click" />

                                </div>
                            </div>
                        </div>
                    </div>
                    <!-- END SAMPLE FORM widget-->
                </div>
            </div>
            <!-- END eVoucher DETAILS -->
            <!-- PAYMENT DETAILS -->
            <!-- END PAYMENT DETAILS -->
            <!-- END FORM-->
            <!-- END PAGE CONTENT-->
        </div>
        <!-- END PAGE CONTAINER-->
    </div>

</asp:Content>
