<%@ Page Title="" Language="C#" MasterPageFile="~/BOA/AdminMaster.master" EnableEventValidation="false" AutoEventWireup="true" CodeFile="ModulePermission.aspx.cs" Inherits="BOA_ModulePermissions" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="Server">
       <link rel="stylesheet" type="text/css" href="../assets/gritter/css/jquery.gritter.css" />
    <link rel="stylesheet" type="text/css" href="../assets/uniform/css/uniform.default.css" />
    <link rel="stylesheet" type="text/css" href="../assets/chosen-bootstrap/chosen/chosen.css" />
    <link rel="stylesheet" type="text/css" href="../assets/bootstrap-daterangepicker/daterangepicker.css" />
    <link rel="stylesheet" href="../assets/data-tables/DT_bootstrap.css" />
    <script src="../js/uplodify/jquery.uploadify.js" type="text/javascript"></script>
    <link rel="stylesheet" href="../assets/data-tables/DT_bootstrap.css" />
    <link href="../assets/fancybox/source/jquery.fancybox.css" rel="stylesheet"/>
    <script src="../assets/chosen-bootstrap/chosen/chosen.jquery.min.js" type="text/javascript"></script>
    <link rel="stylesheet" type="text/css" href="../assets/chosen-bootstrap/chosen/chosen.css" />
    <link rel="stylesheet" type="text/css" href="../assets/uniform/css/uniform.default.css" />

     <script type="text/javascript">
        function checkPage(rptName, i, j, rptPage, chkmodule, chkpage) {
            var r = rptPage + "_ctl";
            var K;
            if (j < 10)
                K = "0" + j;
            else
                K = j;

            var s1 = document.getElementById(r + K + "_" + chkpage);
            if (s1.checked == true) {
                var s2 = document.getElementById(chkmodule);
                s2.checked = true;
            }
        }

        function checkModule(rptName, itemCount, rptPage, chkmodule, chkpage) {
            var s1 = document.getElementById(chkmodule);
            if (s1.checked == true) {
                for (i = 0; i < itemCount; i++) {
                    r = rptPage + "_ctl";
                    if (i <= 9) {
                        s2 = document.getElementById(r + "0" + i + "_" + chkpage);
                        s2.checked = true;
                    }
                    else {
                        s2 = document.getElementById(r + i + "_" + chkpage);
                        s2.checked = true;
                    }
                }
            }
            if (s1.checked == false) {
                for (i = 0; i < itemCount; i++) {
                    r = rptPage + "_ctl";
                    if (i <= 9) {
                        s2 = document.getElementById(r + "0" + i + "_" + chkpage);
                        s2.checked = false;
                    }
                    else {
                        s2 = document.getElementById(r + i + "_" + chkpage);
                        s2.checked = false;
                    }
                }
            }
        }
    </script>

</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="Server">
    <div class="main-content">
        <div class="breadcrumbs">
            <ul>
                <li><a href="#/" title="">Home</a></li>
                <li><a href="#/" title="">Dashboard</a></li>
            </ul>
        </div>
        <div class="heading-sec">
            <div class="row">
                <div class="col-md-4 column">
                    <div class="heading-profile">
                        <h2>User Permissions</h2>
                        <span>manage user permissions</span>
                    </div>
                </div>
                <div class="col-md-8 column" style="display:none;">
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

        <div class="panel-content ng-scope">
            <div id="main-content">
                    <!-- BEGIN PAGE HEADER-->
                   
                    <!-- END PAGE HEADER-->
                    <!--Enter Evoucher -->
                    <div id="errorDiv">
                    </div>
                    <div id="errorT" runat="server">
                    </div>
                    <div class="form-horizontal">
                        <div class="row-fluid">
                            <div id="error_Div2" runat="server">
                            </div>
                            <div id="error_bal">
                            </div>
                            <!-- Deposit In Account CONTENT -->
                            <asp:ScriptManager ID="sc1" runat="server">
                            </asp:ScriptManager>
                            <asp:UpdatePanel ID="up1" runat="server">
                                <ContentTemplate>
                                    <div class="row">
		<div class="col-md-12" >
			<div class="inbox-sec">
				<div class="row">
					
					<div class="col-sm-12">
						<div class="inbox-lists">
                                                <div class="inbox-action mainheading">
                                                    <h4>
                                                        <i class="fa fa-users"></i> Module Permissions</h4>
                                                </div>
                           
                                                <div class="mesages-lists">
                                                    <div id="searchDir" class="stepsForm sf-theme-red">
                                                        <div class="ng-pristine ng-valid">
                                                    <div class="row">
                                                        <div id="div_border_add" class="col-sm-6">
                                                            <label class="">
                                                                User Group</label>
                                                            <div class="sf_columns input-icon">
                                                                <asp:DropDownList ID="dropUserGroup" runat="server" AutoPostBack="True" OnSelectedIndexChanged="dropUserGroup_SelectedIndexChanged">
                                                                    <asp:ListItem Value="0">-- Select User Group --</asp:ListItem>
                                                                    <asp:ListItem Value="1">Back Office</asp:ListItem>
                                                                    <%--<asp:ListItem Value="101">Retail Outlet</asp:ListItem>--%>
                                                                    <%--<asp:ListItem Value="1001">FSO</asp:ListItem>--%>
                                                                </asp:DropDownList>
                                                            </div>
                                                        </div>
                                                        <div id="div3" class="col-sm-6">
                                                            <label class="">
                                                                Role</label>
                                                            <div class="sf_columns input-icon">
                                                                <asp:DropDownList ID="ddlrole" runat="server" AutoPostBack="True" OnSelectedIndexChanged="ddlrole_SelectedIndexChanged">
                                                                </asp:DropDownList>
                                                            </div>
                                                        </div>
                                                        <div id="div1" class="col-sm-6">
                                                            <label class="">
                                                                User Name</label>
                                                            <div class="sf_columns input-icon">
                                                                <asp:DropDownList ID="ddlUserName" runat="server" AutoPostBack="True" OnSelectedIndexChanged="ddlUserName_SelectedIndexChanged">
                                                                </asp:DropDownList>
                                                            </div>
                                                        </div>
                                                        <div id="div2" class="col-sm-6">
                                                            <label class="">
                                                                Group Permission</label>
                                                            <div class="sf-check input-icon">
                                                                <label>
                                                                <asp:CheckBox ID="chkGroupPermission" runat="server" AutoPostBack="True" OnCheckedChanged="chkGroupPermission_CheckedChanged" /><span></span>
                                                                </label>
                                                                    </div>
                                                        </div>
                                                        <asp:Label ID="Label1" Visible="false" runat="server" Text="Label"></asp:Label>
                                                        <table align="center" cellpadding="5" cellspacing="5" width="100%" style="margin-top: 42px;">
                                                            <tr>
                                                                <td>
                                                                    <table id="Table1" runat="server" style="width: 100%;" class="stepsForm sf-theme-red">
                                                                        <tr>
                                                                            <td colspan="3" align="center">
                                                                                <asp:Repeater ID="rptModule" runat="server" OnItemDataBound="rptModule_ItemDataBound">
                                                                                    <HeaderTemplate>
                                                                                        <table id="tblDataTables" class="table table-bordered table-hover dataTable" cellpadding="0"
                                                                                            cellspacing="0" style="width: 100%;">
                                                                                            <thead>
                                                                                            </thead>
                                                                                    </HeaderTemplate>
                                                                                    <ItemTemplate>
                                                                                        <tr class="bg_grey input_noborder">
                                                                                            <td class="sf-check" colspan="2">
                                                                                              <label>  <asp:CheckBox ID="chkmodule" Checked='<%#Eval("IsAccessible") %>' runat="server" /><span></span> </label>
                                                                                                <strong>
                                                                                                    <asp:Label ID="lblModule" Text='<%# Eval("title") %>' runat="server"></asp:Label>
                                                                                                </strong>
                                                                                                <asp:Label ID="lblModuleId" Text='<%# Eval("id") %>' Visible="false" runat="server"></asp:Label>
                                                                                            </td>
                                                                                          
                                                                                                <td colspan="2">
                                                                                                  
                                                                                                        <asp:Repeater ID="rptForm" runat="server">
                                                                                                            <ItemTemplate>
                                                                                                                <tr class="table-bordered">
                                                                                                                    <td class="sf-check">
                                                                                                                      <label>  <asp:CheckBox ID="chkpage" Checked='<%#Eval("IsPageAccessible") %>' runat="server" /> <span></span></label>
                                                                                                                    </td>
                                                                                                                    <td>
                                                                                                                        <asp:Label ID="lblForm" runat="server" Text='<%#Eval("title")%>'></asp:Label>
                                                                                                                    </td>
                                                                                                                    <td>
                                                                                                                        <asp:Label ID="lblpageid" Visible="false" runat="server" Text='<%#Eval("id")%>'></asp:Label>
                                                                                                                    </td>
                                                                                                                </tr>
                                                                                                            </ItemTemplate>
                                                                                                        </asp:Repeater>
                                                                                                   
                                                                                                </td>
                                                                                            </tr>
                                                                                        </tr>
                                                                                    </ItemTemplate>
                                                                                    <FooterTemplate>
                                                                                    </FooterTemplate>
                                                                                </asp:Repeater>
                                                                            </td>
                                                                        </tr>
                                                                    </table>
                                                                </td>
                                                            </tr>
                                                        </table>
                                                 


                                                        <div class="span12 center" align="center">
                                                            <button id="ImageButton1" type="button" class="btn btn-primary" runat="server" onserverclick="imgSubmit_Click">
                                                                <i class="icon-ok icon-white"></i>Submit</button>
                                                            <button id="ImageButton2" type="button" class="btn btn-danger" runat="server" onserverclick="imgClear_Click">
                                                                <i class="icon-remove icon-white"></i>Clear</button>
                                                        </div>
                                                        </tr> </table>
                                                    </div>
                                                            </div>
                                                        </div>
                                                   </div>
                                   
                                        </div>
                          </div>
                     </div> 

				</div>
                                    </div>
                                </ContentTemplate>
                            </asp:UpdatePanel>
                        </div>
                        <!-- END PAGE CONTAINER-->
                    </div>
                    <!-- END PAGE -->
                    <!-- END FOOTER -->
                    <!-- BEGIN JAVASCRIPTS -->
                    <!-- Load javascripts at bottom, this will reduce page load time -->
                    <!-- PAGE SPECIFIC JS ENDS -->
                    <!-- END JAVASCRIPTS -->
                </div>
            </div>
        </div>






    <style>
        tr.bg_grey.input_noborder {
    background: #6e6eff;
    color: #fff;
    padding: 14px;
}
         #tblDataTables td {
             padding:5px 20px;
    vertical-align:middle;
    }

        #tblDataTables .sf-check {
        width:150px;
        }

    </style>

    
   

</asp:Content>

