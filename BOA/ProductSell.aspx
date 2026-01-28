<%@ Page Title="" Language="C#" MasterPageFile="~/BOA/AdminMaster.master" AutoEventWireup="true" CodeFile="Productsell.aspx.cs" Inherits="BOM_newProductsell" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="Server">
   
    <link href="..BOM/d_newcss/css/pages/ecommerce-shop.css" rel="stylesheet" />
   <link rel="stylesheet" type="text/css" href="../assets/gritter/css/jquery.gritter.css" />
<link href="https://fonts.googleapis.com/css?family=Open+Sans:300,300i,400,400i,600,600i,700,700i%7CQuicksand:300,400,500,700" rel="stylesheet" />
    <!-- BEGIN VENDOR CSS-->
    <link rel="stylesheet" type="text/css" href="../BOM/d_newcss/css/vendors.css" />
    <link rel="stylesheet" type="text/css" href="../BOM/d_newcss/vendors/css/weather-icons/climacons.min.css" />
    <link rel="stylesheet" type="text/css" href="../BOM/d_newcss/fonts/meteocons/style.css" />
    <link rel="stylesheet" type="text/css" href="../BOM/d_newcss/fonts/font/css/all.css" />
    <link rel="stylesheet" type="text/css" href="../BOM/d_newcss/vendors/css/charts/morris.css" />
    <link rel="stylesheet" type="text/css" href="../BOM/d_newcss/vendors/css/charts/chartist.css" />
    <link rel="stylesheet" type="text/css" href="../BOM/d_newcss/vendors/css/charts/chartist-plugin-tooltip.css" />
    <!-- END VENDOR CSS-->
    <!-- BEGIN MODERN CSS-->
    <link rel="stylesheet" type="text/css" href="../BOM/d_newcss/css/app.css" />
    <!-- END MODERN CSS-->
    <!-- BEGIN Page Level CSS-->
    <link rel="stylesheet" type="text/css" href="../BOM/d_newcss/css/core/menu/menu-types/vertical-menu-modern.css" />
    <link rel="stylesheet" type="text/css" href="../BOM/d_newcss/css/core/colors/palette-gradient.css" />
    <link rel="stylesheet" type="text/css" href="../BOM/d_newcss/fonts/simple-line-icons/style.css" />
    <link rel="stylesheet" type="text/css" href="../BOM/d_newcss/fonts/line-awesome/css/line-awesome.css" />
    <link rel="stylesheet" type="text/css" href="../BOM/d_newcss/css/core/colors/palette-gradient.css" />
    <link rel="stylesheet" type="text/css" href="../BOM/d_newcss/css/pages/timeline.css" />
    <link rel="stylesheet" type="text/css" href="../BOM/d_newcss/css/pages/dashboard-ecommerce.css" />
    <!-- END Page Level CSS-->
    <!-- BEGIN Custom CSS-->
    <link rel="stylesheet" type="text/css" href="../BOM/d_newcss/css/style.css" />
<script src="https://ajax.googleapis.com/ajax/libs/jquery/3.3.1/jquery.min.js"></script>
    <style>
        .style1 {
        color:red;
        }
    </style>
     <script type="text/javascript">

        jQuery(function () {
            SetDatePicker();
            var prm = Sys.WebForms.PageRequestManager.getInstance();
            prm.add_endRequest(function () {
                // re-bind your jQuery events here
                SetDatePicker();
                getPendingdispatch();

            });
        });

        function SetDatePicker() {
            $("#ctl00_ContentPlaceHolder1_txtpaymentdate").datepicker();

            //             $("input[type*=radio]").each(function (i, value)
            //             {
            //                 $(this).attr("title", "Hello" + $(this).val());
            //             });
            $('label').tooltip({
                placement: 'top'
            });

        }
    </script>
    <script>
        jQuery(function () {
            $(".my-foto").imagezoomsl({
                zoomrange: [3.0, 12],
                magnifiersize: [500, 350],
                scrollspeedanimate: 10,
                loopspeedanimate: 5,
                cursorshadeborder: "2px solid black",
                magnifiereffectanimate: "fadeIn"
            });
        });
    </script>
    <script>
        //_________________________ Document Ready_____________
        var CurrencyCode = '<%= Session["CurrencyCode"] %>';
        var CurrencySymbol = '<%= Session["CurrencySymbol"] %>';
        var CurrencyRate = '<%= Session["CurrencyRate"] %>';
        var regno = '<%= Session["MaxReg"] %>';

        $(document).ready(function () {
            getPendingdispatch();
            $('#txtlabelshow').show();
            $('#tablecart').hide();
            $('#divshipping').hide();
        });
        function showpopcart() {
            GenPopUp();
        }
        function sub() {
            var qty = document.getElementById("<%= txtamount.ClientID %>").value;
            qty = qty - 1;
            if (qty <= 0) {
                document.getElementById("<%= txtamount.ClientID %>").value = "1";
            } else {
                document.getElementById("<%= txtamount.ClientID %>").value = qty;
            }
        }
        function add() {
            var qty = document.getElementById("<%= txtamount.ClientID %>").value;
            qty = parseInt(qty) + 1;
            if (qty <= 0) {
                document.getElementById("<%= txtamount.ClientID %>").value = "1";
            } else {
                document.getElementById("<%= txtamount.ClientID %>").value = qty;
            }
        }
        function getPendingdispatch() {
            $.ajax({
                type: "POST",
                url: "../BOA/getData.asmx/GetBranchListAll",
                data: "{BRID:'0'}",
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                success: BindActivetionRequest1,
                error: function (xhr, status, error) {

                }
            });
        }
        function BindActivetionRequest1(msg) {

            var table = '';
            var jsonData = msg.d;
            $('#example').dataTable().fnDestroy();
            for (var iCount = 0; iCount < jsonData.length; iCount++) {

                var row = '<tr>';
                row += '<td>' + (iCount + 1) + '</td>';
                row += '<td class="hidden-phone">' + jsonData[iCount].Icon + '</td>';
                row += '<td class="hidden-phone">' + jsonData[iCount].Activeclass + '</td>';
                row += '<td> ' + jsonData[iCount].gp2 + '</td>';
                //row += '<td> ' + jsonData[iCount].Invoice + '</td>';
                row += '</tr>';
                table += row;

            }
            $('#repMsg').html(table);
            $('#progressdiv').html("");
          //  $('#example').dataTable().val(table);
        }
        function ceheckeligileity() {

            //            if (regno == 3 || regno == 4 || regno == 5 || regno == 6) {
            //                alert("Permission Not allowed to payment by 'Credit Card' !!");
            //                return;
            //            
            //            }

        }

        //_______________________________________________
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
           <%-- if (document.getElementById("<%= txtpincodeS.ClientID %>").value == "") {
                alert("Please Enter Pin Code !");
                document.getElementById("<%= txtpincodeS.ClientID %>").focus();
                return false;
            }--%>
            if (document.getElementById("<%= txtmobileS.ClientID %>").value == "") {
                alert("Please Enter mobile no.!");
                document.getElementById("<%= txtmobileS.ClientID %>").focus();
                return false;
            }
            <%--if (document.getElementById("<%= txtemailS.ClientID %>").value == "") {
                alert("Please Enter email !");
                document.getElementById("<%= txtemailS.ClientID %>").focus();
                return false;
            }--%>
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
            //            if (document.getElementById("<%= txtpaymentdate.ClientID %>").value == "") {
            //                alert("Please Select Payment Date.!");
            //                document.getElementById("<%= txtpaymentdate.ClientID %>").focus();
            //                return false;
            //            }
            if (document.getElementById("<%= DdlPaymode.ClientID %>").value == "eWallet") {
                if (document.getElementById("<%= txtverifyemail.ClientID %>").value == "") {
                    alert("Enter Secyrity Pin !");
                    document.getElementById("<%= txtverifyemail.ClientID %>").focus();
                    return false;
                }
                //               
            }
            //            if (document.getElementById("<%= txtremark.ClientID %>").value == "") {
            //                alert("Please Enter Remark !");
            //                document.getElementById("<%= txtremark.ClientID %>").focus();
            //                return false;
            //            }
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
        function GenPopUp1() {

            $.gritter.add({
                // (string | mandatory) the heading of the notification
                title: 'Notification',
                // (string | mandatory) the text inside the notification
                text: 'Your order for activation is already pending you can only place next order on confirmation or rejection of pending order !! ',
                // (string | optional) the image to display on the left
                image: '../CompanyImages/a.png',
                // (bool | optional) if you want it to fade out on its own or just sit there
                sticky: true,
                // (int | optional) the time you want it to be alive for before fading out
                time: ''
            });
        }
        function GenPopUp2() {

            $.gritter.add({
                // (string | mandatory) the heading of the notification
                title: 'Notification',
                // (string | mandatory) the text inside the notification
                text: 'Quantity Out Of Stock ',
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
         <div class="main-content">
         <div class="breadcrumbs">
            <ul>
              <li><a href="Default.aspx" title="">Dashboard</a></li>
                <li><a href="#" title="">E-Pin Manager</a></li>
              <li><a href="#" title="">Generate E-Pin</a></li>
            </ul>
        </div>
    <div class="">
        <div class="content-wrapper">
            <div class="content-header">
                <div class="content-header-left col-md-6 col-12 mb-2 breadcrumb-new">
                    <h3 class="content-header-title mb-0 d-inline-block">Product Detail</h3>
                    <div class="row breadcrumbs-top d-inline-block">
                        <div class="breadcrumb-wrapper col-12">
                            <ol class="breadcrumb">
                                <li class="breadcrumb-item"><a href="Default.aspx">Home</a>
                                </li>
                                <li class="breadcrumb-item active">Product Detail
                                </li>
                            </ol>
                        </div>
                    </div>
                </div>

            </div>
            <div class="content-body">
                <div class="product-detail">
                    <div class="card">
                        <div class="card-body card-bodyother">
                            <div class="card-contenta">
                                <!-- Product CONTENT -->
                                <div class="row-fluid" runat="server" visible="false" id="txtlabelshow">
                                    <div class="span12">
                                        <div class="widget">

                                            <div class="alert alert-success" id="Div8" visible="false" runat="server">
                                                <b>
                                                    <asp:Label ID="Label1" runat="server" Text="Product Add To Cart Successfully !!"></asp:Label></b>
                                            </div>
                                            <div class="alert alert-error" id="Div11" visible="false" runat="server" enableviewstate="false">
                                                <b>
                                                    <asp:Label ID="Label6" runat="server" EnableViewState="false">  </asp:Label>
                                                </b>
                                            </div>




                                            <div id="ManageProductBox">
                                                <div class="row">
                                                    <div class="col-sm-5">
                                                        <div class="product-img d-flex align-items-center">
                                                            <div class="xzoom-container">

                                                                <asp:Image ID="imglogo" runat="server" ImageUrl="~/images/slide7.jpg" xoriginal="../ProductImages/22/A.png" class=" xzoom  xzoom-default" />

                                                                <div class="xzoom-thumbs" style="display: none;">
                                                                    <a href="~/images/p2.jpg">
                                                                        <asp:Image ID="Image2" class="xzoom-gallery" ImageUrl="~/images/p2.jpg" xpreview="~/images/p2.jpg" runat="server" />
                                                                    </a>

                                                                    <a href="~/images/p2.jpg">
                                                                        <asp:Image ID="Image3" class="xzoom-gallery" runat="server" ImageUrl="~/images/p2.jpg" />
                                                                    </a>

                                                                    <a href="~/images/p2.jpg">
                                                                        <asp:Image ID="Image4" class="xzoom-gallery" runat="server" ImageUrl="~/images/p2.jpg" />
                                                                    </a>


                                                                </div>
                                                            </div>
                                                        </div>




                                                    </div>


                                                    <div class="col-sm-7">

                                                        

                                                        <div class="product-info11">

 <div class="poducts mt-2 mb-1">
                                                                <div class="row">
 <div class="col-sm-12">

<div class="title-area clearfix">
                                                            <h2 class="product-title float-left">
                                                                <asp:Label ID="lblProductname" runat="server"></asp:Label></h2>
                                                            <span class="ratings float-right"></span>
                                                        </div>

</div></div></div>







                                                            <div class="poducts mt-2 mb-1">
                                                                <div class="row">


                                                                    <div class="col-sm-3">
                                                                        <h4>
                                                                            <label>
                                                                                <asp:Label ID="lblcaption" runat="server"></asp:Label></label></h4>
                                                                    </div>
                                                                    <div class="col-sm-5">
                                                                        <asp:DropDownList ID="ddlcategory" runat="server" CssClass="form-control1">
                                                                        </asp:DropDownList>
                                                                    </div>






                                                                </div>
                                                            </div>






                                                            <div class="poducts mt-1 mb-1">
                                                                <div class="row">
                                                                    <div class="col-sm-3">
                                                                        <h4>
                                                                            <asp:Label ID="Label8" runat="server">MRP</asp:Label>
                                                                        </h4>
                                                                    </div>
                                                                    <div class="col-sm-4">
                                                                        <h5><span class="mr-2 coloronile"><del id="del1" runat="server" visible="false">
                                                                            <span id="sprs" runat="server"><%=Session["CurrencySymbol"].ToString() %></span>
                                                                            <asp:Label ID="lblmrp" runat="server">0.00</asp:Label></del></span>
                                                                            <span><%=Session["CurrencySymbol"].ToString() %></span>
                                                                            <asp:Label ID="lbldp" runat="server">0.00</asp:Label></h5>
                                                                    </div>
                                                                    <span style="font-size: small; display: none;" id="sp1" runat="server" visible="false"><%=Session["CurrencySymbol"].ToString() %></span>
                                                                    <asp:Label ID="Label12" Visible="false" Font-Size="small" runat="server">0.00</asp:Label>
                                                                    </div>
                                                            </div>

                                                            <div class="poducts mt-1 mb-1">
                                                                <div class="row">
                                                                    <div class="col-sm-3">
                                                                        <h4>
                                                                            <asp:Label ID="Label11" runat="server">PV</asp:Label></h4>
                                                                    </div>
                                                                    <div class="col-sm-3">
                                                                        <h5>
                                                                            <asp:Label ID="lblbv" runat="server">500.00</asp:Label></h5>
                                                                    </div>

                                                                </div>
                                                            </div>

                                                            <p>
                                                                <asp:Label ID="lbldesc" runat="server"></asp:Label>

                                                                <span style="float: right;"><a data-toggle="modal" id="dgsdf" style="text-decoration: none;"
                                                                    href="#myModal4">MORE..</a></span>
                                                            </p>

                                                            <div class="row">
                                                                <div class=" col-xl-4 col-lg-4 col-md-6 mb-1">
                                                                    <div class="product-count">
                                                                        <div class="input-group">
                                                                            <div class="input-group-prepend p-0">
                                                                                <span class="input-group-text btn btn-primary p-0 pl-1  pr-1">
                                                                                    <asp:ImageButton ID="btnpre" ImageUrl="~/BOM/img/minus.png" runat="server" OnClientClick="return sub();" Style="width: 20px; height: 20px;" /></span>
                                                                            </div>
                                                                            <asp:TextBox ID="txtamount" runat="server" AutoPostBack="true" OnTextChanged="txtamount_TextChanged" Text="1" CssClass="form-control"></asp:TextBox>
                                                                            <div class="input-group-prepend p-0">
                                                                                <span class="input-group-text btn btn-primary p-0 last58  pl-1  pr-1">
                                                                                    <asp:ImageButton ID="imgfrw" ImageUrl="~/BOM/img/plus.png" OnClientClick="return add();" runat="server" Style="width: 20px; height: 20px;" /></span>
                                                                            </div>
                                                                        </div>
                                                                    </div>
                                                                </div>
                                                                <div class="col-xl-8 col-lg-8 col-md-12">
                                                                    <div class="product-buttons pl-2">

                                                                        <button id="ImageButton1" type="button" class="btn btn-success btn-glow mb-1" runat="server" onclick="Reset();">
                                                                            Continue Shopping</button>
                                                                        <asp:Button class="btn btn-danger btn-glow mb-1" type="button" ID="Button1" runat="server" Text="Add To Cart"
                                                                            OnClick="btnadd_Click" />
                                                                        <button class="btn btn-info btn-glow mb-1" runat="server" type="button" id="btnviewcart" onserverclick="btnviewcart_Click">
                                                                            View Cart</button>




                                                                    </div>
                                                                </div>











                                                                <div id="div4" class="control-group">


                                                                    <div class="controls">

                                                                        <div class="span12">
                                                                            <asp:Label ID="Label3" Text="" Font-Size="10px" Font-Bold="true" runat="server"></asp:Label>
                                                                        </div>
                                                                    </div>
                                                                </div>

                                                                <div id="div5" class="control-group">
                                                                </div>

                                                            </div>
                                                        </div>
                                                        <div class="alert alert-success" id="Div9" visible="false" runat="server">
                                                            <b>
                                                                <asp:Label ID="Label2" runat="server" Text="Product Add To Cart Successfully !!"></asp:Label></b>
                                                        </div>
                                                        <p align="center" id="progressbar">
                                                        </p>

                                                    </div>
                                                </div>
                                            </div>
                                        </div>










                                        <div id="myModal4" class="modal fade bs-example-modal-sm" tabindex="-1" role="dialog"
                                            aria-labelledby="myModalLabel2" aria-hidden="true" aria-hidden="true" style="display: none;">
                                            <div class="modal-dialog">
                                                <div class="modal-content">
                                                    <div class="modal-header">
                                                        <button type="button" class="close" data-dismiss="modal" aria-hidden="true">
                                                            ×</button>
                                                        <h4 id="myModalLabel23">Product Description</h4>
                                                    </div>
                                                    <div class="modal-body">
                                                        <h5>
                                                            <table cellpadding="0" cellspacing="0">
                                                                <tr>
                                                                    <td style="width: 30%;">
                                                                        <p align="left">
                                                                            <asp:Image ID="Image5" runat="server" ImageUrl="~/images/slide7.jpg" CssClass="my-foto"
                                                                                Style="width: 100%" />
                                                                        </p>
                                                                    </td>
                                                                    <td style="width: 70%;">
                                                                        <p align="left">
                                                                            <asp:Label ID="lbldescpop" runat="server" Font-Bold="true"></asp:Label>
                                                                        </p>
                                                                    </td>
                                                                </tr>
                                                            </table>
                                                            <h5></h5>
                                                            <h5></h5>
                                                            <h5></h5>
                                                            <h5></h5>
                                                            <h5></h5>
                                                            <h5></h5>
                                                            <h5></h5>
                                                            <h5></h5>
                                                            <h5></h5>
                                                            <h5></h5>
                                                            <h5></h5>
                                                            <h5></h5>
                                                            <h5></h5>
                                                            <h5></h5>
                                                            <h5></h5>
                                                            <h5></h5>
                                                            <h5></h5>
                                                            <h5></h5>
                                                            <h5></h5>
                                                            <h5></h5>
                                                        </h5>
                                                    </div>
                                                    <div class="modal-footer">
                                                        <button class="btn btn-danger" data-dismiss="modal" runat="server" type="button"
                                                            id="Button6">
                                                            <i class="icon-ban-circle icon-white"></i>Cancel</button>
                                                    </div>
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
                                                <%--Cart Details Update or ViewStart --%>
                                                <div class="row-fluid">
                                                    <asp:Repeater ID="Cart_Rep" runat="server" Visible="false" OnItemDataBound="Cart_Rep_ItemDataBound"
                                                        OnItemCommand="Cart_Rep_ItemCommand">
                                                        <HeaderTemplate>
                                                            <table class="table table-striped table-hover " style="font-size: 13px;" id="example55">
                                                                <thead>
                                                                    <tr>
                                                                        <th width="5%">#
                                                                        </th>
                                                                        <th width="10%">Image
                                                                        </th>
                                                                        <th class="hidden-480" width="20%">Category
                                                                        </th>
                                                                        <th class="hidden-480" width="15%">Product
                                                                        </th>
                                                                        <th class="hidden-480" width="10%">MRP
                                                                        </th>
                                                                        <th class="hidden-480" width="10%">DP
                                                                        </th>
                                                                        <th class="hidden-480" width="10%">Qty.
                                                                        </th>
                                                                        <th class="hidden-480" width="10%">Amount
                                                                        </th>
                                                                        <th width="10%">PV
                                                                        </th>
                                                                        <th width="10%">Remove
                                                                        </th>
                                                                    </tr>
                                                                </thead>
                                                                <tbody>
                                                        </HeaderTemplate>
                                                        <ItemTemplate>
                                                            <tr>
                                                                <td>
                                                                    <%# Container.ItemIndex+1
                                                                    %>
                                                                </td>
                                                                <td>
                                                                    <asp:Image ID="image1" runat="server" Width="60px" />
                                                                </td>
                                                                <td class="hidden-480">
                                                                    <asp:Label ID="lblcategoryname" runat="server" Text='<%#Eval("categoryname") %>'></asp:Label>
                                                                </td>
                                                                <td class="hidden-480">
                                                                    <asp:Label ID="lblpname" runat="server" Text='<%#Eval("productname")
            %>'></asp:Label>
                                                                    <asp:HiddenField ID="hfcategoryid" runat="server" Value='<%#Eval("categoryid")%>' />
                                                                    <asp:HiddenField ID="hfproductid" runat="server" Value='<%#Eval("pid")%>' />
                                                                    <asp:HiddenField ID="hfbv" runat="server" Value='<%#Eval("bv")%>' />
                                                                    <asp:HiddenField ID="hfhandlingcost" runat="server" Value='<%#Eval("HandlingCost","{0:f}")%>' />
                                                                </td>
                                                                <td class="hidden-480">
                                                                    <asp:Label ID="lblmrp" CssClass="span3 tooltips" Text='<%#Eval("dp","{0:f}")
            %>'
                                                                        runat="server"></asp:Label>
                                                                </td>
                                                                <td class="hidden-480">
                                                                    <asp:Label ID="Label9" CssClass="span3 tooltips" Text='<%#Eval("dp","{0:f}")
            %>'
                                                                        runat="server"></asp:Label>
                                                                </td>
                                                                <td class="hidden-480">
                                                                    <asp:TextBox ID="txt_Rep_Quantity" Width="60px" OnTextChanged="txt_Rep_TextChanged"
                                                                        AutoPostBack="true" onKeypress="if
            (event.keyCode &lt; 44 || event.keyCode &gt; 57 || event.keyCode==45 || event.keyCode==47)
            event.returnValue = false;"
                                                                        runat="server" Text='<%#Eval("qty") %>'></asp:TextBox>
                                                                </td>
                                                                <td class="hidden-480">
                                                                    <asp:Label ID="lblamount" CssClass="span3 tooltips" Text='<%#Eval("Amount","{0:f}") %>'
                                                                        runat="server"></asp:Label>
                                                                </td>
                                                                <td>
                                                                    <asp:Label ID="lblbv" runat="server" Text='<%#Eval("totalBV","{0:f}") %>'></asp:Label>
                                                                </td>
                                                                <td>
                                                                    <asp:LinkButton ID="lnkdelete" Text="Remove" runat="server" CommandArgument='<%#DataBinder.Eval(Container,"ItemIndex")%>' CommandName="del"></asp:LinkButton>
                                                                </td>
                                                            </tr>
                                                        </ItemTemplate>
                                                        <FooterTemplate>
                                                            </tbody> </table>
                                                        </FooterTemplate>
                                                    </asp:Repeater>
                                                </div>
                                                <div class="alert alert-error" id="Div12" visible="false" runat="server" enableviewstate="false">
                                                    <b>
                                                        <asp:Label ID="Label4" runat="server" EnableViewState="false">
                                                        </asp:Label>
                                                    </b>
                                                    <asp:HiddenField ID="hdfshipping" Value="0" runat="server" />
                                                    <asp:HiddenField ID="hdfvat" Value="0" runat="server" />
                                                </div>
                                                
                                                <div class="space20" style="text-align: center">
                                                    <asp:Label runat="server" ID="lblmsgcheck"></asp:Label>
                                                </div>

                                                <div class="row">
                                                    <div class="col-sm-4 invoice-block pull-right"></div>
                                                    <div class="col-sm-4 invoice-block pull-right"></div>
                                                    <div class="col-sm-4 invoice-block pull-right">
                                                        <ul class="unstyled amounts" style="text-align: right">
                                                            <li class="row">
                                                                <div class="col-sm-9">
                                                                    <strong>Sub-Total Amount :</strong>
                                                                </div>
                                                                <div class="col-sm-3">
                                                                    <%=Session["CurrencySymbol"].ToString() %><asp:Label ID="lblTotal" runat="server" Text="0.00"></asp:Label>
                                                                </div>
                                                            </li>
                                                            <li class="row">
                                                                <div class="col-sm-9">
                                                                    <strong>Discount (<asp:Label ID="lblDisPer" Text="0.00" runat="server"></asp:Label>%) :</strong>
                                                                </div>
                                                                <div class="col-sm-3">
                                                                    <%=Session["CurrencySymbol"].ToString() %><asp:Label ID="lblDiscount" runat="server" Text="0.00"></asp:Label>
                                                                </div>
                                                            </li>
                                                            <li class="row">
                                                                <div class="col-sm-9">
                                                                    <strong>Total Amount :</strong>
                                                                </div>
                                                                <div class="col-sm-3">
                                                                    <%=Session["CurrencySymbol"].ToString() %><asp:Label ID="lblsubtotal" runat="server" Text="0.00"></asp:Label>
                                                                </div>
                                                            </li>
                                                            <li class="row">
                                                                <div class="col-sm-9">
                                                                    <strong>Total PV :</strong>
                                                                </div>
                                                                <div class="col-sm-3">
                                                                    <asp:Label ID="Label5" runat="server" Text="0.00"></asp:Label>
                                                                </div>
                                                            </li>
                                                            <li class="row">
                                                                <div class="col-sm-9">
                                                                    <strong>Shipping Charge :</strong>
                                                                </div>
                                                                <div class="col-sm-3">
                                                                    <%=Session["CurrencySymbol"].ToString() %><asp:Label ID="lblshipcharge" runat="server" Text="0.00"></asp:Label>
                                                                </div>
                                                            </li>
                                                            <li style="display: none;" class="row">
                                                                <div class="col-sm-9">
                                                                    <strong>VAT :</strong>(<asp:Label ID="lblvatamtrate" runat="server" Text="0.00"></asp:Label>%)
                                                                </div>
                                                                <div class="col-sm-3">
                                                                    <asp:Label ID="lblvatamt" runat="server" Text="0.00"></asp:Label>
                                                                </div>
                                                            </li>
                                                            <li class="row">
                                                                <div class="col-sm-9">
                                                                    <strong>Grand Total :</strong>
                                                                </div>
                                                                <div class="col-sm-3">
                                                                    <%=Session["CurrencySymbol"].ToString() %><asp:Label ID="lbl_Grandtotal" runat="server" Text="0.00"></asp:Label>
                                                                </div>
                                                            </li>
                                                        </ul>
                                                    </div>
                                                </div>

                                               <div class="space20"></div>
                                                <div class="row-fluid">
                                                    <asp:Label ID="lblMsg" ForeColor="Red" EnableViewState="false" align="left" runat="server"></asp:Label>
                                                    <div class="span4 invoice-block pull-right">
                                                        <button id="Button3" type="button" class="btn btn-primary" runat="server" onclick="Reset();">
                                                            Shop More</button>
                                                        <button class="btn btn-success" runat="server" type="button" id="btupdate" onserverclick="btupdate_Click">
                                                            <i class="icon-ok icon-white"></i>Update Cart</button>
                                                        <%--<button class="btn btn-danger" runat="server" type="button" id="btnpayment"
            onserverclick="btnpayment_Click"> <i class="icon-ok icon-white"></i>Payment</button>--%>
                                                        <asp:Button runat="server" ID="btnpayment" class="btn btn-danger" Text="Payment"
                                                            OnClick="btnpayment_Click" />
                                                    </div>
                                                </div>











                                            </div>
                                        </div>
                                    </div>
                                </div>





                            </div>
                            <!-- END Product CONTENT -->


                            <!-- ////////////////////////////////////////////////////////////////////////////-->
                        </div>
                    </div>





                    <div class="row">







                        <div class="col-sm-12">

                            <div class="card"  id="divbillto" runat="server" visible="false">
                                <div class="card-head">

                                    <div class="card-header">
                                        <h4 class="card-title">Deliver To</h4>
                                        <a class="heading-elements-toggle"><i class="la la-ellipsis-v font-medium-3"></i></a>
                                        <div class="heading-elements">
                                            <asp:CheckBox CssClass="pull-right" runat="server" ID="chkcheckbox" AutoPostBack="true"
                                                            OnCheckedChanged="chkcheckbox_CheckedChanged" Text="Default Address" Enabled="false" />
                                        </div>
                                    </div>
                                </div>

                                    <div class="card-content">
                                        <div class="card-body card-bodyother">
                                            <div class="row">
                                                <div class="col-sm-12">
                                                <div class="w-100">
                                                    <div class="widget-title"></div>
                                                    <div id="Div15" runat="server">


                                                        <div class="form-group mb-2 col-sm-4">

                                                            <label>
                                                                Address</label>
                                                            <!--Iconput within Textbox-->
                                                            <asp:TextBox ID="txtaddress" CssClass="form-control" runat="server" data-placement="right"
                                                                data-original-title="Enter Address"  TextMode="MultiLine" Rows="1"></asp:TextBox>
                                                            <span id="span1_address" data-original-title="please write a valid Addrress">
                                                                <!--Tooltip-->
                                                                <i id="i1_address"></i>
                                                                <!--Icon-->
                                                        </div>

                                                        <div class="form-group mb-2 col-sm-4">
                                                            <label>
                                                                Enter City</label>
                                                            <asp:TextBox ID="ddlcity" runat="server" CssClass="form-control" 
                                                                data-placement="right" data-original-title="Enter City"> </asp:TextBox>

                                                        </div>

                                                         <div class="form-group mb-2 col-sm-4">
                                                            <label>
                                                                Select State</label>
                                                            <asp:DropDownList ID="ddlstate" runat="server" CssClass="form-control"  data-placement="right" data-original-title="Select Sate"></asp:DropDownList>

                                                        </div>


                                                        <div class="form-group mb-2 col-sm-4">
                                                            <label>
                                                                Zip Code</label>
                                                            <!--Icon put within Textbox-->
                                                            <asp:TextBox ID="txtpincode" data-mask="999999" placeholder="Enter 6 digit" CssClass="form-control"
                                                                runat="server"  data-placement="right" data-original-title="Enter Pincode"></asp:TextBox>
                                                            <span id="span1_pin" data-original-title="please write a valid Pin">
                                                                <!--Tooltip-->
                                                                <i id="i1_pin"></i>
                                                                <!--Icon-->
                                                        </div>

                                                        <div class="form-group mb-2 col-sm-4">
                                                            <label>
                                                                Mobile No.</label>
                                                            <!--Iconput within Textbox-->
                                                            <asp:TextBox ID="txtmobileno" placeholder="Enter Mobile" CssClass="form-control" runat="server" data-placement="right"  data-original-title="Enter mobile no."></asp:TextBox>
                                                            <span id="span3" data-original-title="please write a valid mobile">
                                                                <!--Tooltip-->
                                                                <i id="i3"></i>
                                                                <!--Icon-->
                                                        </div>
                                                       
                                                        <div class="form-group mb-2  col-sm-4">
                                                            <label>Email</label>
                                                          <div class="input-icon">
                                                                                    <input type="hidden" runat="server" id="key" name="key" cssclass="form-control" />
                                                            <input type="hidden" runat="server" id="hash" name="hash" cssclass="form-control" />
                                                            <input type="hidden" runat="server" id="txnid" name="txnid" cssclass="form-control" />
                                                            <input type="hidden" runat="server" id="enforce_paymethod" name="enforce_paymethod" cssclass="form-control" />
                                                            <!--Icon put within Textbox-->
                                                            <asp:TextBox ID="txtemail" data-mask="999999" CssClass="form-control" runat="server"
                                                                data-placement="right"  data-original-title="Enter email"></asp:TextBox>
                                                            <span id="span4" data-original-title="please write a valid email">
                                                                <!--Tooltip-->
                                                                <i id="i4"></i>
                                                                <!--Icon-->
                                                        </div>


                                                        
                                                            <div id="Div20">
                                                        </div>
                                                        <div class="alert alert-error" id="Div1message" visible="false" runat="server" enableviewstate="false">
                                                            <b>
                                                                <asp:Label ID="lblmessage" runat="server" EnableViewState="false"></asp:Label></b>
                                                        </div>
                                                        <div class="alert alert-success" id="Divsentmail" visible="false" runat="server"
                                                            enableviewstate="false">
                                                            <b>
                                                                <asp:Label ID="lblsentemail" runat="server" Text="Product Added in Cart Successfully !!"></asp:Label></b>
                                                        </div>
                                                    </div>

                                                </div>

                                                    <div id="divshipto" runat="server" visible="false" class="row">
                                                    <div class="form-group col-sm-12">

                                                                <asp:CheckBox ID="checktosameship" runat="server" AutoPostBack="true" Checked="true"
                                                                    Text="Same as billing address" OnCheckedChanged="checktosameship_CheckedChanged" />
                                                    </div>        

                                                    <div class="form-group mb-2 col-sm-4">
                                                            <label>Address<span class="style1">*</span></label>
                                                             <asp:TextBox ID="txtaddressS" CssClass="form-control" runat="server" data-placement="right" data-original-title="Enter Address" TextMode="MultiLine"></asp:TextBox>
                                                                <span id="span1" data-original-title="please write a valid Addrress">
                                                                    <!--Tooltip-->
                                                                    <i id="i1"></i>
                                                                    <!--Icon-->
                                                            </div>
                                                        
                                                        <div class="form-group mb-2 col-sm-4">
                                                            <label class="control-label">
                                                                Enter City<span class="style1">*</span></label>
                                                        
                                                                <asp:TextBox ID="ddlcityS" runat="server" CssClass="form-control" data-placement="right"
                                                                    data-original-title="Enter City"> </asp:TextBox>
                                                            </div>
                                                        
                                                           <div class="form-group mb-2 col-sm-4">
                                                            <label>Select State<span class="style1">*</span></label>
                                                        
                                                                <asp:DropDownList ID="ddlstateS" runat="server" CssClass="form-control" data-placement="right"
                                                                    data-original-title="Select State" OnSelectedIndexChanged="ddlstateS_SelectedIndexChanged">
                                                                </asp:DropDownList>
                                                            </div>
                                                        
                                                            <div class="form-group mb-2 col-sm-4">
                                                                <label>Zip Code<span class="style1">*</span></label>
                                                                    <!--Icon put within Textbox-->
                                                                    <asp:TextBox ID="txtpincodeS" data-mask="999999" MaxLength="6" placeholder="Enter 6 digit"
                                                                        CssClass="form-control" runat="server" data-placement="right" data-original-title="Enter Pincode"></asp:TextBox>
                                                                    <!--Tooltip-->
                                                                    <i id="i2"></i>
                                                                    <!--Icon-->
                                                            </div>
                                                                        
                                                            <div class="form-group mb-2 col-sm-4">
                                                                <label>Mobile No.<span class="style1">*</span></label>
                                                                    <!--Icon put within Textbox-->
                                                                    <asp:TextBox ID="txtmobileS" data-mask="9999999999" MaxLength="10" placeholder="Enter mobile no." onKeypress="if (event.keyCode &lt;44 || event.keyCode &gt; 57 || event.keyCode==45 || event.keyCode==47) event.returnValue= false;"
                                                                        CssClass="form-control" runat="server" data-placement="right" data-original-title="Entermobile no."></asp:TextBox>
                                                                    <!--Tooltip-->
                                                                    <i id="i5"></i>
                                                                    <!--Icon-->
                                                                </div>
                                                        
                                                           <div class="form-group mb-2 col-sm-4">
                                                                <label>Email<span class="style1">*</span></label>
                                                                <asp:TextBox ID="txtemailS" placeholder="Enter email" CssClass="form-control" runat="server" data-placement="right" data-original-title="Enter email"></asp:TextBox>
                                                                <!--Tooltip-->
                                                                <i id="i6"></i>
                                                          </div>
                                                   <div id="Div17"></div>
                                               </div>

                                                </div>
                                            </div>
                                            </div>

                                         </div>
                                    </div>
                                </div>

                            <div class="card"  id="divshipping" runat="server" visible="false" >
                                <div class="card-head">

                                    <div class="card-header">
                                        <h4 class="card-title">Payment Details</h4>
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

                                    <div class="card-content">
                                        <div class="card-body card-bodyother">
                                            <div class="row">
                                                <div class="col-sm-12">
                                                    <%--<asp:UpdatePanel ID="updatepanel" runat="server" UpdateMode="Conditional">
                                                        <ContentTemplate>--%>


                                                            <div class="w-100">

                                                                <div class="alert alert-error" id="Div22" visible="false" runat="server" enableviewstate="false">
                                                                            <b>
                                                                                <asp:Label ID="Label10" runat="server" EnableViewState="false"></asp:Label></b>
                                                                        </div>
                                                                <div class="span12">
                                                                    <%--<asp:UpdateProgress ID="UpdateProgress1" AssociatedUpdatePanelID="updatepanel" runat="server">
                                                                        <ProgressTemplate>
                                                                            <div style="text-align: center; height: 15px;">
                                                                                <img src="../images/progress new.gif" alt="Please Wait.." />
                                                                                
                                                                            </div>
                                                                        </ProgressTemplate>
                                                                    </asp:UpdateProgress>--%>
                                                                    <div class="widget">
                                                                       
                                                                        

                                                                        <div class="row">

                                                                        
                                                                               <div class="col-sm-3">
                                                                               <div class="form-group mb-2">
                                                                                     <label>Total Amount</label>
                                                                                      <div class="input-group">
										                                                    <div class="input-group-prepend">
											                                                    <span class="input-group-text"><%= Session["CurrencySymbol"]%></span>
										                                                    </div>
										                                                        <asp:TextBox ID="txtamount1" CssClass="form-control" runat="server" Enabled="false"
                                                                                                    data-placement="right" data-original-title="Enter Refrence No."></asp:TextBox>
									
									                                                    </div>
                                                                                    </div>                                                                            
                                                                                </div>
                                                                               <div class="col-sm-3">
                                                                                     <div class="form-group mb-2">
                                                                                            <label>Total PV</label>
                                                                                            <asp:TextBox ID="txtTotalBV" CssClass="form-control" runat="server" Enabled="false" data-placement="right"></asp:TextBox>
                                                                                            <asp:TextBox ID="txttotallrp" CssClass="form-control" Visible="false" runat="server" Enabled="false" data-placement="right"></asp:TextBox>                                                                                
                                                                                     </div>
                                                                                 </div>
                                                                             <style>
                                                                                 .inputshpiment input {
                                                                                     position: relative;top: 2px;margin-right: 11px;
                                                                                 }
                                                                             </style>
                                                                       
                                                                             <div id="div18" runat="server" class="form-group mb-2 col-sm-6">
                                                                                        <label class="" style="display: block inline;">
                                                                                            Shipping<span class="style1" id="Span5" runat="server">*</span></label>
                                                                                        <div class="controls inputshpiment" style="display: block inline;float: left;width: 100%;margin-top: 11px;">
                                                                                            <div style="float: left;">
                                                                                                <asp:RadioButtonList ID="rbdradio" runat="server" AutoPostBack="true" RepeatDirection="Horizontal"
                                                                                                    OnSelectedIndexChanged="rbdradio_SelectedIndexChanged" Enabled="false">
                                                                                                    <asp:ListItem Value="0" Selected="True" ><label style="margin:1px;"  title='Courier: Shipment charge can be applicable. Order will delivered to your delivery address within a standard time'>Delivery</label></asp:ListItem>
                                                                                                    <asp:ListItem Value="2"><label style="margin:0px;"   title='Branch: You can collect Unconfirm order products from selected Branch.'>Pick-up Center</label></asp:ListItem>
                                                                                                    <asp:ListItem Value="1" style="display:none"><label style="margin:0px;"   title='Branch: You can collect confirm order products from any Stockist by disclosing your order PIN.'>From Any Branch</label></asp:ListItem>
                                                                                                </asp:RadioButtonList>
                                                                                            </div>
                                                                                            <div style="float: left;">
                                                                                                <a role="button" data-toggle="modal" href="#myModal3" class="btn-link" style="display: inline;">
                                                                                                    <asp:ImageButton ID="img1" runat="server" ImageUrl="~/BOM/img/question-2-128.png"
                                                                                                        Height="15px" Width="15px" Style="margin-top:5px;" /></a>
                                                                                            </div>
                                                                                        </div>
                                                                                    </div>
                                                                               

                                                                            </div>


                                                                        <div id="Div21" runat="server" class="widget-body">

                                                                            <div class="row">
                                                                          
                                                                                <div class="col-sm-6 hidden">
                                                                                    <div id="div28" runat="server" class="form-group mb-2">
                                                                                        <label>
                                                                                            State<span class="style1" id="Span6" runat="server">*</span></label>
                                                                                       
                                                                                            <asp:DropDownList ID="ddlstatett" runat="server" CssClass="form-control"
                                                                                                data-placement="right" AutoPostBack="true" OnSelectedIndexChanged="ddlstatett_SelectedIndexChanged" data-original-title="Select">
                                                                                            </asp:DropDownList>
                                                                                   
                                                                                    </div>
                                                                                    </div>
                                                                                    <div class="col-sm-12">


                                                                                    <div id="divstockist" runat="server" class="form-group mb-2">
                                                                                        <label>
                                                                                            Pickup Center<span class="style1">*</span></label>
                                                                                            <asp:DropDownList ID="ddlstockpoint" runat="server" Enabled="false" CssClass="form-control"
                                                                                                data-placement="right" data-original-title="Select">
                                                                                            </asp:DropDownList>
                                                                                       
                                                                                    </div>
                                                                                </div>
                                                                            </div>
                                                                    </div>
                                                                        
                                                                        <div id="Div24" runat="server" class="widget-body">
                                                                           <div class="row">
                                                                            <div class="col-sm-6">
                                                                                    <div class="form-group mb-2">
                                                                                        <label>
                                                                                            Payment Mode<span class="style1">*</span>
                                                                                        </label>
                                                                                            <%--Success Div Begin--%>
                                                                                            <asp:DropDownList ID="DdlPaymode" runat="server" data-placement="right" AutoPostBack="true"
                                                                                                CssClass="form-control" data-original-title="Select payment Mode" OnSelectedIndexChanged="DdlPaymode_SelectedIndexChanged" Enabled="false">
                                                                                                <%--<asp:ListItem Value="0" Selected="True">--Select--</asp:ListItem>--%>
                                                                                                <asp:ListItem Value="byadmin">By Admin</asp:ListItem>
                                                                                                <%--<asp:ListItem Value="BankTransfer">Bank Deposit</asp:ListItem>--%>
                                                                                               <%-- <asp:ListItem Value="eWallet">Wallet</asp:ListItem>--%>
                                                                                                <%--<asp:ListItem Value="eWallet4">Wallet 4</asp:ListItem>--%>
                                                                                                <%-- <asp:ListItem Value="COD">Cash On Delivery</asp:ListItem>--%>
                                                                                            </asp:DropDownList>
                                                                            
                                                                                    </div>
                                                                            
                                                                                </div>
                                                                            <div class="col-sm-6 hidden">
                                                                                    <div id="divRef" runat="server" class="form-group mb-2">
                                                                                        <label>
                                                                                            <asp:Label ID="lblRef" runat="server" Text="Refrence No."></asp:Label> <span class="style1" id="s1" runat="server"></span></label>
                                                                                        <div class="controls">
                                                                                            <asp:TextBox ID="txtrefno" CssClass="form-control" runat="server" data-placement="right"></asp:TextBox>
                                                                                        </div>
                                                                                    </div>
                                                                               </div>
                                                                          </div>
                                                                        </div>

                                                                        <div id="Div25" runat="server" class="widget-body">
                                                                            <div class="row">
                                                                                <div class="col-sm-6 hidden">
                                                                                        <div id="divbank" runat="server" class="form-group mb-2">
                                                                                                <label>Bank Name<span class="style1" id="Span2" runat="server">*</span></label>
                                                                                                <asp:TextBox ID="txtbankdetails" ondrop="return false;" onpaste="return false;" onkeypress="return IsNumeric(event);"
                                                                                                    CssClass="form-control" runat="server" data-placement="right" data-original-title="Enter Bank Details"></asp:TextBox>
                                                                                       
                                                                                        </div>
                                                                                    </div>                                                                           
                                                                                    
                                                                                <div class="col-sm-6 hidden">
                                                                                        <div class="form-group mb-2">
                                                                                            <label>
                                                                                                Payment Date<span class="style1">*</span></label>
                                                                                                <asp:TextBox ID="txtpaymentdate" CssClass="form-control date-picker " data-mask="99/99/9999"
                                                                                                    placeholder="DD/MM/YYYY" runat="server" data-placement="right" data-original-title="Enter Date from Ex- DD/MM/YYYY" Enabled="false"></asp:TextBox>
                                                                                  
                                                                                        </div>
                                                                                    </div>
                                                                            </div>                                                                           
                                                                        </div>
                                                                        
                                                                        <div id="Div26" runat="server" class="widget-body">
                                                                           
                                                                                    <div class="form-group mb-2">
                                                                                        <label>
                                                                                            Remark<span class="style1">*</span></label>
                                                                                            <asp:TextBox ID="txtremark" CssClass="form-control" Rows="5" runat="server" data-placement="right"
                                                                                                data-original-title="Enter Remark" TextMode="MultiLine"></asp:TextBox>
                                                                               
                                                                                    </div>
                                                                                
                                                                        </div>

                                                                        <div id="Div27" runat="server" class="widget-body">
                                                                            
                                                                                    <div id="divEnterEmail" runat="server" visible="false" class="form-group mb-2">
                                                                                        <label>
                                                                                            Enter Security Pin<span class="style1">*</span></label>
                                                                                    
                                                                                            <asp:TextBox ID="txtverifyemail" CssClass="form-control" runat="server" data-placement="right"></asp:TextBox>
                                                                                   
                                                                                    </div>
                                                                                    <div id="divtxtverification" runat="server" style="display: none" class="form-group mb-2">
                                                                                        <label>
                                                                                            Enter Code<span class="style1">*</span></label>
                                                                                       
                                                                                            <asp:TextBox ID="txtcode" ondrop="return false;" onkeypress="return IsNumeric(event);"
                                                                                                CssClass="form-control"
                                                                                                runat="server"></asp:TextBox>
                                                                                      
                                                                                    </div>
                                                                               
                                                                                    <asp:Label runat="server" ForeColor="Red" ID="lblmsgtext"></asp:Label>
                                                                                </div>
                                                                        
                                                                        </div>
                                                                           
                                                                            <div class="alert alert-success" id="Div10" visible="false" runat="server">
                                                                                <b></b>
                                                                            </div>
                                                                        </div>
                                                                        <div id="Div19" runat="server" class="widget-body">
                                                                            <div class="form-horizontal">
                                                                                <div class="span12">
                                                                                    <div id="divPayment" runat="server" class="control-group">
                                                                                        <label class="control-label">
                                                                                        </label>
                                                                                        <div class="controls">
                                                                                            <asp:Button class="btn btn-success" ID="tbsent" Visible="false" runat="server" Text="Send
            Email"
                                                                                                OnClientClick="javascript: return CheckValidation1();" OnClick="tbsent_Click" />
                                                                                            <asp:Button class="btn btn-success" ID="btemailverifycation" Visible="false" runat="server"
                                                                                                Text="Verify Email" OnClientClick="javascript: return CheckValidation2();" OnClick="btemailverifycation_Click" />
                                                                                            <asp:Button class="btn btn-success" ID="Btn_BankPay" runat="server" Text="Make Payment"
                                                                                                OnClientClick="javascript: return CheckValidation();" OnClick="Btn_BankPay_Click" />
                                                                                            <button class="btn btn-danger" onclick="Reset();" runat="server" type="button" id="btCancel">
                                                                                                <i class="icon-ban-circle icon-white"></i>Cancel</button>
                                                                                        </div>
                                                                                    </div>
                                                                                </div>
                                                                            </div>
                                                                        </div>
                                                                        <br clear="all">
                                                                        <div class="alert alert-error" id="Div13" visible="false" runat="server" enableviewstate="false">
                                                                            <b>
                                                                                <asp:Label ID="Label7" runat="server" EnableViewState="false"></asp:Label></b>
                                                                        </div>
                                                                        <div id="InfoDiv">
                                                                        </div>
                                                                    </div>
                                                                    <div id="myModal3" class="modal fade bs-example-modal-sm" tabindex="-1" role="dialog"
                                                                        aria-labelledby="myModalLabel2" aria-hidden="true" aria-hidden="true" style="display: none;">
                                                                        <div class="modal-dialog">
                                                                            <div class="modal-content">
                                                                                <div class="modal-header">
                                                                                    <button type="button" class="close" data-dismiss="modal" aria-hidden="true">
                                                                                        ×</button>
                                                                                    <h4 id="H1">List</h4>
                                                                                </div>
                                                                                <div class="modal-body">
                                                                                    <div id="ErrorDiv_Popup2">
                                                                                    </div>
                                                                                    <div class="form-horizontal">
                                                                                        <div class="span12">
                                                                                            <div class="widget">
                                                                                                <div class="widget-title">
                                                                                                    <h4>
                                                                                                        <i class="icon-list-ol"></i>Pick-up Center List
                                                                                                    </h4>
                                                                                                    <span class="tools"><a href="javascript:;" onclick="tableToExcel('example', 'List Of Stock point' , 'TABLE HEADER ALL LIST')"
                                                                                                        class="icon-download-alt element" data-original-title="Download" data-toggle="tooltip"
                                                                                                        data-placement="top"></a><a href="javascript:;" class="icon-print element" data-original-title="Print"
                                                                                                            onclick="callPrint();" data-toggle="tooltip" data-placement="top"></a><a href="javascript:;"
                                                                                                                class="icon-chevron-down"></a>
                                                                                                        <!--<a href="javascript:;" class="icon-remove"></a>-->
                                                                                                    </span>
                                                                                                </div>
                                                                                                <div class="widget-body" id="printT">
                                                                                                    <table class="table table-bordered table-hover" id="example">
                                                                                                        <thead>
                                                                                                            <tr style="background-color: #F0F0F0">
                                                                                                                <th>#
                                                                                                                </th>
                                                                                                                <th>Center
                                                                                                                </th>
                                                                                                                <th>Contact Person
                                                                                                                </th>
                                                                                                                <th>State
                                                                                                                </th>
                                                                                                                <%--<th>Mobile No.</th>--%>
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
                                                                                <div class="modal-footer">
                                                                                </div>
                                                                            </div>
                                                                        </div>
                                                                    </div>
                                                                </div>
                                                            </div>

                                                    <%--    </ContentTemplate>
                                                    </asp:UpdatePanel>--%>
                                                </div>
                                            </div>
                                        </div>
                                    </div>
                               
                        </div>
                </div>
            </div>

        </div>
    </div></div>
</div>
     
    
    <!-- ////////////////////////////////////////////////////////////////////////////-->


<style>
.content-body{
    float: left;
    width: 100%;
}.product-detail .product-buttons .btn {
    padding: 11px 0.75rem !important;
}
.card{    margin: 0px;}
#gritter-notice-wrapper {
    position: fixed;
    top: 20px;
    right: 20px;
    width: 301px;
    z-index: 9999999999999999999999;
}
.xzoom-container img {
    width: 100%;
}
</style>


    <!-------------------------------------  Zoom ------------------------------------------------------->





    <!----------------------------------------End Zoom ----------------------------------------------->
    
    

</asp:Content>


