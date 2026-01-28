<%@ Page Title="" Language="C#" MasterPageFile="~/BOA/AdminMaster.master" AutoEventWireup="true" CodeFile="Manageuser.aspx.cs" Inherits="BOA_Manageusers" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="Server">
    <script language="javascript" type="text/javascript">
        // <![CDATA[

        jQuery(document).ready(function () {
            $('#example').dataTable();
            $('#Second_divy').addClass('DisplayNone');
            $('#title_div').addClass('DisplayNone');
            $('#first_div1').addClass('DisplayNone');
            $('#Second_div').addClass('DisplayNone');
        });
        function VieContainer() {
            $('#Second_divy').removeClass('DisplayNone');
            $('#title_div').removeClass('DisplayNone');
            $('#first_div1').removeClass('DisplayNone');
            $('#Second_div').removeClass('DisplayNone');
        }

        function callPrint() {
            w = window.open("printwelcome.htm?Admin User List", "", "location=0,status=1,scrollbars=1,width=1000,height=650");
            w.moveTo(0, 0);
        }
        // ]]>
    </script>
    <style>
        .DisplayNone {
            display: none;
        }

        .Display {
            display: none;
        }
    </style>
    <script>
        function GetManageuser() {
            var errorText = '';

            var group = $("#Bankname").val();
            var name = $("#<%=Text1.ClientID%>").val();
            var usepass = $("#<%=txtaccountno.ClientID%>").val();
            var check = $("#<%=send_all_chk.ClientID%>").val();
            var role = $("#Select1").val();
            var usernam = $("#<%=txtbranchname.ClientID%>").val();
            var repass = $("#<%=txtAcc_name.ClientID%>").val();
            if (name == "") {
                errorText += " * <strong>Required ,</strong> " + '<%=  MSG.Show("Valid_Name")%>' + "<br>";
            }
            if (usepass == "") {
                errorText += " * <strong>Required ,</strong> " + '<%=  MSG.Show("Fill_Password")%>' + "<br>";
            }
            if (check == "") {
                errorText += " * <strong>Required ,</strong> " + '<%=  MSG.Show("Fill_checkbox")%>' + "<br>";
            }
            if (usernam == "") {
                errorText += " * <strong>Required ,</strong> " + '<%=  MSG.Show("Required_username")%>' + "<br>";
            }
            //         if (repass != usepass) {
            //             errorText += " * <strong>Required ,</strong> " + '<%=  MSG.Show("Fill_Repassword")%>' + "<br>";
            //         }
            if (errorText != '') {
                $('html, body').animate({ scrollTop: 0 }, '0.2');
                $('#errorDiv').html(' <button data-dismiss="alert"class="close">×</button>');
                $('#errorDiv').html(errorText);
                $('#errorDiv').addClass("alert alert-error");
                $('#errorDiv').show();
                return false;
            }
            else {
                $('#errorDiv').hide();
                return true;
            }

            return true;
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
                        <h2>Create Users</h2>
                        <span>Manage your users</span>
                    </div>
                </div>
                  <div class="col-md-4 column">
                <div id="errorDiv">
                                </div>
                                <div id="errorT" runat="server" visible="false">
                                    <button data-dismiss="alert" class="close">
                                        ×</button>
                                    <asp:Label ID="lblshow" runat="server"></asp:Label>
                                </div>
                                <div class="hidden" runat="server" id="first_div">
                                </div></div>
                <div class="col-md-8 column"style="display:none;">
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
            <asp:ScriptManager ID="spmanager" runat="server"></asp:ScriptManager>
            <!-- BEGIN PAGE -->
            <div id="main-content">
                <!-- BEGIN PAGE CONTAINER-->
              

                    <asp:UpdatePanel ID="up" runat="server">
                        <ContentTemplate>
                             <div class="row">
		<div class="col-md-12">
			<div class="inbox-sec">
				<div class="row">
					
					<div class="col-sm-12">
                            <div class="form-horizontal inbox-lists">
                                
                                <!-- EVOUCHER DETAILS -->
                               
                                            <div class="inbox-action mainheading" id="title_div">
                                                <h4>
                                                    <i class="fa fa-user"></i> Manage User</h4>
                                            </div>
                                <div class="mesages-lists">
                                            <div class="" id="first_div1">
                                                <div class="row">
                                                    <div id="searchDir" class="stepsForm sf-theme-red">
                                                        <div class="ng-pristine ng-valid">
                                                    <div class="col-sm-4">
                                                        <label class=" ">
                                                            User Group</label>
                                                        <div class="sf_columns">
                                                            <asp:DropDownList ID="Bankname" runat="server" class=" chosen" OnSelectedIndexChanged="Bankname_SelectedIndexChanged">
                                                                <asp:ListItem Value="0">-- Select User Group --</asp:ListItem>
                                                                <asp:ListItem Value="1" Selected="True">Back Office</asp:ListItem>
                                                            </asp:DropDownList>
                                                        </div>
                                                    </div>

                                                            <div class="col-sm-4">
                                                        <label class=" ">
                                                            Select Role</label>
                                                        <div class="sf_columns">
                                                            <asp:DropDownList ID="Select1" runat="server" class="chosen">
                                                                <asp:ListItem>usergroup1</asp:ListItem>
                                                                <asp:ListItem>usergroup1</asp:ListItem>
                                                            </asp:DropDownList>
                                                        </div>
                                                    </div>


                                                            
                                                    <div id="div1" class="col-sm-4">
                                                        <label class=" ">
                                                            Name</label>
                                                        <div class="sf_columns input-icon">
                                                            <asp:TextBox ID="Text1" runat="server"></asp:TextBox>
                                                            <span id="span1" data-original-title="Enter Valid Account Holder Name" class="tooltips">
                                                                <i id="i1"></i>
                                                        </div>
                                                    </div>
                                                    
                                                    
                       
                                                            <div id="div_border_bname" class="col-sm-4">
                                                        <label class=" ">
                                                            User Name</label>
                                                        <div class="sf_columns input-icon">
                                                            <asp:TextBox ID="txtbranchname" runat="server"></asp:TextBox>
                                                            <span id="span_id_bname" data-original-title="Enter Valid Branch Name" class="tooltips">
                                                                <i id="icon_id_bname"></i>
                                                        </div>
                                                    </div>
                                                                
                                                    <div id="div_border_accno" class="col-sm-4">
                                                        <label class=" ">
                                                            Password</label>
                                                        <div class="sf_columns input-icon">
                                                            <asp:TextBox ID="txtaccountno" TextMode="Password" runat="server"></asp:TextBox>
                                                            <span id="span_id_accno" data-original-title=" Accept only Digit" class="tooltips"><i
                                                                id="icon_id_accno"></i>
                                                        </div>
                                                    </div>
                                                    
                                                    <div id="div_border_ahn" class="col-sm-4">
                                                        <label class=" ">
                                                            Re-Password</label>
                                                        <div class="sf_columns input-icon">
                                                            <input type="password" runat="server" id="txtAcc_name" />
                                                            <span id="span_id_ahn" data-original-title="Enter Valid Account Holder Name" class="tooltips">
                                                                <i id="icon_id_ahn"></i>
                                                        </div>
                                                    </div>




                                                            <div class="col-sm-4" id="memberDiv_select">
                                                        <label class=" ">
                                                            Active</label>
                                                        <div class="sf-check">
                                                            <label>
                                                                <asp:CheckBox ID="send_all_chk" runat="server" /><span></span>
                                                            </label>
                                                        </div>
                                                    </div>
                                                       </div>
                                                        </div>
                                                </div>
                                            </div>
                                            <div class="stepsForm sf-theme-red" id="Second_divy">
                                                <div class="span12 center" align="center">
                                                    <asp:Label ID="lblmessage" runat="server" Style="color: #87BB33"></asp:Label>
                                                </div>
                                                <br clear="all">
                                            </div>
                                            <div class="stepsForm sf-theme-red" id="Second_div">
                                                <div class="span12 center" align="center">
                                                    <button runat="server" onserverclick="btn_update_Click" class="btn btn-success" type="button"
                                                        id="btn_update">
                                                        <i class="icon-cogs"></i><span>&nbsp;Add User</span></button>
                                                    <button runat="server" onserverclick="btn_updatere_Click" class="btn btn-success"
                                                        type="button" id="btn_updatere">
                                                        <i class="icon-cogs"></i><span>&nbsp;Update User</span></button>
                                                    <button runat="server" onserverclick="Button2_Click" class="btn btn-inverse" type="button"
                                                        id="Button2">
                                                        <i class="icon-remove icon-white"></i>cancel</button>
                                                </div>
                                                <br clear="all">
                                            </div>
                                      </div>
                            </div>
                       
                            </div>
                        </div>
                   

                        </div>
                      
            
              <div class="inbox-sec">


                <div class="row">
					
					<div class="col-sm-12">
						<div class="inbox-lists">
                                        <div class="inbox-action mainheading">
                                            <div class="row">
                                            <div class="col-sm-6">
                                            <h4>
                                                <i class="fa fa-list-ol"></i> User List
                                            </h4>
                                                </div>
                                            <div class="col-sm-6">
                                            <div class="d-rightbuttonadd">
                                                <button id="Button3" type="button" onclick="VieContainer();" class="btn btn-success">
                                                        <i class="fa fa-plus"></i> Add New
                                                    </button>
                                            </div>
                                                </div>
                                            </div>
                                        </div>
                    
                                        <asp:Label ID="lblmsg" runat="server"></asp:Label>
                        
                            <div class="mesages-lists">
								
								<div class="slimScrollDiv" style="position: relative; overflow: hidden; width: 100%;">
                              
                            
                            <div class="row">
                            <div class="col-sm-12">
                            <div class="table-d">

                                        <div class="table-responsive" id="printT">
                                          
                                            <div class="space15">
                                            </div>
                                            <asp:Repeater ID="rptCity" runat="server" OnItemCommand="rptCity_ItemCommand">
                                                <HeaderTemplate>
                                                    <table class="table table-striped table-bordered table-advance table-hover" id="example">
                                                        <thead>
                                                            <tr style="background-color: #EAEAEA; color: Black; font-weight: bold;">
                                                                <th>
                                                                    <i class="icon-list-ol"></i>
                                                                </th>
                                                                <th>
                                                                    <i class=" icon-tag"></i> Name
                                                                </th>
                                                                <th>
                                                                    <i class=" icon-user"></i> Userid
                                                                </th>
                                                                <th>
                                                                    <i class="icon-globe"></i> Role
                                                                </th>
                                                                <th>
                                                                    <i class="fa fa-lock"></i>
                                                                  Password
                                                                </th>
                                                                <th></th>
                                                            </tr>
                                                        </thead>
                                                </HeaderTemplate>
                                                <ItemTemplate>
                                                    <tr>
                                                        <td>
                                                            <%# Container.ItemIndex+1 %>
                                                            <asp:HiddenField ID="HiddenField1" runat="server" Value='<%# Eval("UserID") %>' />
                                                        </td>
                                                        <td>
                                                            <%#Eval("Name")%>
                                                        </td>
                                                        <td>
                                                            <%#Eval("UserName") %>
                                                        </td>
                                                        <td>
                                                            <%#Eval("RoleName")%>
                                                        </td>
                                                        <td>
                                                            <%#Eval("Password") %>
                                                        </td>
                                                        <td>
                                                            <asp:LinkButton ID="Ed1" runat="server" CommandArgument='<%# Eval("UserID") %>' OnClientClick="VieContainer();" CommandName="Edit"
                                                                Style="text-decoration: none;" Text="Edit"> <i class="icon-pencil"></i> Edit  </asp:LinkButton>
                                                            <asp:LinkButton ID="DE1" runat="server" CommandArgument='<%# Eval("UserID") %>' CommandName="Deactivate"
                                                                Style="text-decoration: none;" Text="Deactivate" OnClientClick="return confirm('Are you sure you want to deactivate this record?');">
                                                     <i class=" icon-lock"></i> Deactivate
                                                            </asp:LinkButton>
                                                            |
                                            <asp:LinkButton ID="A1" runat="server" CommandArgument='<%# Eval("UserID") %>' CommandName="Activate"
                                                Style="text-decoration: none;" Text="Activate" OnClientClick="return confirm('Are you sure you want to Activate this record?');">
                                                    <i class=" icon-unlock"></i> Activate
                                            </asp:LinkButton>|
                                            <asp:LinkButton ID="D1" runat="server" CommandArgument='<%# Eval("UserID") %>' CommandName="Delete"
                                                Style="text-decoration: none;" Text="Delete" OnClientClick="return confirm('Are you sure you want to Delete this record?');">
                                                    <i class="icon-remove"></i> Delete
                                            </asp:LinkButton>
                                                        </td>
                                                    </tr>
                                                </ItemTemplate>
                                                <FooterTemplate>
                                                    </tbody> </table>
                                                </FooterTemplate>
                                            </asp:Repeater>
                                            <asp:HiddenField ID="HfUid" runat="server" />
                                            <asp:HiddenField ID="HfEID" runat="server" />
                                        </div>
                            
                            
                                    </div>
                                </div>
                            </div>
                           

                        </ContentTemplate>
                    </asp:UpdatePanel>
                
                <!-- END PAGE CONTAINER-->
            </div>


        </div>
 </div>
     

   







</asp:Content>

