<%@ Page Title="" Language="C#" MasterPageFile="~/BOM/DynamicMember.master" MaintainScrollPositionOnPostback="true"
    AutoEventWireup="true" CodeFile="ComboSell.aspx.cs" Inherits="BOA_AutoShipProductList" %>

<%@ Register Assembly="AjaxControlToolkit" Namespace="AjaxControlToolkit" TagPrefix="cc1" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="Server">
    <link href="../assets/fancybox/source/jquery.fancybox.css" rel="stylesheet" />
    <link rel="stylesheet" type="text/css" href="../assets/gritter/css/jquery.gritter.css" />
    <link rel="stylesheet" type="text/css" href="../assets/uniform/css/uniform.default.css" />
    <link rel="stylesheet" type="text/css" href="../assets/chosen-bootstrap/chosen/chosen.css" />
    <link rel="stylesheet" type="text/css" href="../assets/bootstrap-datepicker/css/datepicker.css" />
    <link rel="stylesheet" href="../assets/data-tables/DT_bootstrap.css" />
    <script type="text/javascript" src="../assets/bootstrap-datepicker/js/bootstrap-datepicker.js"></script>
    <script type="text/javascript" src="../assets/bootstrap-daterangepicker/date.js"></script>
    <script type="text/javascript" src="../assets/bootstrap-daterangepicker/daterangepicker.js"></script>
    <script type="text/javascript" src="../assets/bootstrap-timepicker/js/bootstrap-timepicker.js"></script>
    <script src="../Controler%20JS/voucher_status.js" type="text/javascript"></script>
    <script src="../assets/bootstrap-inputmask/bootstrap-inputmask.min.js" type="text/javascript"></script>
    <style>
        .DisplayNone
        {
            display: none;
        }
        .style1
        {
            color: #FF0000;
        }
        .bacolor
        {
            background-color: Green;
        }
    </style>
    <script>
        //_________________________ Document Ready_____________
        var CurrencyCode = '<%= Session["CurrencyCode"] %>';
        var CurrencySymbol = '<%= Session["CurrencySymbol"] %>';
        var CurrencyRate = '<%= Session["CurrencyRate"] %>';
        $(document).ready(function () {
            $('#txtlabelshow').show();
            $('#tablecart').hide();
            $('#divshipping').hide();
        });
        //________________________________________________
        function showshipdetails() {
            $('#txtlabelshow').hide();
            $('#tablecart').hide();
            $('#divshipping').show();
        }
        function showcart() {
            $('#txtlabelshow').hide();
            $('#divshipping').hide();
            $('#tablecart').show();

        }
        function CheckValidation() {
            var errorText = '';

            if (document.getElementById("<%= txtaddressS.ClientID %>").value == "") {
                alert("Enter address !");
                document.getElementById("<%= txtaddressS.ClientID %>").focus();
                return false;
            }

            if (document.getElementById("<%= ddlstateS.ClientID %>").selectedIndex == 0) {
                alert("Please Select State!");
                document.getElementById("<%= ddlstateS.ClientID %>").focus();
                return false;
            }
            if (document.getElementById("<%= ddlDsistrictS.ClientID %>").selectedIndex == 0) {
                alert("Please Select District!");
                document.getElementById("<%= ddlDsistrictS.ClientID %>").focus();
                return false;
            }
            if (document.getElementById("<%= ddlcityS.ClientID %>").value == "") {
                alert("Enter City Name!");
                document.getElementById("<%= ddlcityS.ClientID %>").focus();
                return false;
            }
            if (document.getElementById("<%= txtpincodeS.ClientID %>").value == "") {
                alert("Please Enter Pin Code !");
                document.getElementById("<%= txtpincodeS.ClientID %>").focus();
                return false;
            }
            if (document.getElementById("<%= txtmobileS.ClientID %>").value == "") {
                alert("Please Enter mobile no.!");
                document.getElementById("<%= txtmobileS.ClientID %>").focus();
                return false;
            }
            if (document.getElementById("<%= txtemailS.ClientID %>").value == "") {
                alert("Please Enter email !");
                document.getElementById("<%= txtemailS.ClientID %>").focus();
                return false;
            }
            if (document.getElementById("<%= txtemailS.ClientID %>").value != "") {
                var email = document.getElementById("<%= txtemailS.ClientID %>").value;
                var reg = /^\w+([-+.']\w+)*@\w+([-.]\w+)*\.\w+([-.]\w+)*$/
                if (reg.test(email)) {

                }
                else {
                    alert("Please Enter valid email !");
                    document.getElementById("<%= txtemailS.ClientID %>").focus();
                    return false;
                }

            }
            if (document.getElementById("<%= DdlPaymode.ClientID %>").value == "0") {
                alert("Please Select Payment mode.!");
                document.getElementById("<%= DdlPaymode.ClientID %>").focus();
                return false;
            }
            if (document.getElementById("<%= txtpaymentdate.ClientID %>").value == "") {
                alert("Please Select Payment Date.!");
                document.getElementById("<%= txtpaymentdate.ClientID %>").focus();
                return false;
            }
            if (document.getElementById("<%= DdlPaymode.ClientID %>").value != "CREDITCARD") {
                if (document.getElementById("<%= txtrefno.ClientID %>").value == "") {
                    alert("Please Enter Refrence No. !");
                    document.getElementById("<%= txtrefno.ClientID %>").focus();
                    return false;
                }
                if (document.getElementById("<%= txtbankdetails.ClientID %>").value == "") {
                    alert("Please Enter Bank Name!");
                    document.getElementById("<%= txtbankdetails.ClientID %>").focus();
                    return false;
                }
            }
            if (document.getElementById("<%= txtremark.ClientID %>").value == "") {
                alert("Please Enter Remark !");
                document.getElementById("<%= txtremark.ClientID %>").focus();
                return false;
            }
        }
        function CheckValidation1() {
            var errorTexte = '';

            if (document.getElementById("<%= txtverifyemail.ClientID %>").value == "") {
                alert("Please Enter email !");
                document.getElementById("<%= txtverifyemail.ClientID %>").focus();
                return false;
            }
            if (document.getElementById("<%= txtverifyemail.ClientID %>").value != "") {
                var email = document.getElementById("<%= txtverifyemail.ClientID %>").value;
                var reg = /^\w+([-+.']\w+)*@\w+([-.]\w+)*\.\w+([-.]\w+)*$/
                if (reg.test(email)) {

                }
                else {
                    alert("Please Enter valid email !");
                    document.getElementById("<%= txtverifyemail.ClientID %>").focus();
                    return false;
                }
            }
        }
        function showpopcart() {
            GenPopUp();
        }
        //__________________   Popup __________________
        function GenPopUp() {

            $.gritter.add({

                // (string | mandatory) the heading of the notification
                title: 'New Product',
                // (string | mandatory) the text inside the notification
                text: 'New product  successfully added in your cart . ',
                // (string | optional) the image to display on the left
                image: '../CompanyImages/a.png',
                // (bool | optional) if you want it to fade out on its own or just sit there
                sticky: true,
                // (int | optional) the time you want it to be alive for before fading out
                time: ''
            });
        }
        //_________________________


        function Btn_BankPay_onclick() {

        }

    </script>
    <script>

        function Reset() {
            window.location = "Sell2.aspx";
        }
        function printXml() {

        }
       

    </script>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="Server">
    <asp:ScriptManager ID="ScriptManager1" runat="server">
    </asp:ScriptManager>
    <!-- BEGIN PAGE -->
    <div id="main-content">
        <!-- BEGIN PAGE CONTAINER-->
        <form id="fm134">
        <!--    <asp:UpdatePanel ID="UpdatePanel1" runat="server">
            <ContentTemplate>
	-->
        <div class="container-fluid">
            <!-- BEGIN PAGE HEADER-->
            <div class="row-fluid">
                <div class="span12">
                    <h3 class="page-title">
                        Product <small>Product Details</small>
                    </h3>
                    <ul class="breadcrumb">
                        <li><a href="Default.aspx"><i class="icon-home"></i></a><span class="divider">&nbsp;</span>
                        </li>
                        <li><a href="#">Purchase/Retails</a><span class="divider">&nbsp;</span></li>
                        <li><a href="#">Product Details</a><span class="divider-last">&nbsp;</span></li>
                        <li class="pull-right search-wrap"></li>
                    </ul>
                    <!-- END PAGE TITLE & BREADCRUMB-->
                </div>
            </div>
            <!-- END PAGE HEADER-->
            <!--Enter Evoucher -->
            <div id="errorDiv">
            </div>
            <div id="errorT" runat="server">
            </div>
            <%--Shoping Cart Start--%>
            <div class="row-fluid">
                <div class="span12">
                    <!-- BEGIN RECENT ORDERS PORTLET-->
                    <div class="widget hidden" id="CartDiv">
                        <div class="widget-title">
                            <h4>
                                <i class="icon-shopping-cart"></i>Product List</h4>
                            <span class="tools"><a href="javascript:;" class="icon-chevron-up"></a><a href="javascript:;"
                                class="icon-remove"></a></span>
                        </div>
                        <div class="widget-body">
                            <div class="space7">
                            </div>
                            <div class="clearfix">
                            </div>
                        </div>
                    </div>
                    <!-- END RECENT ORDERS PORTLET-->
                </div>
            </div>
            <%--Shoping Cart End--%>
            <!-- Product CONTENT -->
            <div class="row-fluid" runat="server" visible="false" id="txtlabelshow">
                <div class="span12">
                    <div class="widget">
                        <div class="widget-title">
                            <h4>
                                <i class="icon-edit"></i>Product Details</h4>
                            <span class="tools"><a href="javascript:;" id="A1" class="icon-chevron-down"></a>
                            </span>
                        </div>
                        <div class="alert alert-success" id="Div8" visible="false" runat="server">
                            <b>
                                <asp:Label ID="Label1" runat="server" Text="Product Add To Cart Successfully !!"></asp:Label></b></div>
                        <div class="widget-body" id="ManageProductBox">
                            <div class="widget-body  form-horizontal">
                                <div class="span6">
                                    <div id="div1" class="control-group" center>
                                        <asp:Image ID="imglogo" runat="server" />
                                    </div>
                                </div>
                                <div class="span6">
                                    <div id="div_border_bcode" class="control-group">
                                        <asp:Label ID="lblProductname" Font-Size="X-Large" Font-Bold="true" runat="server"></asp:Label>
                                    </div>
                                    <div id="div3" class="control-group">
                                        <label class="control-label">
                                            <asp:Label ID="lblcaption" runat="server"></asp:Label></label>
                                        <div class="controls input-icon">
                                            <asp:DropDownList ID="ddlcategory" runat="server" AutoPostBack="true" OnSelectedIndexChanged="ddlcategory_SelectedIndexChanged">
                                            </asp:DropDownList>
                                            <asp:Label ID="lblactualbv" Font-Size="9px" Font-Bold="true" runat="server"></asp:Label></div>
                                    </div>
                                    <div id="div12" class="control-group" style="line-height: 18px;">
                                        Description :
                                        <asp:Label ID="lblcombodesc" runat="server"></asp:Label>
                                    </div>
                                    <div id="div2" class="control-group">
                                        <hr />
                                        <div class="span10">
                                            <asp:DataList ID="DataList1" runat="server" Width="100%" CellPadding="0" CellSpacing="0"
                                                OnItemDataBound="DataList1_ItemDataBound">
                                                <ItemTemplate>
                                                    <asp:HiddenField ID="Hf_coid" runat="server" Value='<%# Eval("coid") %>' />
                                                    <table width="100%" cellpadding="0" cellspacing="0" style="border: 1px solid #7FB3CD;
                                                        font-family: Calibri; color: Gray;">
                                                        <tr>
                                                            <td height="10px" style="border-bottom: 1px solid gray; border-top: 1px solid gray;
                                                                background-color: #D9EDF7; color: #3A87AD;">
                                                                <table width="100%" cellpadding="0" cellspacing="0">
                                                                    <tr>
                                                                        <td width="25%" align="center">
                                                                            Price &nbsp; :
                                                                        </td>
                                                                        <td width="30%" align="left">
                                                                            <%= Session["CurrencySymbol"]%><%# Eval("price","{0:f}")%>
                                                                        </td>
                                                                        <td width="20%" align="center">
                                                                            B.V. &nbsp; :
                                                                        </td>
                                                                        <td width="25%" align="left">
                                                                            <%# Eval("BBV", "{0:f}")%>
                                                                        </td>
                                                                    </tr>
                                                                </table>
                                                            </td>
                                                        </tr>
                                                        <tr>
                                                            <td style="padding: 10px 0 10px 0;">
                                                                <asp:DataList ID="DataList2" runat="server" Width="100%">
                                                                    <ItemTemplate>
                                                                        <table width="100%" cellpadding="0" cellspacing="0">
                                                                            <tr>
                                                                                <td width="20%" style="padding-left: 40px;">
                                                                                    &nbsp;<%# Container.ItemIndex+1 %>
                                                                                </td>
                                                                                <td width="25%" style="padding-left: 15px;">
                                                                                    <%# Eval("catalogname")%>
                                                                                </td>
                                                                                <td align="center" width="5%">
                                                                                    :
                                                                                </td>
                                                                                <td width="25%">
                                                                                    <%= Session["CurrencySymbol"]%><%# Eval("BV_Price","{0:f}")%>&nbsp;&nbsp;<asp:Label
                                                                                        ID="Label1" runat="server" Text='<%# Eval("work") %>'></asp:Label>
                                                                                </td>
                                                                                <td width="25%" align="left">
                                                                                </td>
                                                                            </tr>
                                                                        </table>
                                                                    </ItemTemplate>
                                                                    <AlternatingItemStyle BackColor="#F1F1F1" />
                                                                </asp:DataList>
                                                            </td>
                                                        </tr>
                                                    </table>
                                                </ItemTemplate>
                                                <ItemStyle Width="100%" HorizontalAlign="Center" />
                                            </asp:DataList>
                                        </div>
                                    </div>
                                    <div id="div7" class="control-group">
                                        <hr id="hr1" runat="server" visible="false" />
                                        <asp:Label ID="catalog1" runat="server" Font-Size="Smaller"></asp:Label>
                                        <asp:GridView ID="GridView2" runat="server" AutoGenerateColumns="False" Visible="false"
                                            Font-Size="Smaller" Width="100%">
                                            <RowStyle HorizontalAlign="Center" Width="80%" Wrap="True" />
                                            <Columns>
                                                <asp:TemplateField HeaderText="Evoucher Amt">
                                                    <ItemTemplate>
                                                        <asp:Label ID="lblmrp" runat="server" Text='<%#Eval("mrp","{0:f}") %>'></asp:Label>
                                                        <asp:HiddenField ID="hf_stock" runat="server" Value='<%#Eval("qtyinstock")%>' />
                                                    </ItemTemplate>
                                                    <ItemStyle Width="20%" Height="8px" />
                                                </asp:TemplateField>
                                                <asp:TemplateField HeaderText="Enter No.">
                                                    <ItemTemplate>
                                                        <asp:TextBox ID="txtqty" Width="50px" OnTextChanged="lblmrp_TextChanged" onKeypress="if (event.keyCode &lt; 44 || event.keyCode &gt; 57 || event.keyCode==45 || event.keyCode==47) event.returnValue = false;"
                                                            AutoPostBack="true" runat="server" Text="0"></asp:TextBox>
                                                    </ItemTemplate>
                                                    <ItemStyle Width="20%" Height="8px" />
                                                </asp:TemplateField>
                                                <asp:TemplateField HeaderText="Amount">
                                                    <ItemTemplate>
                                                        <asp:Label ID="lblamount" runat="server"></asp:Label>
                                                    </ItemTemplate>
                                                    <ItemStyle Width="20%" Height="8px" />
                                                </asp:TemplateField>
                                            </Columns>
                                            <HeaderStyle Wrap="False" />
                                            <PagerSettings />
                                            <RowStyle />
                                            <AlternatingRowStyle />
                                        </asp:GridView>
                                        <hr id="hr2" runat="server" visible="false" />
                                        <asp:Label ID="catalog2" runat="server" Font-Size="Smaller"></asp:Label>
                                        <asp:GridView ID="GridView3" runat="server" AutoGenerateColumns="False" Visible="false"
                                            Font-Size="Smaller" Width="100%">
                                            <RowStyle HorizontalAlign="Center" Width="80%" Wrap="True" />
                                            <Columns>
                                                <asp:TemplateField HeaderText="Evoucher Amt">
                                                    <ItemTemplate>
                                                        <asp:Label ID="lblmrp" runat="server" Text='<%#Eval("mrp","{0:f}") %>'></asp:Label>
                                                        <asp:HiddenField ID="hf_stock" runat="server" Value='<%#Eval("qtyinstock")%>' />
                                                    </ItemTemplate>
                                                    <ItemStyle Width="20%" Height="8px" />
                                                </asp:TemplateField>
                                                <asp:TemplateField HeaderText="Enter No.">
                                                    <ItemTemplate>
                                                        <asp:TextBox ID="txtqty" Width="50px" OnTextChanged="lblmrp_TextChanged" onKeypress="if (event.keyCode &lt; 44 || event.keyCode &gt; 57 || event.keyCode==45 || event.keyCode==47) event.returnValue = false;"
                                                            AutoPostBack="true" runat="server" Text="0"></asp:TextBox>
                                                    </ItemTemplate>
                                                    <ItemStyle Width="20%" Height="8px" />
                                                </asp:TemplateField>
                                                <asp:TemplateField HeaderText="Amount">
                                                    <ItemTemplate>
                                                        <asp:Label ID="lblamount" runat="server"></asp:Label>
                                                    </ItemTemplate>
                                                    <ItemStyle Width="20%" Height="8px" />
                                                </asp:TemplateField>
                                            </Columns>
                                            <HeaderStyle Wrap="False" />
                                            <PagerSettings />
                                            <RowStyle />
                                            <AlternatingRowStyle />
                                        </asp:GridView>
                                        <hr id="hr3" runat="server" visible="false" />
                                        <asp:Label ID="catalog3" runat="server" Font-Size="Smaller"></asp:Label>
                                        <asp:GridView ID="GridView4" runat="server" AutoGenerateColumns="False" Visible="false"
                                            Font-Size="Smaller" Width="100%">
                                            <RowStyle HorizontalAlign="Center" Width="80%" Wrap="True" />
                                            <Columns>
                                                <asp:TemplateField HeaderText="Evoucher Amt">
                                                    <ItemTemplate>
                                                        <asp:Label ID="lblmrp" runat="server" Text='<%#Eval("mrp","{0:f}") %>'></asp:Label>
                                                        <asp:HiddenField ID="hf_stock" runat="server" Value='<%#Eval("qtyinstock")%>' />
                                                    </ItemTemplate>
                                                    <ItemStyle Width="20%" Height="8px" />
                                                </asp:TemplateField>
                                                <asp:TemplateField HeaderText="Enter No.">
                                                    <ItemTemplate>
                                                        <asp:TextBox ID="txtqty" Width="50px" OnTextChanged="lblmrp_TextChanged" onKeypress="if (event.keyCode &lt; 44 || event.keyCode &gt; 57 || event.keyCode==45 || event.keyCode==47) event.returnValue = false;"
                                                            AutoPostBack="true" runat="server" Text="0"></asp:TextBox>
                                                    </ItemTemplate>
                                                    <ItemStyle Width="20%" Height="8px" />
                                                </asp:TemplateField>
                                                <asp:TemplateField HeaderText="Amount">
                                                    <ItemTemplate>
                                                        <asp:Label ID="lblamount" runat="server"></asp:Label>
                                                    </ItemTemplate>
                                                    <ItemStyle Width="20%" Height="8px" />
                                                </asp:TemplateField>
                                            </Columns>
                                            <HeaderStyle Wrap="False" />
                                            <PagerSettings />
                                            <RowStyle />
                                            <AlternatingRowStyle />
                                        </asp:GridView>
                                        <hr id="hr4" runat="server" visible="false" />
                                        <asp:Label ID="catalog4" runat="server" Font-Size="Smaller"></asp:Label>
                                        <asp:GridView ID="GridView5" runat="server" AutoGenerateColumns="False" Visible="false"
                                            Font-Size="Smaller" Width="100%">
                                            <RowStyle HorizontalAlign="Center" Width="80%" Wrap="True" />
                                            <Columns>
                                                <asp:TemplateField HeaderText="Evoucher Amt">
                                                    <ItemTemplate>
                                                        <asp:Label ID="lblmrp" runat="server" Text='<%#Eval("mrp","{0:f}") %>'></asp:Label>
                                                        <asp:HiddenField ID="hf_stock" runat="server" Value='<%#Eval("qtyinstock")%>' />
                                                    </ItemTemplate>
                                                    <ItemStyle Width="20%" Height="8px" />
                                                </asp:TemplateField>
                                                <asp:TemplateField HeaderText="Enter No.">
                                                    <ItemTemplate>
                                                        <asp:TextBox ID="txtqty" Width="50px" OnTextChanged="lblmrp_TextChanged" onKeypress="if (event.keyCode &lt; 44 || event.keyCode &gt; 57 || event.keyCode==45 || event.keyCode==47) event.returnValue = false;"
                                                            AutoPostBack="true" runat="server" Text="0"></asp:TextBox>
                                                    </ItemTemplate>
                                                    <ItemStyle Width="20%" Height="8px" />
                                                </asp:TemplateField>
                                                <asp:TemplateField HeaderText="Amount">
                                                    <ItemTemplate>
                                                        <asp:Label ID="lblamount" runat="server"></asp:Label>
                                                    </ItemTemplate>
                                                    <ItemStyle Width="20%" Height="8px" />
                                                </asp:TemplateField>
                                            </Columns>
                                            <HeaderStyle Wrap="False" />
                                            <PagerSettings />
                                            <RowStyle />
                                            <AlternatingRowStyle />
                                        </asp:GridView>
                                        <hr id="hr5" runat="server" visible="false" />
                                        <asp:Label ID="catalog5" runat="server" Font-Size="Smaller"></asp:Label>
                                        <asp:GridView ID="GridView6" runat="server" AutoGenerateColumns="False" Visible="false"
                                            Font-Size="Smaller" Width="100%">
                                            <RowStyle HorizontalAlign="Center" Width="80%" Wrap="True" />
                                            <Columns>
                                                <asp:TemplateField HeaderText="Evoucher Amt">
                                                    <ItemTemplate>
                                                        <asp:Label ID="lblmrp" runat="server" Text='<%#Eval("mrp","{0:f}") %>'></asp:Label>
                                                        <asp:HiddenField ID="hf_stock" runat="server" Value='<%#Eval("qtyinstock")%>' />
                                                    </ItemTemplate>
                                                    <ItemStyle Width="20%" Height="8px" />
                                                </asp:TemplateField>
                                                <asp:TemplateField HeaderText="Enter No.">
                                                    <ItemTemplate>
                                                        <asp:TextBox ID="txtqty" Width="50px" OnTextChanged="lblmrp_TextChanged" onKeypress="if (event.keyCode &lt; 44 || event.keyCode &gt; 57 || event.keyCode==45 || event.keyCode==47) event.returnValue = false;"
                                                            AutoPostBack="true" runat="server" Text="0"></asp:TextBox>
                                                    </ItemTemplate>
                                                    <ItemStyle Width="20%" Height="8px" />
                                                </asp:TemplateField>
                                                <asp:TemplateField HeaderText="Amount">
                                                    <ItemTemplate>
                                                        <asp:Label ID="lblamount" runat="server"></asp:Label>
                                                    </ItemTemplate>
                                                    <ItemStyle Width="20%" Height="8px" />
                                                </asp:TemplateField>
                                            </Columns>
                                            <HeaderStyle Wrap="False" />
                                            <PagerSettings />
                                            <RowStyle />
                                            <AlternatingRowStyle />
                                        </asp:GridView>
                                    </div>
                                    <div id="div4" class="control-group">
                                        <hr />
                                        <label class="control-label">
                                            Amount</label>
                                        <div class="controls input-icon">
                                            <%= Session["CurrencySymbol"]%>
                                            <asp:TextBox ID="txtamount" runat="server" AutoPostBack="true" Width="160px"></asp:TextBox>
                                            BV:<asp:Label ID="Label3" Font-Size="11px" Font-Bold="true" runat="server"></asp:Label></div>
                                    </div>
                                    <br clear="all">
                                    <br clear="all">
                                    <div id="div5" class="control-group">
                                        <button id="ImageButton1" type="button" class="btn btn-primary" runat="server" onclick="Reset();">
                                            Continue Shopping</button>
                                        <asp:Button class="btn btn-success" type="button" ID="Button1" Enabled="false" runat="server"
                                            Text="Add To Cart" OnClick="btnadd_Click" OnClientClick="showpopcart();" />
                                        <button class="btn btn-danger" runat="server" type="button" id="btnviewcart" onserverclick="btnviewcart_Click">
                                            View Cart</button>
                                    </div>
                                </div>
                                <br clear="all">
                                <div class="alert alert-success" id="Div9" visible="false" runat="server">
                                    <b>
                                        <asp:Label ID="Label2" runat="server" Text="Product Add To Cart Successfully !!"></asp:Label></b></div>
                                <p align="center" id="progressbar">
                                </p>
                                <p align="center">
                                </p>
                            </div>
                        </div>
                    </div>
                </div>
                <!-- END Enter Evoucher -->
                <br clear="all">
                <div id="error_bal">
                </div>
                <!-- Deposit In Account CONTENT -->
            </div>
            <div class="row-fluid" runat="server" visible="false" id="tablecart">
                <div class="span12">
                    <div class="widget">
                        <div class="widget-title">
                            <h4>
                                <i class="icon-shopping-cart"></i>View Cart</h4>
                            <span class="tools"><a href="javascript:;" id="A4" class="icon-chevron-down"></a>
                            </span>
                        </div>
                        <div id="div6" class="widget-body">
                            <%--Cart Details Update or View Start --%>
                            <div class="row-fluid">
                                <asp:Repeater ID="Combo_rep" runat="server" Visible="false">
                                    <HeaderTemplate>
                                        <table class="table table-striped table-hover">
                                            <thead>
                                                <tr>
                                                    <th width="5%">
                                                        #
                                                    </th>
                                                    <th width="10%">
                                                        Company
                                                    </th>
                                                    <th class="hidden-480" width="17%">
                                                        Category
                                                    </th>
                                                    <th class="hidden-480" width="17%">
                                                        MRP
                                                    </th>
                                                    <th class="hidden-480" width="17%">
                                                        Enter No.
                                                    </th>
                                                    <th width="12%">
                                                        BV
                                                    </th>
                                                    <th width="12%">
                                                        Amount
                                                    </th>
                                                </tr>
                                            </thead>
                                            <tbody>
                                    </HeaderTemplate>
                                    <ItemTemplate>
                                        <tr>
                                            <td>
                                                <%# Container.ItemIndex+1 %>
                                            </td>
                                            <td class="hidden-480">
                                                <asp:Label ID="lblcompany" runat="server" Text='<%#Eval("catalogname")  %>'></asp:Label>
                                                <asp:HiddenField ID="hdf_pid" runat="server" Value='<%#Eval("coid")%>' />
                                                <asp:HiddenField ID="hf_company" runat="server" Value='<%#Eval("catalogid")%>' />
                                            </td>
                                            <td class="hidden-480">
                                                <asp:Label ID="lblcategory" runat="server" Text='<%#Eval("categoryname")  %>'></asp:Label>
                                                <asp:HiddenField ID="hf_category" runat="server" Value='<%#Eval("categoryid")%>' />
                                            </td>
                                            <td class="hidden-480">
                                                <asp:Label ID="txtmrp" CssClass="span3 tooltips" Text='<%#Eval("MRP")  %>' runat="server"></asp:Label>
                                            </td>
                                            <td class="hidden-480">
                                                <asp:Label ID="txtqty" CssClass="span3 tooltips" Text='<%#Eval("Qty")  %>' runat="server"></asp:Label>
                                            </td>
                                            <td class="hidden-480">
                                                <asp:Label ID="lblbv" CssClass="span3 tooltips" Text='<%#Eval("BV")  %>' runat="server"></asp:Label>
                                            </td>
                                            <td>
                                                <asp:Label ID="lblamount" runat="server" Text='<%#Eval("Amount")  %>'></asp:Label>
                                            </td>
                                        </tr>
                                    </ItemTemplate>
                                    <FooterTemplate>
                                        </tbody> </table>
                                    </FooterTemplate>
                                </asp:Repeater>
                            </div>
                            <div class="space20">
                            </div>
                            <div class="row-fluid">
                                <div class="span4 invoice-block pull-right">
                                    <ul class="unstyled amounts">
                                        <li><strong>Sub - Total amount :</strong>
                                            <%= Session["CurrencySymbol"]%>
                                            <asp:Label ID="lblsubtotal" runat="server" Text="0.00"></asp:Label>
                                            <strong>
                                                <%= Session["CurrencyCode"]%></strong> </li>
                                        <li><strong>Total BV :</strong>
                                            <%= Session["CurrencySymbol"]%>
                                            <asp:Label ID="Label5" runat="server" Text="0.00"></asp:Label>
                                            <strong>
                                                <%= Session["CurrencyCode"]%></strong> </li>
                                        <li><strong>Discount :</strong>
                                            <%= Session["CurrencySymbol"]%>
                                            <asp:Label ID="lbl_discount" runat="server" Text="0.00"></asp:Label>
                                            <strong>
                                                <%= Session["CurrencyCode"]%></strong> </li>
                                        <li><strong>TAX :</strong>
                                            <%= Session["CurrencySymbol"]%>
                                            <asp:Label ID="lvlvat" runat="server" Text="0.00"></asp:Label>
                                            <strong>
                                                <%= Session["CurrencyCode"]%></strong> </li>
                                        <li><strong>Grand Total :</strong>
                                            <%= Session["CurrencySymbol"]%>
                                            <asp:Label ID="lbl_Grandtotal" runat="server" Text="0.00"></asp:Label>
                                            <strong>
                                                <%= Session["CurrencyCode"]%></strong> </li>
                                    </ul>
                                </div>
                            </div>
                            <br clear="all">
                            <div class="alert alert-error" id="Div10" visible="false" runat="server">
                                <b>
                                    <asp:Label ID="Label4" runat="server" Text="Cart is empty please purchase atleast one combo !!"></asp:Label></b></div>
                            <div class="space20">
                            </div>
                            <div class="row-fluid">
                                <div class="span4 invoice-block pull-right">
                                    <asp:HiddenField ID="hf1" runat="server" />
                                    <button id="Button3" type="button" class="btn btn-primary" runat="server" onclick="Reset();">
                                        Shop More</button>
                                    <button class="btn btn-danger" runat="server" type="button" id="btnpayment" onserverclick="btnpayment_Click">
                                        <i class="icon-ok icon-white"></i>Payment</button>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
            <div id="divbillto" runat="server" visible="false" class="row-fluid">
                <div class="span12">
                    <div class="widget">
                        <div class="widget-title">
                            <h4>
                                <i class="icon-money"></i>Bill To</h4>
                            <span class="tools"><a href="javascript:;" id="A2" class="icon-chevron-down"></a>
                            </span>
                        </div>
                        <div id="Div15" runat="server" class="widget-body">
                            <div class="form-horizontal">
                                <div class="span6">
                                    <div class="control-group">
                                        <label class="control-label">
                                            Address</label>
                                        <div class="controls input-icon">
                                            <!--Icon put within Textbox-->
                                            <asp:TextBox ID="txtaddress" CssClass="span10 tooltips" runat="server" data-placement="right"
                                                data-original-title="Enter Address" Enabled="false" TextMode="MultiLine"></asp:TextBox>
                                            <span id="span1_address" data-original-title="please write a valid Addrress">
                                                <!--Tooltip-->
                                                <i id="i1_address"></i>
                                                <!--Icon-->
                                        </div>
                                    </div>
                                    <div class="control-group">
                                        <label class="control-label">
                                            Select District</label>
                                        <div class="controls">
                                            <asp:DropDownList ID="ddlDsistrict" runat="server" CssClass="span10 tooltips" Enabled="false"
                                                data-placement="right" data-original-title="Select District" AutoPostBack="True">
                                            </asp:DropDownList>
                                        </div>
                                    </div>
                                    <div class="control-group">
                                        <label class="control-label">
                                            Pin Code</label>
                                        <div class="controls input-icon">
                                            <!--Icon put within Textbox-->
                                            <asp:TextBox ID="txtpincode" data-mask="999999" placeholder="Enter 6 digit" CssClass="span10   tooltips"
                                                runat="server" Enabled="false" data-placement="right" data-original-title="Enter Pincode"></asp:TextBox>
                                            <span id="span1_pin" data-original-title="please write a valid Pin">
                                                <!--Tooltip-->
                                                <i id="i1_pin"></i>
                                                <!--Icon-->
                                        </div>
                                    </div>
                                    <div class="control-group">
                                        <label class="control-label">
                                            Mobile No.</label>
                                        <div class="controls input-icon">
                                            <!--Icon put within Textbox-->
                                            <asp:TextBox ID="txtmobileno" placeholder="Enter Mobile" CssClass="span10   tooltips"
                                                runat="server" data-placement="right" Enabled="false" data-original-title="Enter mobile no."></asp:TextBox>
                                            <span id="span3" data-original-title="please write a valid mobile">
                                                <!--Tooltip-->
                                                <i id="i3"></i>
                                                <!--Icon-->
                                        </div>
                                    </div>
                                </div>
                                <div class="span6">
                                    <div class="control-group">
                                        <label class="control-label">
                                            Select State</label>
                                        <div class="controls">
                                            <asp:DropDownList ID="ddlstate" runat="server" CssClass="span10 tooltips" Enabled="false"
                                                data-placement="right" data-original-title="Select Sate" AutoPostBack="True">
                                            </asp:DropDownList>
                                        </div>
                                    </div>
                                    <div class="control-group">
                                        <label class="control-label">
                                            Enter City</label>
                                        <div class="controls input-icon">
                                            <asp:TextBox ID="ddlcity" runat="server" placeholder="Enter City" CssClass="span10 tooltips"
                                                Enabled="false">
                                            </asp:TextBox>
                                        </div>
                                    </div>
                                    <div class="control-group">
                                        <label class="control-label">
                                            Email</label>
                                        <div class="controls input-icon">
                                            <!--Icon put within Textbox-->
                                            <asp:TextBox ID="txtemail" data-mask="999999" CssClass="span10   tooltips" runat="server"
                                                data-placement="right" Enabled="false" data-original-title="Enter email"></asp:TextBox>
                                            <span id="span4" data-original-title="please write a valid email">
                                                <!--Tooltip-->
                                                <i id="i4"></i>
                                                <!--Icon-->
                                        </div>
                                    </div>
                                </div>
                                <br clear="all">
                            </div>
                            <div id="Div20">
                            </div>
                        </div>
                    </div>
                </div>
            </div>
            <div id="divshipto" runat="server" visible="false" class="row-fluid">
                <div class="span12">
                    <div class="widget">
                        <div class="widget-title">
                            <h4>
                                <i class="icon-money"></i>Ship To</h4>
                            <span class="tools"><a href="javascript:;" id="A5" class="icon-chevron-down"></a>
                            </span>
                            <asp:CheckBox ID="checktosameship" runat="server" AutoPostBack="true" Text="Same as billing address"
                                OnCheckedChanged="checktosameship_CheckedChanged" />
                        </div>
                        <div id="Div16" runat="server" class="widget-body">
                            <div class="form-horizontal">
                                <div class="span6">
                                    <div class="control-group">
                                        <label class="control-label">
                                            Address<span class="style1">*</span></label>
                                        <div class="controls input-icon">
                                            <!--Icon put within Textbox-->
                                            <asp:TextBox ID="txtaddressS" CssClass="span10 tooltips" runat="server" data-placement="right"
                                                data-original-title="Enter Address" TextMode="MultiLine"></asp:TextBox>
                                            <span id="span1" data-original-title="please write a valid Addrress">
                                                <!--Tooltip-->
                                                <i id="i1"></i>
                                                <!--Icon-->
                                        </div>
                                    </div>
                                    <div class="control-group">
                                        <label class="control-label">
                                            Select District<span class="style1">*</span></label>
                                        <div class="controls">
                                            <asp:DropDownList ID="ddlDsistrictS" runat="server" CssClass="span10 tooltips" data-placement="right"
                                                data-original-title="Select District" AutoPostBack="True" OnSelectedIndexChanged="ddlDsistrictS_SelectedIndexChanged">
                                            </asp:DropDownList>
                                        </div>
                                    </div>
                                    <div class="control-group">
                                        <label class="control-label">
                                            Pin Code<span class="style1">*</span></label>
                                        <div class="controls input-icon">
                                            <!--Icon put within Textbox-->
                                            <asp:TextBox ID="txtpincodeS" data-mask="999999" MaxLength="6" placeholder="Enter 6 digit"
                                                CssClass="span10   tooltips" runat="server" data-placement="right" data-original-title="Enter Pincode"></asp:TextBox>
                                            <!--Tooltip-->
                                            <i id="i2"></i>
                                            <!--Icon-->
                                        </div>
                                    </div>
                                    <div class="control-group">
                                        <label class="control-label">
                                            Mobile No.<span class="style1">*</span></label>
                                        <div class="controls input-icon">
                                            <!--Icon put within Textbox-->
                                            <asp:TextBox ID="txtmobileS" data-mask="9999999999" MaxLength="10" placeholder="Enter mobile no."
                                                onKeypress="if (event.keyCode &lt; 44 || event.keyCode &gt; 57 || event.keyCode==45 || event.keyCode==47) event.returnValue = false;"
                                                CssClass="span10   tooltips" runat="server" data-placement="right" data-original-title="Enter mobile no."></asp:TextBox>
                                            <!--Tooltip-->
                                            <i id="i5"></i>
                                            <!--Icon-->
                                        </div>
                                    </div>
                                </div>
                                <div class="span6">
                                    <div class="control-group">
                                        <label class="control-label">
                                            Select State<span class="style1">*</span></label>
                                        <div class="controls">
                                            <asp:DropDownList ID="ddlstateS" runat="server" CssClass="span10 tooltips" data-placement="right"
                                                data-original-title="Select Sate" AutoPostBack="True" OnSelectedIndexChanged="ddlstateS_SelectedIndexChanged">
                                            </asp:DropDownList>
                                        </div>
                                    </div>
                                    <div class="control-group">
                                        <label class="control-label">
                                            Enter City<span class="style1">*</span></label>
                                        <div class="controls input-icon">
                                            <asp:TextBox ID="ddlcityS" runat="server" CssClass="span10 tooltips" data-placement="right"
                                                data-original-title="Enter City">
                                            </asp:TextBox>
                                        </div>
                                    </div>
                                    <div class="control-group">
                                        <label class="control-label">
                                            Email<span class="style1">*</span></label>
                                        <div class="controls input-icon">
                                            <!--Icon put within Textbox-->
                                            <asp:TextBox ID="txtemailS" placeholder="Enter email" CssClass="span10   tooltips"
                                                runat="server" data-placement="right" data-original-title="Enter email"></asp:TextBox>
                                            <!--Tooltip-->
                                            <i id="i6"></i>
                                            <!--Icon-->
                                        </div>
                                    </div>
                                </div>
                                <br clear="all">
                            </div>
                            <div class="alert alert-error" id="Div1message" visible="false" enableviewstate="false"
                                runat="server">
                                <b>
                                    <asp:Label ID="lblmessage" runat="server" EnableViewState="false"></asp:Label></b></div>
                            <div class="alert alert-success" id="Divsentmail" visible="false" runat="server"
                                enableviewstate="false">
                                <b>
                                    <asp:Label ID="lblsentemail" runat="server" Text="Product Add To Cart Successfully !!"></asp:Label></b></div>
                            <div id="Div17">
                            </div>
                        </div>
                    </div>
                </div>
            </div>
            <div id="divshipping" runat="server" visible="false" class="row-fluid">
                <div class="span12">
                    <div class="widget">
                        <div class="widget-title">
                            <h4>
                                <i class="icon-money"></i>Payment Details</h4>
                            <span class="tools"><a href="javascript:;" id="A3" class="icon-chevron-down"></a>
                            </span>
                        </div>
                        <div id="BankDiv" runat="server" class="widget-body">
                            <div class="form-horizontal">
                                <div class="span6">
                                    <div class="control-group">
                                        <label class="control-label">
                                            Total Amount
                                        </label>
                                        <div class="controls">
                                            <%= Session["CurrencySymbol"]%><asp:TextBox ID="txtamount1" CssClass="span9   tooltips"
                                                runat="server" Enabled="false" data-placement="right" data-original-title="Enter Refrence No."></asp:TextBox>
                                        </div>
                                    </div>
                                    <div class="control-group">
                                        <label class="control-label">
                                            Payment Mode<span class="style1">*</span>
                                        </label>
                                        <div class="controls">
                                            <%--Success Div Begin--%>
                                            <asp:DropDownList ID="DdlPaymode" runat="server" data-placement="right" AutoPostBack="true"
                                                CssClass="span10   tooltips" data-original-title="Select payment Mode" OnSelectedIndexChanged="DdlPaymode_SelectedIndexChanged">
                                                <asp:ListItem Value="0" Selected="True">--Select--</asp:ListItem>
                                                <asp:ListItem Value="Cheque">Cheque</asp:ListItem>
                                                <asp:ListItem Value="BankDeposit">Bank Deposit</asp:ListItem>
                                                <asp:ListItem Value="BankTransfer">Bank Transfer</asp:ListItem>
                                                <asp:ListItem Value="eWallet">C Wallet</asp:ListItem>
                                                <asp:ListItem Value="CREDITCARD">Online Payment</asp:ListItem>
                                            </asp:DropDownList>
                                        </div>
                                    </div>
                                    <div id="divRef" runat="server" class="control-group">
                                        <label class="control-label">
                                            Refrence No.<span class="style1" id="s1" runat="server">*</span></label>
                                        <div class="controls">
                                            <asp:TextBox ID="txtrefno" CssClass="span10   tooltips" runat="server" data-placement="right"></asp:TextBox>
                                        </div>
                                    </div>
                                    <div id="divEnterEmail" runat="server" visible="false" class="control-group">
                                        <label class="control-label">
                                            Enter Verificaton Email<span class="style1">*</span></label>
                                        <div class="controls">
                                            <asp:TextBox ID="txtverifyemail" CssClass="span10   tooltips" runat="server" data-placement="right"></asp:TextBox>
                                        </div>
                                    </div>
                                    <div class="control-group">
                                        <label class="control-label">
                                            Remark<span class="style1">*</span></label>
                                        <div class="controls">
                                            <asp:TextBox ID="txtremark" CssClass="span10   tooltips" runat="server" data-placement="right"
                                                data-original-title="Enter Remark" TextMode="MultiLine"></asp:TextBox>
                                        </div>
                                    </div>
                                </div>
                                <div class="span6">
                                    <div class="control-group">
                                        <label class="control-label">
                                            Total BV
                                        </label>
                                        <div class="controls">
                                            <asp:TextBox ID="txtTotalBV" CssClass="span10   tooltips" runat="server" Enabled="false"
                                                data-placement="right"></asp:TextBox>
                                        </div>
                                    </div>
                                    <div class="control-group">
                                        <label class="control-label">
                                            Payment Date<span class="style1">*</span></label>
                                        <div class="controls">
                                            <asp:TextBox ID="txtpaymentdate" CssClass=" tooltips  m-ctrl-medium date-picker span10 "
                                                data-mask="99/99/9999" placeholder="DD/MM/YYYY" runat="server" data-placement="right"
                                                data-original-title="Enter Date from Ex- DD/MM/YYYY"></asp:TextBox>
                                        </div>
                                    </div>
                                    <div id="divbank" runat="server" class="control-group">
                                        <label class="control-label">
                                            Bank Name<span class="style1" id="Span2" runat="server">*</span></label>
                                        <div class="controls">
                                            <asp:TextBox ID="txtbankdetails" ondrop="return false;" onpaste="return false;" onkeypress="return IsNumeric(event);"
                                                CssClass="span10   tooltips" runat="server" data-placement="right" data-original-title="Enter Bank Details"></asp:TextBox>
                                        </div>
                                    </div>
                                    <div id="divtxtverification" runat="server" visible="false" class="control-group">
                                        <label class="control-label">
                                            Enter Code<span class="style1">*</span></label>
                                        <div class="controls">
                                            <asp:TextBox ID="txtcode" ondrop="return false;" onkeypress="return IsNumeric(event);"
                                                CssClass="span10   tooltips" runat="server"></asp:TextBox>
                                        </div>
                                    </div>
                                    <div id="divPayment" runat="server" class="control-group">
                                        <label class="control-label">
                                        </label>
                                        <div class="controls">
                                            <asp:Button class="btn btn-success" ID="tbsent" Visible="false" runat="server" Text="Send Email"
                                                OnClientClick="CheckValidation1();" OnClick="tbsent_Click" />
                                            <asp:Button class="btn btn-success" ID="btemailverifycation" Visible="false" runat="server"
                                                Text="Verify Email" OnClientClick="CheckValidation2();" OnClick="btemailverifycation_Click" />
                                            <asp:Button class="btn btn-success" ID="Btn_BankPay" runat="server" Text="Make Payment"
                                                OnClientClick="CheckValidation();" OnClick="Btn_BankPay_Click" />
                                            <button class="btn btn-danger" runat="server" type="button" id="btCancel">
                                                <i class="icon-ban-circle icon-white"></i>Cancel</button>
                                        </div>
                                    </div>
                                </div>
                                <br clear="all">
                                <div class="alert alert-success" id="Div11" visible="false" runat="server">
                                    <b>
                                        <asp:Label ID="lbppaymentsuccess" runat="server" Text="Payment Received Successfully !!"></asp:Label></b></div>
                                <div class="alert alert-error" id="Div13" visible="false" runat="server" enableviewstate="false">
                                    <b>
                                        <asp:Label ID="Label7" runat="server" EnableViewState="false"></asp:Label></b></div>
                            </div>
                            <div id="InfoDiv">
                            </div>
                        </div>
                    </div>
                </div>
            </div>
            <!-- END Product CONTENT -->
        </div>
        </span></span></span></span></span>
        <!--            </ContentTemplate>
        </asp:UpdatePanel>-->
        </form>
        <!-- END PAGE -->
        <!-- END FOOTER -->
        <!-- BEGIN JAVASCRIPTS -->
        <!-- Load javascripts at bottom, this will reduce page load time -->
        <!-- PAGE SPECIFIC JS ENDS -->
        <script type="text/javascript" src="../assets/data-tables/jquery.dataTables.js"></script>
        <script type="text/javascript" src="../assets/data-tables/DT_bootstrap.js"></script>
        <script type="text/javascript" src="../assets/uniform/jquery.uniform.min.js"></script>
        <script type="text/javascript" src="../assets/fancybox/source/jquery.fancybox.pack.js"></script>
        <script type="text/javascript" src="../assets/gritter/js/jquery.gritter.js"></script>
        <script src="../js/scripts.js"></script>
        <!-- END JAVASCRIPTS -->
    </div>
</asp:Content>
