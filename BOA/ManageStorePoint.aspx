<%@ Page Title="" Language="C#" MasterPageFile="~/BOA/AdminMaster.master" AutoEventWireup="true" CodeFile="ManageStorePoint.aspx.cs" Inherits="BOA_ManageStorePoints2" %>

<%@ Register Assembly="AjaxControlToolkit" Namespace="AjaxControlToolkit" TagPrefix="cc1" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="Server">
    <script src="https://ajax.googleapis.com/ajax/libs/jquery/3.3.1/jquery.min.js"></script>
    <script>
        $(function () {
            $("#<%=txtRefendDate.ClientID%>").datepicker();
        });
        $(function () {
            $("#<%=txtRefstartDate.ClientID%>").datepicker();
        });
    </script>

    <script language="javascript" type="text/javascript">
        function isNumberKey(evt) {
            var charCode = (evt.which) ? evt.which : event.keyCode
            if (charCode > 31 && (charCode < 44 || charCode > 57)) {
                alert("Please Enter Only Numeric Value:");
                return false;
            }

            return true;
        }

        function toggleDropDownList(source) {
            if (!source.checked) {
                document.getElementById('<%= ddllbw.ClientID %>').selectedindex == 0;
            }
            document.getElementById('<%= ddllbw.ClientID %>').disabled = !source.checked;
        }
    </script>
    <script type="text/javascript" charset="utf-8">
        //jQuery.fn.dataTableExt.oSort['string-case-asc'] = function (x, y) {
        //    return ((x < y) ? -1 : ((x > y) ? 1 : 0));
        //};

        //jQuery.fn.dataTableExt.oSort['string-case-desc'] = function (x, y) {
        //    return ((x < y) ? 1 : ((x > y) ? -1 : 0));
        //};

        $(document).ready(function () {
            hscroll = "useMinHeight";
            //$('#tblDataTables').dataTable({
            //    "bJQueryUI": true,
            //    "bProcessing": true,
            //    "sPaginationType": "full_numbers",
            //    "aaSorting": [[0, 'asc']],
            //    "aoColumnDefs": [
            //        { "sType": 'string-case', "aTargets": [13] }
            //    ],
            //    "aoColumns": [

            //        { "bSortable": false },
            //        { "bSortable": false },
            //        { "bSortable": false },
            //        { "bSortable": false },
            //        { "bSortable": false },
            //        { "bSortable": false },
            //        { "bSortable": false }, { "bSortable": false },
            //        { "bSortable": false },
            //        { "bSortable": false }, { "bSortable": false },
            //        { "bSortable": false },
            //        { "bSortable": false },

            //        //                                  { "bSortable": false },

            //    ]
            //});
            $('#example').dataTable();
        });
    </script>
    <script language="javascript" type="text/javascript">

        function validaterelated() {

            if (document.getElementById("ctl00_ContentPlaceHolder1_txtBrCode").value == "") {
                $('html, body').animate({ scrollTop: 0 }, '0.2');
                $('#errorDiv').show();
                $('#errorDiv').removeClass().addClass('alert alert-danger');
                $('#errorDiv').html("<button data-dismiss='alert' class='close'>×</button> <strong>Required , </strong>Enter Mini Franchisee Code!.");
                document.getElementById("ctl00_ContentPlaceHolder1_txtBrCode").focus();
                return false;
            }

            if (document.getElementById("ctl00_ContentPlaceHolder1_txtstoreName").value == "") {

                $('html, body').animate({ scrollTop: 0 }, '0.2');
                $('#errorDiv').show();
                $('#errorDiv').removeClass().addClass('alert alert-danger');
                $('#errorDiv').html("<button data-dismiss='alert' class='close'>×</button> <strong>Required , </strong>Enter Mini Franchisee Name!.");
                document.getElementById("ctl00_ContentPlaceHolder1_txtstoreName").focus();
                return false;
            }

            if (document.getElementById("ctl00_ContentPlaceHolder1_txtpasword").value == "") {
                $('html, body').animate({ scrollTop: 0 }, '0.2');
                $('#errorDiv').show();
                $('#errorDiv').removeClass().addClass('alert alert-danger');
                $('#errorDiv').html("<button data-dismiss='alert' class='close'>×</button> <strong>Required , </strong>Enter Password!.");
                //alert("Enter Password!!");
                document.getElementById("ctl00_ContentPlaceHolder1_txtpasword").focus();
                return false;
            }

            if (document.getElementById("ctl00_ContentPlaceHolder1_txtcontctperson").value == "") {

                $('html, body').animate({ scrollTop: 0 }, '0.2');
                $('#errorDiv').show();
                $('#errorDiv').removeClass().addClass('alert alert-danger');
                $('#errorDiv').html("<button data-dismiss='alert' class='close'>×</button> <strong>Required , </strong>Enter Contact Person Name!.");
                document.getElementById("ctl00_ContentPlaceHolder1_txtcontctperson").focus();
                return false;
            }

           

            if (document.getElementById("ctl00_ContentPlaceHolder1_ddlcountry").selectedIndex == 0) {

                $('html, body').animate({ scrollTop: 0 }, '0.2');
                $('#errorDiv').show();
                $('#errorDiv').removeClass().addClass('alert alert-danger');
                $('#errorDiv').html("<button data-dismiss='alert' class='close'>×</button> <strong>Required , </strong>Select Country!.");
                document.getElementById("ctl00_ContentPlaceHolder1_ddlcountry").focus();
                return false;
            }
            if (document.getElementById("ctl00_ContentPlaceHolder1_ddlstate").selectedIndex == 0) {

                $('html, body').animate({ scrollTop: 0 }, '0.2');
                $('#errorDiv').show();
                $('#errorDiv').removeClass().addClass('alert alert-danger');
                $('#errorDiv').html("<button data-dismiss='alert' class='close'>×</button> <strong>Required , </strong>Select State!.");
                document.getElementById("ctl00_ContentPlaceHolder1_ddlstate").focus();
                return false;
            }
            //if (document.getElementById("ctl00_ContentPlaceHolder1_ddldistrict").selectedIndex == 0) {

            //    alert("Select District !!");
            //    document.getElementById("ctl00_ContentPlaceHolder1_ddldistrict").focus();
            //    return false;
            //}
            if (document.getElementById("ctl00_ContentPlaceHolder1_ddlcity").value == "") {

                $('html, body').animate({ scrollTop: 0 }, '0.2');
                $('#errorDiv').show();
                $('#errorDiv').removeClass().addClass('alert alert-danger');
                $('#errorDiv').html("<button data-dismiss='alert' class='close'>×</button> <strong>Required , </strong>Enter City!.");
                document.getElementById("ctl00_ContentPlaceHolder1_ddlcity").focus();
                return false;
            }
            if (document.getElementById("ctl00_ContentPlaceHolder1_txtbxpincode").value == "") {

                $('html, body').animate({ scrollTop: 0 }, '0.2');
                $('#errorDiv').show();
                $('#errorDiv').removeClass().addClass('alert alert-danger');
                $('#errorDiv').html("<button data-dismiss='alert' class='close'>×</button> <strong>Required , </strong>Enter Pincode!.");
                document.getElementById("ctl00_ContentPlaceHolder1_txtbxpincode").focus();
                return false;
            }
             if (document.getElementById("ctl00_ContentPlaceHolder1_txtAddress").value == "") {

                $('html, body').animate({ scrollTop: 0 }, '0.2');
                $('#errorDiv').show();
                $('#errorDiv').removeClass().addClass('alert alert-danger');
                $('#errorDiv').html("<button data-dismiss='alert' class='close'>×</button> <strong>Required , </strong>Enter Address!.");
                document.getElementById("ctl00_ContentPlaceHolder1_txtAddress").focus();
                return false;
            }
            if (document.getElementById("ctl00_ContentPlaceHolder1_txtmobile").value == "") {

                $('html, body').animate({ scrollTop: 0 }, '0.2');
                $('#errorDiv').show();
                $('#errorDiv').removeClass().addClass('alert alert-danger');
                $('#errorDiv').html("<button data-dismiss='alert' class='close'>×</button> <strong>Required , </strong>Enter Mobile No!.");
                document.getElementById("ctl00_ContentPlaceHolder1_txtmobile").focus();
                return false;
            }
            //if (document.getElementById("ctl00_ContentPlaceHolder1_txttinno").value == "") {

            //    alert("Enter Tin No !!");
            //    document.getElementById("ctl00_ContentPlaceHolder1_txttinno").focus();
            //    return false;
            //}

        }
    </script>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="Server">
    <asp:ScriptManager ID="ScriptManager1" runat="server"></asp:ScriptManager>
    <div class="main-content">
        <div class="breadcrumbs">
            <ul>
                <li><a href="default.aspx" title="">Home</a></li>
                <li><a href="#" title="">Store Manager</a></li>
                <li><a href="#/" title="">Store</a></li>
            </ul>
        </div>
        <div class="heading-sec">
            <div class="row">
                <div class="col-md-4 column">
                    <div class="heading-profile">
                        <h2>Store</h2>
                        <span>Store List</span>
                    </div>
                </div>
                <div class="col-md-8 column">
                    <div class="top-bar-chart hidden">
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

                <div id="errorT" runat="server">
                </div>

                <div class="inbox-sec">
                    <div class="row">
                        <div class="col-sm-12" id="vendormanage">
                            <div id="errorDiv">
                            </div>
                            <div class="inbox-lists">
                                <div class="inbox-action mainheading">
                                    <div class="row">
                                        <div class="col-sm-6">
                                            <h4>
                                                <i class="fa fa-edit"></i>Manage Stock Point</h4>
                                        </div>
                                        <div class="col-sm-6">
                                            <div class="d-rightbuttonadd" style="margin-top: 6px;">
                                                <asp:Button ID="btCreate" Text="Add New" CssClass="btn btn-success"  runat="server" OnClick="Button1_Click" Style="width: auto !important" />
                                                <asp:Label ID="lblStatus" runat="server" ForeColor="#3E3EFF" CssClass="lblStatus" Font-Bold="true" Style="position: relative; top: 6px;" Visible="false"></asp:Label>
                                                <asp:ImageButton ID="ImageButton2" runat="server" ImageUrl="../Images/Excel-32-d.gif" OnClick="ImageButton1_Click" ToolTip="Export To Excel" Style="border-width: 0px; width: 20px; margin-left: 15px;" Visible="false" />
                                            </div>
                                        </div>
                                    </div>
                                </div>

                                <div class="mesages-lists">
                                    <div class="slimScrollDiv" style="position: relative; overflow: hidden; width: 100%;">
                                        <div class="row">
                                            <div class="col-sm-12">
                                                <div class="table-d">
                                                    <div class="table-responsive">
                                                        <div align="left" style="width: 100%">
                                                            <table border="0" cellpadding="0" cellspacing="0" width="100%">

                                                                <tr>
                                                                    <td align="center">
                                                                        <table id="FIELDSET1" runat="server" style="width: 100%; box-shadow: inset 0px 0px 0px #90B6D8; border-radius: 10px;"  >
                                                                            <tr style="display:none;">
                                                                                <td colspan="6" style="border-bottom: #389Bc5 1px solid;" class="tableHeading"><span style="color: rgb(2, 32, 56); font-family: Arial, sans-serif; font-size: 12px; font-style: normal; font-variant: normal; font-weight: bold; letter-spacing: normal; line-height: normal; orphans: auto; text-align: left; text-indent: 0px; text-transform: none; white-space: normal; widows: auto; word-spacing: 0px; -webkit-text-stroke-width: 0px; display: inline !important; float: none; background-color: rgb(255, 255, 255); font-size: 17px; font-weight: 100; padding-left: 8px; color: #4e4e4e;">
                                                                                    <asp:Label ID="manageHeading" runat="server"></asp:Label>
                                                                                </span>
                                                                                </td>
                                                                            </tr>
                                                                           
                                                                            <tr style="height: 50px;">
                                                                                <td align="right" width="19%">Stock Point Type<span style="color: red">*</span>
                                                                                </td>
                                                                                <td style="width: 1%; height: 32px" align="center">:
                                                                                </td>
                                                                                <td style="height: 32px" colspan="4" align="left" width="80%">
                                                                                    <asp:RadioButtonList ID="radlogid" AutoPostBack="true" RepeatDirection="Horizontal"
                                                                                        runat="server" OnSelectedIndexChanged="radlogid_SelectedIndexChanged" CssClass="inline-rb">
                                                                                        <asp:ListItem Selected="False" Value="2" width="20%"> Warehouse </asp:ListItem>
                                                                                        <asp:ListItem Selected="False" Value="3" width="20%"> CNF </asp:ListItem>
                                                                                        <asp:ListItem Selected="False" Value="1" width="20%"> Franchisee</asp:ListItem>
                                                                                        <asp:ListItem Selected="False" Value="4" width="20%"> SP </asp:ListItem>
                                                                                    </asp:RadioButtonList>
                                                                                </td>
                                                                            </tr>
                                                                       
                                                                            <tr id="TRParent" runat="server" visible="false">
                                                                                <td align="left" width="19%" style="padding-left: 40px;">CNF
                                                                                </td>
                                                                                <td style="width: 1%; height: 32px" align="center"></td>
                                                                                <td align="left" style="height: 32px" width="30%">
                                                                                    <asp:DropDownList ID="ddCNF" runat="server" Font-Size="12px" Width="172px" AutoPostBack="true"
                                                                                        OnSelectedIndexChanged="ddCNF_SelectedIndexChanged">
                                                                                    </asp:DropDownList>
                                                                                </td>
                                                                                <td align="left" id="F1" runat="server" style="width: 19%; height: 32px; padding-left: 40px;">Franchisee
                                                                                </td>
                                                                                <td style="height: 32px" align="center" width="1%" id="F2" runat="server"></td>
                                                                                <td align="left" style="height: 32px" width="30%" id="F3" runat="server">
                                                                                    <asp:DropDownList ID="ddFranchisee" runat="server" Font-Size="12px" Width="172px">
                                                                                    </asp:DropDownList>
                                                                                </td>
                                                                            </tr>

                                                                            <tr>
                                                                                <td align="left" width="19%" style="padding-left: 40px;">
                                                                                    <asp:Label ID="lbcode" runat="server" Font-Size="12px"></asp:Label><span style="color: red">*</span>
                                                                                </td>
                                                                                <td style="width: 1%; height: 32px" align="center"></td>
                                                                                <td align="left" style="height: 32px" width="30%">
                                                                                    <asp:TextBox ID="txtBrCode" runat="server" Width="158px" MaxLength="15" placeholder=""
                                                                                        onkeypress="return IsAlphaNumeric(event);" Font-Size="12px" ondrop="return false;"
                                                                                        onpaste="return false;" TabIndex="3" Style="text-transform: uppercase;" CssClass="form-control"></asp:TextBox>
                                                                                    <span id="error" style="color: Red; display: none">* Special Characters not allowed
                                                                                    </span>
                                                                                    <script type="text/javascript">
                                                                                        var specialKeys = new Array();
                                                                                        specialKeys.push(8); //Backspace
                                                                                        specialKeys.push(9); //Tab
                                                                                        specialKeys.push(46); //Delete
                                                                                        specialKeys.push(36); //Home
                                                                                        specialKeys.push(35); //End
                                                                                        specialKeys.push(37); //Left
                                                                                        specialKeys.push(39); //Right
                                                                                        function IsAlphaNumeric(e) {
                                                                                            var keyCode = e.keyCode == 0 ? e.charCode : e.keyCode;
                                                                                            var ret = ((keyCode >= 48 && keyCode <= 57) || (keyCode >= 65 && keyCode <= 90) || (keyCode >= 97 && keyCode <= 122) || (specialKeys.indexOf(e.keyCode) != -1 && e.charCode != e.keyCode));
                                                                                            document.getElementById("error").style.display = ret ? "none" : "inline";
                                                                                            return ret;
                                                                                        }
                                                                                    </script>
                                                                                </td>
                                                                                <td align="left" style="width: 19%; height: 32px; padding-left: 40px;">
                                                                                    <asp:Label ID="lblpointname" runat="server" Font-Size="12px"></asp:Label><span style="color: red">*</span>
                                                                                </td>
                                                                                <td style="height: 32px" align="center" width="1%"></td>
                                                                                <td align="left" style="height: 32px" width="30%">
                                                                                    <asp:TextBox ID="txtstoreName" runat="server" Width="158px" Font-Size="12px" onkeyup="this.value=txtstoreName.value.toUpperCase();"></asp:TextBox>
                                                                                </td>
                                                                            </tr>

                                                                            <tr id="TR1" runat="server">
                                                                                
                                                                                
                                                                            </tr>

                                                                            <tr>
                                                                                <td align="left" style="padding-left: 40px;" width="19%">Email ID<span style="color: red">*</span>
                                                                                </td>
                                                                                <td style="width: 1%; height: 32px" align="center"></td>
                                                                                <td align="left" style="height: 32px" width="30%">
                                                                                    <asp:TextBox ID="txtemail" runat="server" Width="158px" Font-Size="12px"></asp:TextBox>
                                                                                </td>

                                                                                <td align="left" width="19%" style="padding-left: 40px;">Address<span style="color: red">*</span>
                                                                                </td>
                                                                                <td align="center" style="width: 1%"></td>
                                                                                <td align="left" style="height: 32px" width="30%">
                                                                                    <asp:DropDownList ID="ddldistrict" runat="server" Width="172px" Font-Size="12px"
                                                                                        AutoPostBack="true" OnSelectedIndexChanged="ddldistrict_SelectedIndexChanged" Visible="false">
                                                                                    </asp:DropDownList>
                                                                                    <asp:TextBox ID="txtAddress" onkeyup="this.value=txtAddress.value.toUpperCase();"
                                                                                        runat="server" Height="45px" Width="158px" Font-Size="12px" TextMode="MultiLine"></asp:TextBox>
                                                                                </td>

                                                                            </tr>

                                                                            <tr>
                                                                                <td align="left" style="width: 19%; height: 32px; padding-left: 40px;">Password
                                                                                </td>
                                                                                <td style="height: 32px" align="center" width="1%"></td>
                                                                                <td align="left" style="height: 32px" width="30%">
                                                                                    <asp:TextBox ID="txtpasword" runat="server" TextMode="Password" Width="157px"></asp:TextBox>
                                                                                </td>
                                                                                
                                                                                <td align="left" width="19%" style="padding-left: 40px;">City<span style="color: red">*</span>
                                                                                </td>
                                                                                <td align="center" style="width: 1%">
                                                                                </td>
                                                                                <td align="left" style="height: 32px" width="30%">
                                                                                    <asp:TextBox ID="ddlcity" runat="server" onpaste="return false"  Width="158px" Font-Size="12px"></asp:TextBox>
                                                                                    
                                                                                </td>
                                                                            </tr>
                                                                            
                                                                            <tr>
                                                                                <td align="left" width="19%" style="padding-left: 40px;">Contact Person
                                                                                </td>
                                                                                <td style="width: 1%; height: 32px" align="center"></td>
                                                                                <td align="left" style="height: 32px" width="30%">
                                                                                    <asp:DropDownList ID="ddldtc" Enabled="false" runat="server" Font-Size="12px" Width="172px" Visible="false">

                                                                                        <asp:ListItem Value="1">Direct To Company</asp:ListItem>
                                                                                    </asp:DropDownList>
                                                                                    <asp:TextBox ID="txtcontctperson" Font-Size="12px" onkeyup="this.value=txtcontctperson.value.toUpperCase();"
                                                                                        runat="server" Width="158px"></asp:TextBox>
                                                                                </td>

                                                                                
                                                                                 <td align="left" style="height: 32px; font-size: 12px; padding-left: 40px;" width="19%">
                                                                                    State<span style="color: red">*</span>
                                                                                </td>
                                                                                <td style="height: 32px" align="center" width="1%"></td>
                                                                                <td align="left" style="width: 30%; height: 32px">
                                                                                    <asp:DropDownList ID="ddlstate" runat="server" Width="172px"
                                                                                        Font-Size="12px" OnSelectedIndexChanged="ddlstate_SelectedIndexChanged">
                                                                                    </asp:DropDownList>
                                                                                </td>
                                                                                
                                                                            </tr>

                                                                            <tr style="display: none;">
                                                                                <td align="left" width="19%" style="padding-left: 40px;">Pincode<span style="color: Red;">*</span>
                                                                                </td>
                                                                                <td align="center" style="width: 1%"></td>
                                                                                <td align="left" style="height: 32px" width="30%">sdasdsD
                                                                                </td>
                                                                                <td align="left" style="height: 32px; font-size: 12px; padding-left: 40px;" width="19%">Phone No.
                                                                                </td>
                                                                                <td align="center" width="1%"></td>
                                                                                <td align="left" style="height: 32px" width="30%">
                                                                                    <asp:TextBox ID="txtphone" runat="server" MaxLength="50" onpaste="return false" Font-Size="12px"
                                                                                        Width="158px" onkeypress="return isNumberKey(event)"></asp:TextBox>
                                                                                </td>
                                                                            </tr>

                                                                            <tr style="display: none;">
                                                                                <td align="left" width="19%" style="padding-left: 40px;">Mobile No.<span style="color: red">*</span>
                                                                                </td>
                                                                                <td style="width: 1%; height: 32px" align="center"></td>
                                                                                <td align="left" style="height: 32px" width="30%"></td>
                                                                                <td align="left" style="height: 32px; font-size: 12px; padding-left: 40px;" width="19%">Fax
                                                                                </td>
                                                                                <td align="center" width="1%"></td>
                                                                                <td align="left" style="height: 32px" width="30%">
                                                                                    <asp:TextBox ID="txtfax" runat="server" Width="158" Font-Size="12px" MaxLength="10"></asp:TextBox>
                                                                                </td>
                                                                            </tr>
                                                                            
                                                                            <tr>

                                                                                
                                                                                <td align="left" style="height: 32px; font-size: 12px; padding-left: 40px;" width="19%">Mobile No. <span style="color: Red;">*</span>
                                                                                </td>
                                                                                <td style="height: 32px" align="center" width="1%"></td>
                                                                                <td align="left" style="height: 32px" width="30%">
                                                                                    <asp:TextBox ID="txtmobile" runat="server" MaxLength="50" onpaste="return false"
                                                                                        Width="158px" Font-Size="12px" onkeypress="return isNumberKey(event)"></asp:TextBox>
                                                                                </td>
                                                                                <td align="left" style="height: 32px; font-size: 12px; padding-left: 40px;" width="19%">Zip Code<span style="color: red">*</span>
                                                                                </td>
                                                                                <td style="height: 32px" align="center" width="1%"></td>
                                                                                <td align="left" style="height: 32px" width="30%">
                                                                                    <asp:TextBox ID="txtbxpincode"  runat="server" Width="158px" Font-Size="12px"
                                                                                        MaxLength="6" onpaste="return false" onkeypress="return isNumberKey(event)"></asp:TextBox>
                                                                                </td>




                                                                                
                                                                            </tr>
                                                                            <tr>
                                                                                <td align="left" style="height: 32px; font-size: 12px; padding-left: 40px;" width="19%">Status
                                                                                </td>
                                                                                <td style="height: 32px" align="center" width="1%"></td>
                                                                                <td align="left" style="height: 30px;" width="20%">
                                                                                    <asp:RadioButtonList ID="RadioButtonList1" runat="server" RepeatDirection="Horizontal">
                                                                                        <asp:ListItem Selected="True" Value="1"><span style="margin-left: 5px;">Active</span></asp:ListItem>
                                                                                        <asp:ListItem Value="0"><span style=" margin-right: 20px;">Inactive</span></asp:ListItem>
                                                                                    </asp:RadioButtonList>
                                                                                </td>
                                                                                <td align="left" width="19%" style="padding-left: 40px;">Country<span style="color: red">*</span>
                                                                                </td>
                                                                                <td align="center" style="width: 1%"></td>
                                                                                <td align="left" style="height: 32px" width="30%">
                                                                                    <asp:DropDownList ID="ddlcountry" runat="server" Font-Size="12px" Width="172px" OnSelectedIndexChanged="ddlcountry_SelectedIndexChanged"
                                                                                        AutoPostBack="true">
                                                                                    </asp:DropDownList>
                                                                                </td>
                                                                            </tr>
                                                                            <tr>
                                                                                <td align="left" style="padding-left: 40px;" width="19%">Gst No
                                                                                </td>
                                                                                <td style="width: 1%; height: 32px" align="center"></td>
                                                                                <td align="left" style="height: 32px" width="30%">
                                                                                    <asp:TextBox ID="txttinno" runat="server" Width="158px" onkeyup="this.value=txtAddress.value.toUpperCase();"></asp:TextBox>
                                                                                </td>
                                                                                <td align="left" style="height: 32px; font-size: 12px; padding-left: 40px;" width="19%">
                                                                                </td>
                                                                                <td style="height: 32px" align="center" width="1%"></td>
                                                                                <td align="left" style="height: 32px" width="30%">
                                                                                    <asp:TextBox ID="txtcreval" runat="server" Width="158px" onkeypress="return isNumberKey(event)"
                                                                                        Text="0.00" Visible="false"></asp:TextBox>
                                                                                </td>
                                                                            </tr>

                                                                            <tr style="display: none;">
                                                                                <td align="left" style="padding-left: 40px;" width="19%" class="auto-style1">Delivery Comm.<span style="color: red">*</span>
                                                                                </td>
                                                                                <td align="center" class="auto-style2"></td>
                                                                                <td align="left" width="30%" class="auto-style1">
                                                                                    <asp:TextBox ID="txtcommission" runat="server" Width="158px" onkeypress="return isNumberKey(event)"
                                                                                        Text="0.00"></asp:TextBox>%
                                                                                </td>
                                                                                <td align="left" style="font-size: 12px; padding-left: 40px;" width="19%" class="auto-style1">Billing Value
                                                                                </td>
                                                                                <td align="center" width="1%" class="auto-style1"></td>
                                                                                <td align="left" width="30%" class="auto-style1">
                                                                                    <asp:TextBox ID="txtbillingValue" runat="server" Width="158px" onkeypress="return isNumberKey(event)"
                                                                                        Text="0.00"></asp:TextBox>
                                                                                </td>
                                                                            </tr>

                                                                            <tr style="display: none">
                                                                                <td align="left" style="padding-left: 40px;" width="19%">Referral ID<span style="color: red">*</span>
                                                                                </td>
                                                                                <td style="width: 1%; height: 32px" align="center"></td>
                                                                                <td align="left" style="height: 32px" width="30%">
                                                                                    <asp:TextBox ID="txtrefID" runat="server" Width="115px" Text="0" AutoPostBack="true" OnTextChanged="txtrefID_TextChanged"></asp:TextBox><asp:TextBox ID="txtcounter" Enabled="false" runat="server" Width="20%"></asp:TextBox>
                                                                                    <cc1:AutoCompleteExtender ID="AutoCompleteExtender1" runat="server" TargetControlID="txtrefID"
                                                                                        MinimumPrefixLength="1" EnableCaching="true" CompletionSetCount="10" CompletionInterval="1000"
                                                                                        UseContextKey="true" ServiceMethod="Getmember" CompletionListCssClass="completionList"
                                                                                        CompletionListHighlightedItemCssClass="itemHighlighted" CompletionListItemCssClass="listItem">
                                                                                    </cc1:AutoCompleteExtender>
                                                                                    <asp:HiddenField ID="hiddRegno" Value="0" runat="server" />
                                                                                </td>
                                                                                <td align="left" style="height: 32px; padding-left: 40px;" width="19%">Referral Name
                                                                                </td>
                                                                                <td style="height: 32px" align="center" width="1%"></td>
                                                                                <td align="left" style="height: 32px" width="30%">
                                                                                    <asp:TextBox ID="txtrefname" Font-Size="Smaller" Enabled="false" runat="server" Width="158px"></asp:TextBox>
                                                                                </td>
                                                                            </tr>

                                                                            <tr style="display: none;">
                                                                                <td align="left" style="font-size: 12px; padding-left: 40px;" width="19%">Referral Start Date<span style="color: red">*</span>
                                                                                </td>
                                                                                <td style="width: 1%; height: 32px" align="center"></td>
                                                                                <td align="left" style="height: 32px" width="30%">
                                                                                    <asp:TextBox ID="txtRefstartDate" runat="server" Width="158px"></asp:TextBox>                                                                                   
                                                                                </td>
                                                                                <td align="left" style="height: 32px; font-size: 12px; padding-left: 40px;" width="19%">Referral End Date
                                                                                </td>
                                                                                <td style="height: 32px" align="center" width="1%"></td>
                                                                                <td align="left" style="height: 32px" width="30%">
                                                                                    <asp:TextBox ID="txtRefendDate" runat="server" Width="158px"></asp:TextBox>                                                                                   
                                                                                </td>
                                                                            </tr>

                                                                            <tr id="trontinno" runat="server" style="visibility: hidden;">
                                                                                <td align="left" width="19%" style="padding-left: 40px;">Local Basket
                                                                                </td>
                                                                                <td style="width: 1%; height: 32px" align="center"></td>
                                                                                <td align="left" style="height: 32px" width="30%">
                                                                                    <asp:CheckBox ID="chklbw" runat="server" onclick="toggleDropDownList(this);" />
                                                                                </td>
                                                                                <td align="left" style="height: 32px; font-size: 12px; padding-left: 40px;" width="19%">Local Basket Warehouse
                                                                                </td>
                                                                                <td style="height: 32px" align="center" width="1%">
                                                                                    <span style="color: black"></span>
                                                                                </td>
                                                                                <td align="left" style="height: 32px" width="30%">
                                                                                    <asp:DropDownList ID="ddllbw" runat="server" Width="158" Enabled="false" Font-Size="12px">
                                                                                    </asp:DropDownList>
                                                                                </td>
                                                                            </tr>

                                                                            <tr>
                                                                                <td align="center" colspan="6"></td>
                                                                            </tr>
                                                                            <tr align="center">
                                                                                <td align="center" colspan="6" class="twobutton">
                                                                                    <asp:Button ID="btUpdate" Text="Update" CssClass="btn btn-success" OnClientClick="return validaterelated()" runat="server" OnClick="Button3_Click" Style="width: auto !important" />
                                                                                    <asp:Button ID="btSave" Text="Add" CssClass="btn btn-success" OnClientClick="return validaterelated()" runat="server" OnClick="btSave_Click" Style="width: auto !important" />
                                                                                    <asp:Button ID="Button4" Text="Cancel" CssClass="btn btn-danger" runat="server" OnClick="Button4_Click" Style="width: auto !important" />
                                                                                </td>
                                                                            </tr>
                                                                            <tr>
                                                                                <td align="center" colspan="6"></td>
                                                                            </tr>
                                                                        </table>
                                                                    </td>
                                                                </tr>
                                                                <tr>
                                                                    <td align="center">
                                                                        <table id="tblStateGrid" runat="server" style="width: 100%">
                                                                            <tr>
                                                                                <td align="center" style="width: 100%">
                                                                                    <asp:Label ID="lblMsg" runat="server" ForeColor="Red" EnableViewState="False"></asp:Label>
                                                                                </td>
                                                                            </tr>
                                                                        
                                                                            <tr>
                                                                                <td>
                                                                                    <asp:Repeater ID="StateGrid" runat="server" OnItemCommand="StateGrid_ItemCommand"
                                                                                        OnItemDataBound="StateGrid_ItemDataBound">
                                                                                        <HeaderTemplate>
                                                                                            <table id="example" cellpadding="0" cellspacing="0" class="table table-striped table-bordered" style="width: 100%;">
                                                                                                <thead>
                                                                                                    <tr>
                                                                                                        <th align="center" style="width: 2%">#
                                                                                                        </th>
                                                                                                        <th align="left" style="padding-left: 7px; width: 19%">Mini Franchisee Code
                                                                                                        </th>
                                                                                                        <th align="left" style="padding-left: 7px; width: 10%;">Password
                                                                                                        </th>
                                                                                                        <th align="left" style="padding-left: 7px; width: 11%">Mini Franchisee Center
                                                                                                        </th>
                                                                                                        <th align="right" style="padding-right: 7px; width: 10%; display:none">Store Type
                                                                                                        </th>
                                                                                                        <th align="left" style="padding-left: 7px; width: 8%">Contact Person
                                                                                                        </th>
                                                                                                        <th align="right" style="padding-right: 7px; width: 10%">Mobile
                                                                                                        </th>
                                                                                                        <th align="left" style="padding-left: 7px; width: 10%; display:none">Gstin No.
                                                                                                        </th>
                                                                                                        <th align="left" style="padding-left: 7px; width: 20%">Address
                                                                                                        </th>

                                                                                                        <th align="right" style="padding-left: 0px; width: 9%">Status
                                                                                                        </th>
                                                                                                        <th align="right" style="padding-left: 0px; width: 5%">Action
                                                                                                        </th>
                                                                                                    </tr>
                                                                                                </thead>
                                                                                        </HeaderTemplate>
                                                                                        <ItemTemplate>
                                                                                            <tr class="<%= DataUtility.RepeaterCurrentRowCssClass %> input_noborder">
                                                                                                <td style="width: 40px;">
                                                                                                    <%# Container.ItemIndex + 1 %>
                                                                                                </td>
                                                                                                <td style="width: 60px; word-break: break-word; display: none;">
                                                                                                    <asp:Label ID="lblrefid" runat="server">N/A</asp:Label>
                                                                                                    <asp:HiddenField ID="hidregno" runat="server" Value='<%# Eval("refregno")%>' />
                                                                                                </td>
                                                                                                <td style="width: 100px; word-break: break-word; display: none;">
                                                                                                    <asp:Label ID="Label1" runat="server" Text='<%# Eval("ParentName")%>'></asp:Label>
                                                                                                </td>
                                                                                                <td style="width: 89px; word-break: break-word; text-align: center;">
                                                                                                    <asp:Label ID="lblBrCode" runat="server" Text='<%# Eval("BrCode")%>'></asp:Label>
                                                                                                </td>
                                                                                                <td style="width: 160px; word-break: break-word; text-align: center;">
                                                                                                    <asp:Label ID="Label3" runat="server" ToolTip='<%# Eval("password")%>' Text="*****"></asp:Label>
                                                                                                </td>
                                                                                                <td style="width: 80px; word-break: break-word;">
                                                                                                    <asp:Label ID="Lblbrname" runat="server" Text='<%# Eval("BrName")%>'></asp:Label>
                                                                                                </td>
                                                                                                <td style="width: 100px; display:none; word-break: break-word;">
                                                                                                    <asp:Label ID="lblFranchisee" runat="server" Text='<%# Eval("Franchisee")%>'></asp:Label>
                                                                                                </td>
                                                                                                <td style="width: 100px; word-break: break-word;">
                                                                                                    <asp:Label ID="Lblcntctprson" runat="server" Text='<%# Eval("contactperson")%>'></asp:Label>
                                                                                                </td>
                                                                                                <td style="width: 170px; word-break: break-word;">
                                                                                                    <asp:Label ID="lblmobile" runat="server" Text='<%# Eval("mobileNo")%>'></asp:Label>
                                                                                                </td>
                                                                                                <td style="width: 20px; word-break: break-word;display:none;">
                                                                                                    <asp:Label ID="lbltinno" runat="server" Text='<%# Eval("TIN")%>'></asp:Label>
                                                                                                </td>
                                                                                                <td style="width: 160px; word-break: break-word;">
                                                                                                    <asp:Label ID="Lbladdress" runat="server" Text='<%# Eval("braddress")%>'></asp:Label>
                                                                                                </td>

                                                                                                <td style="width: 180px; word-break: break-word; display: none;">
                                                                                                    <asp:Label ID="lblcreval" runat="server" Text='<%# Eval("Creditvalue","{0:f}")%>'></asp:Label>
                                                                                                </td>
                                                                                                <td style="width: 180px; word-break: break-word; display: none;">
                                                                                                    <asp:Label ID="Label2" runat="server" Text='<%# Eval("BillingValues","{0:f}")%>'></asp:Label>
                                                                                                </td>
                                                                                                <td style="width: 90px; word-break: break-word;">
                                                                                                    <asp:Label ID="Lblisactive" runat="server" Text='<%# Eval("bractive")%>'></asp:Label>
                                                                                                </td>
                                                                                                <td style="width: 40px; word-break: break-word;">
                                                                                                    <asp:ImageButton ID="Ed1" runat="server" CommandArgument='<%# Eval("brid") %>' CommandName="Edit"
                                                                                                        ImageUrl="../Images/edit_inline.gif" />
                                                                                                </td>
                                                                                            </tr>
                                                                                        </ItemTemplate>
                                                                                        <FooterTemplate>
                                                                                            </tbody> </table>
                                                                                        </FooterTemplate>
                                                                                    </asp:Repeater>
                                                                                </td>
                                                                            </tr>
                                                                            <tr>
                                                                                <td>
                                                                                    <asp:GridView ID="GridView1" runat="server" Visible="false" AutoGenerateColumns="False"
                                                                                        ForeColor="#333333" HorizontalAlign="Center" Width="100%" PagerStyle-HorizontalAlign="Center"
                                                                                        PagerStyle-CssClass="repEven" ShowFooter="true">
                                                                                        <RowStyle CssClass="griditem" />
                                                                                        <Columns>
                                                                                            <asp:TemplateField HeaderText="S.No.">
                                                                                                <ItemTemplate>
                                                                                                    <%# Container.DataItemIndex+1 %>
                                                                                                </ItemTemplate>
                                                                                            </asp:TemplateField>
                                                                                            <asp:TemplateField HeaderText="Mini Franchisee Code">
                                                                                                <ItemTemplate>
                                                                                                    <%# Eval("BrCode")%>
                                                                                                </ItemTemplate>
                                                                                                <ItemStyle HorizontalAlign="Center" />
                                                                                            </asp:TemplateField>

                                                                                            <asp:TemplateField HeaderText="TIN/GRN No.">
                                                                                                <ItemTemplate>
                                                                                                    <%# Eval("TIN")%>
                                                                                                </ItemTemplate>
                                                                                                <ItemStyle HorizontalAlign="Center" />
                                                                                            </asp:TemplateField>
                                                                                            <asp:TemplateField HeaderText="Store Point Name">
                                                                                                <ItemTemplate>
                                                                                                    <%# Eval("BrName")%>
                                                                                                </ItemTemplate>
                                                                                                <ItemStyle HorizontalAlign="Center" />
                                                                                            </asp:TemplateField>
                                                                                            <asp:TemplateField HeaderText="Contact Person">
                                                                                                <ItemTemplate>
                                                                                                    <%# Eval("contactperson")%>
                                                                                                </ItemTemplate>
                                                                                                <ItemStyle HorizontalAlign="Center" />
                                                                                            </asp:TemplateField>
                                                                                            <asp:TemplateField HeaderText="Store Point Type">
                                                                                                <ItemTemplate>
                                                                                                    <%# Eval("Franchisee")%>
                                                                                                </ItemTemplate>
                                                                                                <ItemStyle HorizontalAlign="Right" />
                                                                                            </asp:TemplateField>
                                                                                            <asp:TemplateField HeaderText="Address">
                                                                                                <ItemTemplate>
                                                                                                    <%# Eval("braddress")%>
                                                                                                </ItemTemplate>
                                                                                                <HeaderStyle HorizontalAlign="center"></HeaderStyle>
                                                                                                <ItemStyle HorizontalAlign="center"></ItemStyle>
                                                                                            </asp:TemplateField>
                                                                                            <asp:TemplateField HeaderText="Mobile">
                                                                                                <ItemTemplate>
                                                                                                    <%# Eval("mobileNo")%>
                                                                                                </ItemTemplate>
                                                                                                <ItemStyle HorizontalAlign="Right" />
                                                                                            </asp:TemplateField>
                                                                                            <asp:TemplateField HeaderText="Fax">
                                                                                                <ItemTemplate>
                                                                                                    <%# Eval("fax")%>
                                                                                                </ItemTemplate>
                                                                                                <ItemStyle HorizontalAlign="Right" />
                                                                                            </asp:TemplateField>
                                                                                            <asp:TemplateField HeaderText="Email">
                                                                                                <ItemTemplate>
                                                                                                    <%# Eval("emailid")%>
                                                                                                </ItemTemplate>
                                                                                                <ItemStyle HorizontalAlign="Right" />
                                                                                            </asp:TemplateField>
                                                                                        </Columns>
                                                                                        <FooterStyle CssClass="repEven" />
                                                                                        <HeaderStyle CssClass="repHeader" Wrap="False" />
                                                                                        <RowStyle CssClass="repOdd" />
                                                                                        <AlternatingRowStyle CssClass="repEven" />
                                                                                    </asp:GridView>
                                                                                </td>
                                                                            </tr>
                                                                        </table>
                                                                    </td>
                                                                </tr>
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
                    </div>
                </div>
            </div>
        </div>
    </div>
    <style>
        #tblDataTables th {
        font-size: 13px;
    font-weight: 700;
    padding: 6px !important;
    text-align: center !important;
        }
    </style>
</asp:Content>