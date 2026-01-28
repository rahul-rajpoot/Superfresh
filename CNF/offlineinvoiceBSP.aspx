<%@ Page Language="C#" AutoEventWireup="true" CodeFile="offlineinvoiceBSP.aspx.cs" Inherits="BO_offlineinvoiceBSP" %>

<%@ Register Src="~/UserControls/JqueryReferences.ascx" TagName="JqueryReferences" TagPrefix="uc1" %>
<%@ Register Assembly="AjaxControlToolkit" Namespace="AjaxControlToolkit" TagPrefix="cc1" %>
<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<html xmlns="http://www.w3.org/1999/xhtml">
<head>
    <link href="../Style/main.css" type="text/css" media="screen" />
    <script src="../js/jquery-1.8.3.min.js" type="text/javascript"></script>
    <link rel="stylesheet" href="../css/stylesheet.css" type="text/css" />
    <link rel="stylesheet" href="../css/dynamic.css" type="text/css" />
    <link rel="stylesheet" type="text/css" href="../popupmenu.css" />
    <link href="../Greybox/gb_styles.css" rel="stylesheet" type="text/css" />
    <script type="text/javascript" src="../popupmenu.js"></script>
    <script src="../Greybox/AJS.js" type="text/javascript"></script>
    <script src="../Greybox/AJS_fx.js" type="text/javascript"></script>
    <script src="../Greybox/gb_scripts.js" type="text/javascript"></script>
    <link href="http://ajax.googleapis.com/ajax/libs/jqueryui/1.8.1/themes/base/jquery-ui.css" rel="stylesheet" type="text/css" />
    <style type="text/css">
        .completionList {
            border: solid 1px Gray;
            margin: 0px;
            padding: 3px; /*height: 120px;*/
            overflow: auto;
            font-size: 8px;
            background-color: #FFFFFF;
            font-family: Verdana;
        }

        .listItem {
            color: #191919;
        }

        .itemHighlighted {
            background-color: #ADD6FF;
        }
    </style>
    <script type="text/javascript" src="http://ajax.googleapis.com/ajax/libs/jqueryui/1.8.1/jquery-ui.min.js"></script>
    <script language="javascript" type="text/javascript">

        function validate() {



            if (document.getElementById("ctl00_ContentPlaceHolder1_TabContainer1_TabPanel1_txtproductcode").value == "") {

                alert("Enter SKU");
                document.getElementById("ctl00_ContentPlaceHolder1_TabContainer1_TabPanel1_txtproductcode").focus();
                return false;
            }


        }


    </script>
    <script type="text/javascript">
        function SetContextKey() {
            $find('AutoCompleteExtender1').set_contextKey($get("<%=Hf_Sessionval.ClientID %>").value);
        }
        function SetContextKey1() {
            $find('AutoCompleteExtender3').set_contextKey($get("<%=Hf_Sessionval.ClientID %>").value);
        }
        function SetContextKey2() {
            $find('AutoCompleteExtender4').set_contextKey($get("<%=Hf_Sessionval.ClientID %>").value);
        }

    </script>
    <script>

        function getdetailsP() {
            debugger;
            var BRID = '';
            BRID = $get("<%=Hf_Sessionval.ClientID %>").value;
            var SubRATE = $get("<%=hf_subs_dis_rate.ClientID %>").value;
            var BRIDSTATEID = $get("<%=hf_branch_SID.ClientID %>").value;
            var ComsubId = $get("<%=hd_company.ClientID %>").value;
            var BARCODE = '';

            var SKUNO = '';

            var PNAME = document.getElementById('<%= txtproductname.ClientID%>').value;

            getPendingdispatch(BRID, BARCODE, SKUNO, PNAME, SubRATE, BRIDSTATEID, ComsubId);

        }
        function getdetailsB() {

            var BRID = '';
            BRID = $get("<%=Hf_Sessionval.ClientID %>").value;
            var SubRATE = $get("<%=hf_subs_dis_rate.ClientID %>").value;
            var BRIDSTATEID = $get("<%=hf_branch_SID.ClientID %>").value;
            var ComsubId = $get("<%=hd_company.ClientID %>").value;
            var BARCODE = document.getElementById('<%= txtbarcode.ClientID%>').value;

            var SKUNO = '';

            var PNAME = '';

            getPendingdispatch(BRID, BARCODE, SKUNO, PNAME, SubRATE, BRIDSTATEID, ComsubId);

        }
        function getdetailsSKU() {

            var BRID = '';
            BRID = $get("<%=Hf_Sessionval.ClientID %>").value;
            var SubRATE = $get("<%=hf_subs_dis_rate.ClientID %>").value;
            var BRIDSTATEID = $get("<%=hf_branch_SID.ClientID %>").value;
            var ComsubId = $get("<%=hd_company.ClientID %>").value;
            var BARCODE = '';

            var SKUNO = document.getElementById('<%= txtskuno.ClientID%>').value;

            var PNAME = '';

            getPendingdispatch(BRID, BARCODE, SKUNO, PNAME, SubRATE, BRIDSTATEID, ComsubId);

        }
        function getPendingdispatch(BRID1, BARCODE1, SKUNO1, PNAME1, SubRATE1, BRIDSTATEID1, ComsubId1) {

            jQuery.ajax({
                type: "POST",
                url: "getdataBO.asmx/GetPDetailsLot",

                data: "{brID:'" + BRID1 + "', pName:'" + PNAME1 + "', brcoDE:'" + BARCODE1 + "', SKUno:'" + SKUNO1 + "', MSUBRATE:'" + SubRATE1 + "', brIDStateID:'" + BRIDSTATEID1 + "', ComSUBID:'" + ComsubId1 + "'}",

                contentType: "application/json; charset=utf-8",
                dataType: "json",
                success: Pdetails,
                error: function (xhr, status, error) {

                }
            });
        }
        function Pdetails(msg) {

            var jsonData = msg.d;

            jQuery("#<%=txtbarcode.ClientID%>").val(jsonData[0].Prbarcode);
            jQuery("#<%=txtskuno.ClientID%>").val(jsonData[0].Prskuno);
            jQuery("#<%=txtproductname.ClientID%>").val(jsonData[0].PrName);



            jQuery("#<%=txtmrp1.ClientID%>").html(jsonData[0].MRP);
            jQuery("#<%=lblofferprice1.ClientID%>").html(jsonData[0].OfferPrice);
            jQuery("#<%=txtdp1.ClientID%>").html(jsonData[0].DP);


            jQuery("#<%=lbldiscountamt1.ClientID%>").html(jsonData[0].DISCOUNTAMOUNT);
            jQuery("#<%=txtbv1.ClientID%>").html(jsonData[0].POINTS);

            jQuery("#<%=lbltaxrate1.ClientID%>").html(jsonData[0].TAXRAT);
            jQuery("#<%=lbltaxamount1.ClientID%>").html(jsonData[0].TAXAMOUNT);

            jQuery("#<%=txtmrp.ClientID%>").val(jsonData[0].MRP);
            jQuery("#<%=lblofferprice.ClientID%>").val(jsonData[0].OfferPrice);
            jQuery("#<%=txtdp.ClientID%>").val(jsonData[0].DP);


            jQuery("#<%=lbldiscountamt.ClientID%>").val(jsonData[0].DISCOUNTAMOUNT);
            jQuery("#<%=txtbv.ClientID%>").val(jsonData[0].POINTS);

            jQuery("#<%=lbltaxrate.ClientID%>").val(jsonData[0].TAXRAT);
            jQuery("#<%=lbltaxamount.ClientID%>").val(jsonData[0].TAXAMOUNT);
            jQuery("#<%=txtAvailableqty.ClientID %>").val(jsonData[0].QTY);
            jQuery("#<%=txtqty.ClientID%>").val('1');



        }
    </script>
</head>
<body>
    <form id="form1" runat="server">
        <asp:ScriptManager ID="ScriptManager1" EnablePageMethods="true" runat="server" AsyncPostBackTimeout="36000">
        </asp:ScriptManager>
        <div>
            <style type="text/css">
                .alignset {
                    text-align: right;
                }

                .format td {
                    padding: 2px;
                    text-align: right;
                }


                body {
                }

                #container {
                    width: 99%;
                    margin: 0 auto;
                    height: auto;
                    border: 1px solid grey;
                }

                #header {
                    width: 99%;
                    margin: 0 auto;
                    height: 150px;
                }

                #topBar {
                    width: 100%;
                    height: 30px;
                    background-color: #FFCC01;
                    text-align: right;
                    font-family: Verdana;
                    font-size: 10pt;
                    background-image: url(../images/h31.png);
                }

                #bLeft {
                    width: 175px;
                    margin: 0;
                    min-height: 350px;
                    height: auto;
                    float: left;
                }

                #bRight {
                    margin: 0 0 0 176px;
                    border-left: 1px solid #FFCC01;
                }



                #pageTitle {
                    height: 25px;
                    color: White;
                    background-color: #0265CB;
                    text-align: left;
                    font-family: Verdana;
                    font-size: 10pt;
                    margin: 10px;
                    padding-left: 20px;
                    vertical-align: middle;
                }

                .subTitle {
                    padding: 0px 4px 0px 0px !important;
                    border-bottom: 1px solid red;
                }

                .PanelClass {
                    width: 100%;
                    height: 350px;
                }

                #pcard {
                    cursor: auto;
                    width: 220px;
                    float: right;
                    height: 130px;
                    z-index: 300;
                    background: url(../images/pcard.png) top center no-repeat;
                }

                #scard {
                    cursor: auto;
                    width: 100px;
                    float: right;
                    height: 130px;
                    z-index: 300;
                    margin-right: 20px;
                    background: url(../images/pureforsure.png) top center no-repeat;
                }

                #bcard {
                    cursor: auto;
                    width: 360px;
                    float: right;
                    height: 170px;
                    z-index: 300;
                    background: url(../images/bmlm1.png) top center no-repeat;
                }

                #bcard1 {
                    cursor: auto;
                    width: 250px;
                    float: right;
                    height: 100px;
                    z-index: 300;
                    background: url(../images/bmlm1.png) top center no-repeat;
                }


                #logo {
                    cursor: pointer;
                    width: 200px;
                    float: left;
                    height: 180px;
                    margin-left: -23px;
                    z-index: 300;
                    background: url(../images/newlogo.jpg) top center no-repeat;
                }

                #footer {
                    background-color: #2A2A2A;
                    height: 70px;
                    border-top: solid 5px #0C0C0C;
                }

                    #footer .f_cntnt {
                        width: 950px;
                        margin: 0 auto;
                        padding-top: 0;
                        line-height: 1.4em;
                        color: #666;
                    }

                .infoTable {
                    border: 1px solid #389Bc5;
                    font-family: Verdana;
                    font-size: small;
                    background-color: white;
                    width: 90%;
                    margin: 5px 5px 5px 5px;
                }

                    .infoTable td {
                        font-family: Verdana;
                        font-size: x-small;
                        color: black;
                    }


                .headerBg {
                    background-color: #14ABF2;
                }

                .header_top_bg {
                    background: url(../images/header_top_bg.gif) left top repeat-x;
                    background-color: #a47cc9;
                    margin: 0px;
                    padding: 0px;
                }

                .formTitle {
                    font-family: Verdana;
                    font-size: 10px;
                    color: white;
                    font-weight: 600;
                    padding-left: 25px;
                    text-align: left;
                    vertical-align: middle;
                    background-color: #0265CB;
                    background-repeat: repeat-x;
                    word-spacing: 0em;
                    height: 40px;
                }

                .vrdana12 {
                    font-family: Verdana, Arial, Helvetica, sans-serif;
                    font-size: 10px;
                    font-weight: normal;
                    color: #7e7e7e;
                    text-decoration: none;
                }

                .signup {
                    font-family: Verdana, Arial, Helvetica, sans-serif;
                    font-size: 18px;
                    font-weight: bold;
                    color: #804389;
                    text-decoration: none;
                }

                .repOdd {
                    font-family: Verdana;
                    font-size: xx-small;
                    background-color: #E7E7FF;
                    color: #4A3C8C;
                    line-height: 20px;
                }

                .repEven {
                    font-family: Verdana;
                    font-size: xx-small;
                    background-color: #F7F7F7;
                    color: #4A3C8C;
                    line-height: 20px;
                }

                .right {
                    border-bottom-width: 1px;
                    border-bottom-style: solid;
                    border-bottom-color: #A19D9D;
                    background-image: url(../images/head_bg.jpg); /*background-image:url(../Images/MenuBack.jpg);#059BD8;  background-color:#DBD3D3;*/
                    color: green;
                    height: auto;
                    text-align: left;
                    width: 100%;
                    font-family: Verdana;
                    font-size: small;
                    font-weight: 400;
                    color: White;
                }

                .repHeader {
                    font-family: Verdana;
                    font-size: x-small;
                    text-align: Center;
                    color: White;
                    font-weight: normal;
                    height: 25px; /*background-image: url(but_bar.gif);*/
                    background-color: #0265CB;
                }

                    .repHeader a {
                        color: white;
                        text-align: Center;
                        text-decoration: none;
                    }

                .repFooter {
                    font-family: Verdana;
                    font-size: x-small;
                    color: white;
                    background-color: #0265CB;
                    line-height: 30px;
                }

                .repPage {
                    font-family: Verdana;
                    font-size: x-small;
                    color: Black;
                    height: 15px;
                    vertical-align: middle;
                    background-color: #E7E7FF;
                }

                .button {
                    background-color: #417ECE;
                    color: white;
                }

                .grdHeader {
                    background-color: #FFCC01;
                }

                .bg_grey {
                    background-color: #d6e9ff;
                }

                .bg_pale {
                    background-color: #ffc;
                    border-bottom: solid 1px #ccc;
                }

                .empty {
                    background-image: url(../images/diamond.png);
                    border: 1px solid black;
                    color: White;
                }

                .Reg {
                    background-image: url(../images/base.PNG);
                    border: 1px solid black;
                    color: White;
                }

                .Active {
                    background-image: url(../images/base_green.png);
                    border: 1px solid black;
                    color: White;
                }

                .EmptyBoard {
                    border: dotted 1px #000000;
                }

                .default {
                    background-image: url(../images/base.png);
                    border: 1px solid #000000;
                }

                .border1 {
                    background-image: url(../images/base.png);
                    border: 1px solid #000000;
                    font: normal 12px Tahoma, "Lucida Grande", "Trebuchet MS", Helvetica, sans-serif;
                    color: white;
                }

                .border2 {
                    background-image: url(../images/bronze.png);
                    border-top-width: 1px;
                    border-right-width: 1px;
                    border-bottom-width: 1px;
                    border-left-width: 1px;
                    border-top-style: solid;
                    border-right-style: solid;
                    border-bottom-style: solid;
                    border-left-style: solid;
                    border-top-color: #000000;
                    border-right-color: #000000;
                    border-bottom-color: #000000;
                    border-left-color: #000000;
                    font: normal 12px Tahoma, "Lucida Grande", "Trebuchet MS", Helvetica, sans-serif;
                    color: #000000;
                }

                .border3 {
                    background-image: url(../images/silver.png);
                    border-top-width: 1px;
                    border-right-width: 1px;
                    border-bottom-width: 1px;
                    border-left-width: 1px;
                    border-top-style: solid;
                    border-right-style: solid;
                    border-bottom-style: solid;
                    border-left-style: solid;
                    border-top-color: #000000;
                    border-right-color: #000000;
                    border-bottom-color: #000000;
                    border-left-color: #000000;
                    font: normal 12px Tahoma, "Lucida Grande", "Trebuchet MS", Helvetica, sans-serif;
                    color: #000000;
                }

                .border4 {
                    background-image: url(../images/golden.png);
                    border-top-width: 1px;
                    border-right-width: 1px;
                    border-bottom-width: 1px;
                    border-left-width: 1px;
                    border-top-style: solid;
                    border-right-style: solid;
                    border-bottom-style: solid;
                    border-left-style: solid;
                    border-top-color: #000000;
                    border-right-color: #000000;
                    border-bottom-color: #000000;
                    border-left-color: #000000;
                    font: normal 12px Tahoma, "Lucida Grande", "Trebuchet MS", Helvetica, sans-serif;
                    color: #000000;
                }

                .border5 {
                    background-image: url(../images/diamond.png);
                    border-top-width: 1px;
                    border-right-width: 1px;
                    border-bottom-width: 1px;
                    border-left-width: 1px;
                    border-top-style: solid;
                    border-right-style: solid;
                    border-bottom-style: solid;
                    border-left-style: solid;
                    border-top-color: #000000;
                    border-right-color: #000000;
                    border-bottom-color: #000000;
                    border-left-color: #000000;
                    font: normal 12px Tahoma, "Lucida Grande", "Trebuchet MS", Helvetica, sans-serif;
                    color: #000000;
                }

                .currentborderd1 {
                    background-image: url(../images/base.png);
                    border-top-width: 3px;
                    border-right-width: 3px;
                    border-bottom-width: 3px;
                    border-left-width: 3px;
                    border-top-style: solid;
                    border-right-style: solid;
                    border-bottom-style: solid;
                    border-left-style: solid;
                    border-top-color: YELLOW;
                    border-right-color: YELLOW;
                    border-bottom-color: YELLOW;
                    border-left-color: YELLOW;
                    background-repeat: repeat-x;
                    font-family: Verdana;
                    color: #ffffff;
                }

                .currentborderd2 {
                    background-image: url(../images/bronze.png);
                    border-top-width: 3px;
                    border-right-width: 3px;
                    border-bottom-width: 3px;
                    border-left-width: 3px;
                    border-top-style: solid;
                    border-right-style: solid;
                    border-bottom-style: solid;
                    border-left-style: solid;
                    border-top-color: YELLOW;
                    border-right-color: YELLOW;
                    border-bottom-color: YELLOW;
                    border-left-color: YELLOW;
                    background-repeat: repeat-x;
                    font-family: Verdana;
                    color: #000000;
                }

                .currentborderd3 {
                    background-image: url(../images/silver.png);
                    border-top-width: 3px;
                    border-right-width: 3px;
                    border-bottom-width: 3px;
                    border-left-width: 3px;
                    border-top-style: solid;
                    border-right-style: solid;
                    border-bottom-style: solid;
                    border-left-style: solid;
                    border-top-color: YELLOW;
                    border-right-color: YELLOW;
                    border-bottom-color: YELLOW;
                    border-left-color: YELLOW;
                    background-repeat: repeat-x;
                    font-family: Verdana;
                    color: #000000;
                }

                .currentborderd4 {
                    background-image: url(../images/golden.png);
                    border-top-width: 3px;
                    border-right-width: 3px;
                    border-bottom-width: 3px;
                    border-left-width: 3px;
                    border-top-style: solid;
                    border-right-style: solid;
                    border-bottom-style: solid;
                    border-left-style: solid;
                    border-top-color: YELLOW;
                    border-right-color: YELLOW;
                    border-bottom-color: YELLOW;
                    border-left-color: YELLOW;
                    background-repeat: repeat-x;
                    font-family: Verdana;
                    color: #000000;
                }

                .currentborderd5 {
                    background-image: url(../images/diamond.png);
                    border-top-width: 3px;
                    border-right-width: 3px;
                    border-bottom-width: 3px;
                    border-left-width: 3px;
                    border-top-style: solid;
                    border-right-style: solid;
                    border-bottom-style: solid;
                    border-left-style: solid;
                    border-top-color: YELLOW;
                    border-right-color: YELLOW;
                    border-bottom-color: YELLOW;
                    border-left-color: YELLOW;
                    background-repeat: repeat-x;
                    font-family: Verdana;
                    color: #000000;
                }
            </style>
            <script type="text/javascript">
                function myfunc() {
                    return false;
                }
            </script>
            <script type="text/javascript" src="http://ajax.googleapis.com/ajax/libs/jquery/1.3.2/jquery.min.js"></script>
            <script src="../Greybox/AJS.js" type="text/javascript"></script>
            <script src="../Greybox/AJS_fx.js" type="text/javascript"></script>
            <script src="../Greybox/gb_scripts.js" type="text/javascript"></script>
            <script type="text/javascript">
                GB_myShow = function (caption, url, height, width, is_reload_on_close) {
                    var options = {
                        caption: caption,
                        height: height || 500,
                        width: width || 500,
                        center_win: true,
                        fullscreen: false,
                        overlay_click_close: true,
                        show_loading: true,
                        reload_on_close: is_reload_on_close || false
                    }
                    var win = new GB_Window(options);
                    return win.show(url);
                }
            </script>
            <style type="text/css">
                .tableHeading {
                    background-image: url("../../images/bullet.gif");
                    background-repeat: no-repeat;
                    background-position: left;
                    font-family: Verdana;
                    font-size: 10px;
                    text-align: left;
                    padding-left: 30px;
                    height: 12px;
                    border-bottom: 1px solid #0099CC;
                    vertical-align: middle;
                    color: Black;
                    font-weight: Bold;
                    word-spacing: 2px;
                }

                .table {
                    box-shadow: inset 0px 0px 8px #90B6D8;
                    border: 1px solid #0099CC;
                    font-family: Verdana;
                    font-size: 10px;
                    color: Black;
                }

                .button {
                    background-image: url('../Images/but_add.gif');
                    cursor: pointer;
                }

                .buttoncancel {
                    background-image: url('../Images/but_cancel.gif');
                    cursor: pointer;
                }

                .buttonsale {
                    background-image: url('../Images/but_submit1.gif');
                    cursor: pointer;
                }

                .buttonprint {
                    background-image: url('../Images/buts_print.gif');
                    cursor: pointer;
                }
            </style>
            <script type="text/javascript" language="javascript">

                function IsNumeric(sText) {
                    var ValidChars = "0123456789";
                    var IsNumber = true;
                    var Char;
                    for (i = 0; i < sText.length && IsNumber == true; i++) {
                        Char = sText.charAt(i);
                        if (ValidChars.indexOf(Char) == -1) {
                            IsNumber = false;
                        }
                    }
                    return IsNumber;
                }


                function Validate() {

                    if (document.getElementById("<%=txtqty.ClientID%>").value == 0) {
                        alert("Enter  Product Quantity..");
                        document.getElementById("<%=txtqty.ClientID%>").focus();
                        return false;

                    }
                    var cc = document.getElementById("<%=txtqty.ClientID%>").value;
                    if (!IsNumeric(cc)) {
                        alert("Enter Numeric Product Quantity");
                        return false;
                    }

                }
            </script>
            <script language="javascript" type="text/javascript">

                function validate() {

                    if (document.getElementById("ctl00_ContentPlaceHolder1_TextBox1").value == "") {

                        alert("Enter OTP.");

                        return false;

                    }
                }
            </script>
            <script type="text/javascript">
                function SearchText() {
                    $(".autosuggest").autocomplete({
                        source: function (request, response) {
                            $.ajax({
                                type: "POST",
                                contentType: "application/json; charset=utf-8",
                                url: "Default.aspx/GetAutoCompleteData",
                                data: "{'username':'" + document.getElementById('txtSearch').value + "'}",
                                dataType: "json",
                                success: function (data) {

                                    response(data.d);

                                },
                                error: function (result) {

                                    alert("Error");
                                }
                            });
                        }
                    });
                }
            </script>
            <div class="content_pane_cont" id="divundermaintance" runat="server" visible="false" style="text-align: center;">

                <asp:Label ID="lblOffLinemode" runat="server" Visible="False" Text="Online billing is not applicable in this Branch/PDP!" Font-Size="30px" ForeColor="#FF6699" Style="font-weight: 700"></asp:Label>
                <asp:Label ID="lbllockStore" runat="server" Visible="False" Text="Your account is temporarily disabled, recharge your ledger/stock account !"
                    Font-Size="30px" ForeColor="#FF6699" Style="font-weight: 700"></asp:Label>
            </div>
            <div runat="server" class="content_pane_cont" id="contentPane" align="center">
                <asp:UpdatePanel ID="updatecust" runat="server">
                    <ContentTemplate>
                        <table width="100%" class="table" style="overflow-y: scroll;" cellpadding="0" cellspacing="0">
                            <tr style="height: 20px; vertical-align: middle;">
                                <td align="right" colspan="2">Customer Source :
                                </td>
                                <td colspan="2">
                                    <asp:DropDownList ID="ddlcustomer" Enabled="false" Font-Size="10px" runat="server" Width="145px">
                                        <%--<asp:ListItem Value="0" Selected="True">Select Source</asp:ListItem>--%>
                                    </asp:DropDownList>
                                    <asp:HiddenField ID="hd_company" runat="server" Value="0" />
                                </td>
                                <td>By Cash :</td>
                                <td>
                                    <asp:CheckBox ID="chkbycash" runat="server" OnCheckedChanged="chkbycash_CheckedChanged" AutoPostBack="true" />
                                </td>
                                <td align="right" colspan="2">Enter User ID :
                                </td>
                                <td colspan="2">
                                    <asp:TextBox ID="txtemailid" runat="server" CssClass="form-text required" Font-Size="10px" ValidationGroup="g1" Width="150px">
                                    </asp:TextBox>
                                    <cc1:AutoCompleteExtender ServiceMethod="grahakMember" MinimumPrefixLength="2" CompletionInterval="100" EnableCaching="false" CompletionSetCount="10" TargetControlID="txtemailid" ID="AutoCompleteExtender2" runat="server" FirstRowSelected="false" CompletionListCssClass="completionList" UseContextKey="true" CompletionListHighlightedItemCssClass="itemHighlighted" CompletionListItemCssClass="listItem">
                                    </cc1:AutoCompleteExtender>
                                    <asp:RequiredFieldValidator ID="RequiredFieldValidator2" runat="server" ControlToValidate="txtemailid" Display="Dynamic" ErrorMessage="Enter Email ID/User ID" SetFocusOnError="True" ValidationGroup="g1">*</asp:RequiredFieldValidator>
                                    &nbsp;&nbsp;
                                <asp:ImageButton ID="btnsubmit" runat="server" ImageUrl="~/images/but_submit1.gif" ValidationGroup="g1" OnClick="btnsubmit_Click" Text="Submit" CausesValidation="true" Style="vertical-align: bottom;" />&nbsp;&nbsp;&nbsp;
                                <asp:Label ID="LblmsgSource" runat="server" ForeColor="Red" Font-Size="10px"></asp:Label>
                                    <asp:ValidationSummary ID="validatesumm" runat="server" ValidationGroup="g1" ShowMessageBox="true" />
                                </td>
                            </tr>
                            <tr id="tduserdetail" runat="server" visible="false" style="height: 20px;">
                                <td align="right">User ID :
                                </td>
                                <td>
                                    <asp:Label ID="Lblloginid" runat="server"></asp:Label>
                                </td>
                                <td align="right">Name :
                                </td>
                                <td>
                                    <asp:Label ID="lblcustname" runat="server"></asp:Label>
                                </td>
                                <td align="right">Discount UpTo:
                                </td>
                                <td>
                                    <asp:Label ID="lblmembership" runat="server"></asp:Label>%
                                </td>
                                <td align="right">Contact No.
                                </td>
                                <td>
                                    <asp:Label ID="lblcontactno" runat="server"></asp:Label>
                                </td>
                            </tr>
                        </table>
                        <table id="tblcustomerdetail" runat="server" style="width: 100%; text-align: left;" class="table">
                            <tr>
                                <td class="tableHeading" colspan="3" style="width: 18%; text-align: left;" align="left">Customer Details :
                                </td>
                                <td colspan="3" align="right" style="width: 18%; padding-right: 20px; border-bottom: 1px solid #09C">
                                    <asp:CheckBox ID="chksame" runat="server" Checked="true" AutoPostBack="true" OnCheckedChanged="chksame_CheckedChanged" Enabled="false"></asp:CheckBox>&nbsp;&nbsp;Bill On my name
                                </td>
                            </tr>
                            <tr style="height: 25px;">
                                <td align="right">Customer Name :&nbsp; &nbsp;
                                </td>
                                <td align="left">
                                    <asp:TextBox ID="txtbillingname" Width="167px" runat="server" Font-Size="10px" Enabled="false"></asp:TextBox>
                                </td>
                                <td align="right">Mobile :&nbsp; &nbsp;
                                </td>
                                <td align="left">
                                    <asp:TextBox ID="txtbillmobile" Width="167px" MaxLength="10" Font-Size="10px" runat="server" Value="" Enabled="false"></asp:TextBox>
                                </td>
                                <td align="right">Email ID<span style="color: Red;">*</span> : &nbsp; &nbsp;
                                </td>
                                <td align="left">
                                    <asp:TextBox ID="txtbillemail" Width="167px" runat="server" Font-Size="10px" Enabled="false"></asp:TextBox>
                                </td>
                            </tr>
                            <tr style="height: 25px;">
                                <td align="right">Address :&nbsp; &nbsp;
                                </td>
                                <td align="left">
                                    <asp:TextBox ID="txtbillingaddress" runat="server" Font-Size="10px" Width="166px" TextMode="MultiLine" Enabled="false"></asp:TextBox>
                                </td>
                                <td align="right">State :&nbsp; &nbsp;
                                </td>
                                <td align="left">
                                    <asp:TextBox ID="ddlbillingstate" runat="server" Width="168px" Font-Size="10px" Enabled="false">
                                   
                                    </asp:TextBox>
                                </td>
                                <%-- <td align="right">
                                District :&nbsp;&nbsp;&nbsp;&nbsp;
                            </td>
                            <td align="left">
                                <asp:DropDownList ID="ddlbillingdistrict" runat="server" AutoPostBack="true" Enabled="false" Font-Size="10px" OnSelectedIndexChanged="ddlbillingdistrict_SelectedIndexChanged" Width="168px">
                                </asp:DropDownList>
                            </td>--%>
                                <td align="right">City : &nbsp;&nbsp;
                                </td>
                                <td align="left">
                                    <asp:TextBox ID="ddlbillingcity" runat="server" Width="168px" Font-Size="10px" Enabled="false">
                                    
                                    </asp:TextBox>
                                </td>
                            </tr>
                            <tr style="height: 25px;">

                                <td align="right">Pin Code :&nbsp; &nbsp;
                                </td>
                                <td align="left">
                                    <asp:TextBox ID="txtbillingpin" Width="167px" Enabled="false" Font-Size="10px" runat="server"></asp:TextBox>
                                </td>
                                <td align="right" style="display: none">Current Month BV:&nbsp; &nbsp;
                                <asp:HiddenField ID="hf_branch_SID" runat="server" Value="0" />
                                </td>
                                <td align="left" style="display: none">
                                    <asp:Label ID="lblPreviousBV" Width="167px" Enabled="false" Font-Size="10px" runat="server">0</asp:Label>
                                    <asp:HiddenField ID="hf_subs_dis_rate" runat="server" Value="0.00" />
                                </td>
                            </tr>
                        </table>
                        <%--  </ContentTemplate>--%>
                        <%-- <Triggers>
                    <asp:PostBackTrigger ControlID="btnsubmit" />
                </Triggers>--%>
                        <%--  </asp:UpdatePanel>--%>
                        <br />
                        <table align="center" cellpadding="0" cellspacing="0" width="100%">
                            <tr>
                                <td align="center">
                                    <%-- <asp:UpdatePanel ID="UpdatePanel1" runat="server">
                            <ContentTemplate>--%>
                                    <table id="Table1" style="width: 100%;" runat="server" class="table" rules="rows">
                                        <tr>
                                            <td colspan="4" style="width: 30%;" class="tableHeading">
                                                <asp:Image ID="imgtotalamt" runat="server" Height="20px" ToolTip="Total Amount" CssClass="product_view" HoverCssClass="popupHover" PopupPosition="right" OffsetX="0" OffsetY="0" PopDelay="50" Style="vertical-align: middle;" ImageUrl="~/image/total_menu_icon.png" />&nbsp;&nbsp;&nbsp; Product&#39;s Details
                                            </td>
                                            <td colspan="5" style="width: 70%; height: 35px;" align="left" class="tableHeading">
                                                <asp:Label ID="lblAddtolist" runat="server" ForeColor="Green" EnableViewState="false"></asp:Label>
                                                <asp:UpdateProgress ID="UpdateProgress1" AssociatedUpdatePanelID="updatecust" runat="server">
                                                    <ProgressTemplate>
                                                        <img src="../image/progress new.gif" alt="Please Wait.." />
                                                    </ProgressTemplate>
                                                </asp:UpdateProgress>
                                            </td>
                                        </tr>
                                        <tr style="height: 20px;">
                                            <td align="right" style="padding-right: 5px; width: 10%;">BARCODE :
                                            </td>
                                            <td align="left" colspan="3" style="width: 20%;">
                                                <asp:TextBox ID="txtbarcode" runat="server" Font-Size="9px" placeholder="Scan BARCODE" Width="150px" onchange="getdetailsB()" Style="text-transform: capitalize;"></asp:TextBox>
                                            </td>
                                            <td align="right" colspan="1" style="padding-right: 5px; width: 10%;">SKU No.:
                                            </td>
                                            <td align="left" colspan="1" style="padding-right: 5px; width: 10%;">
                                                <asp:HiddenField ID="Hf_Sessionval" runat="server" />
                                                <asp:TextBox ID="txtskuno" runat="server" Font-Size="10px" TabIndex="1" Width="150px" onchange="getdetailsSKU()" Style="text-transform: capitalize;" onkeyup="SetContextKey()" placeholder="Type SKU No."></asp:TextBox>
                                                <cc1:AutoCompleteExtender ServiceMethod="GetSKUNOList" MinimumPrefixLength="2" CompletionInterval="100" EnableCaching="false" CompletionSetCount="10" TargetControlID="txtskuno" UseContextKey="true" ID="AutoCompleteExtender1" runat="server" FirstRowSelected="false" CompletionListCssClass="completionList" CompletionListHighlightedItemCssClass="itemHighlighted" CompletionListItemCssClass="listItem">
                                                </cc1:AutoCompleteExtender>
                                            </td>
                                            <td align="right" colspan="1" style="padding-right: 5px; width: 10%;">Product Name :
                                            </td>
                                            <td colspan="2" align="left" style="width: 40%">
                                                <asp:TextBox ID="txtproductname" runat="server" Font-Size="9px" onkeyup="SetContextKey1()" placeholder="Type Product Name" Width="300px" onchange="getdetailsP()"></asp:TextBox>
                                                <cc1:AutoCompleteExtender ServiceMethod="getproductList" MinimumPrefixLength="2" CompletionInterval="100" EnableCaching="false" CompletionSetCount="10" TargetControlID="txtproductname" UseContextKey="true" ID="AutoCompleteExtender3" runat="server" FirstRowSelected="false" CompletionListCssClass="completionList" CompletionListHighlightedItemCssClass="itemHighlighted" CompletionListItemCssClass="listItem">
                                                </cc1:AutoCompleteExtender>
                                            </td>
                                        </tr>
                                        <tr style="height: 20px;">
                                            <td align="right" style="padding-right: 5px; width: 10%">MRP :
                                            </td>
                                            <td align="left" style="width: 5%">
                                                <asp:Label ID="txtmrp1" runat="server">0.00</asp:Label>
                                                <div style="display: none;">
                                                    <asp:TextBox ID="txtmrp" runat="server" Width="5px" Visible="true"></asp:TextBox>
                                                </div>
                                            </td>
                                            <td align="right" style="padding-right: 10px;">Offer Price :
                                            </td>
                                            <td align="left" style="width: 5%">
                                                <asp:Label ID="lblofferprice1" runat="server">0.00</asp:Label>
                                                <div style="display: none;">
                                                    <asp:TextBox ID="lblofferprice" runat="server" Width="5px"></asp:TextBox>
                                                </div>
                                            </td>
                                            <td align="right" style="width: 5%">DP/SP :&nbsp;&nbsp;
                                            </td>
                                            <td align="left" style="width: 5%">
                                                <asp:Label ID="txtdp1" runat="server">0.00</asp:Label>
                                                <div style="display: none;">
                                                    <asp:TextBox ID="txtdp" runat="server" Width="5px" Visible="true"></asp:TextBox>
                                                </div>
                                            </td>
                                            <td align="right" style="padding-right: 10px; width: 15%">Tax :&nbsp;&nbsp;
                                            </td>
                                            <td align="left" colspan="2" style="width: 5%">(<asp:Label ID="lbltaxrate1" runat="server"></asp:Label>%)
                                            <div style="display: none;">
                                                <asp:TextBox ID="lbltaxrate" runat="server" Width="5px" Visible="true"></asp:TextBox><asp:TextBox ID="lbltaxamount" runat="server" Width="5px" Visible="true"></asp:TextBox>
                                            </div>
                                                <asp:Label ID="lbltaxamount1" runat="server" ToolTip="Applicable Tax Rate"></asp:Label>
                                            </td>
                                        </tr>
                                        <tr style="height: 20px;">
                                            <td align="right" style="padding-right: 5px;">Items Added:
                                            </td>
                                            <td align="left">
                                                <asp:Label ID="lblnoofitems" runat="server">0</asp:Label>
                                            </td>
                                            <td align="right">Save :
                                            </td>
                                            <td align="left" colspan="2">
                                                <div style="display: none;">
                                                    <asp:TextBox ID="lbldiscountamt" runat="server" Width="5px" Visible="true"></asp:TextBox>
                                                </div>
                                                <asp:Label ID="lbldiscountamt1" runat="server">0.00</asp:Label>
                                            </td>
                                            <td align="right" colspan="1">Retail Point :
                                            </td>
                                            <td align="left" style="padding-right: 0px; width: 10%">
                                                <asp:Label ID="txtbv1" runat="server"></asp:Label>
                                                <div style="display: none;">
                                                    <asp:TextBox ID="txtbv" runat="server" Width="5px" Visible="true"></asp:TextBox>
                                                </div>
                                            </td>
                                            <td align="right" style="width: 25%">Available Qty.:<asp:TextBox ID="txtAvailableqty" runat="server" Font-Size="10px" Enabled="false" Width="40px"></asp:TextBox>
                                                Qty<span style="color: Red;">*</span> :
                                            <asp:TextBox ID="txtqty" runat="server" ValidationGroup="g2" CausesValidation="True" Font-Size="10px" Width="40px" AutoPostBack="false">1</asp:TextBox>
                                                <cc1:FilteredTextBoxExtender ID="FilteredTextBoxExtender2" TargetControlID="txtqty" FilterType="Numbers" runat="server">
                                                </cc1:FilteredTextBoxExtender>
                                                <asp:RequiredFieldValidator ID="RequiredFieldValidator1" SetFocusOnError="true" ControlToValidate="txtqty" runat="server" ForeColor="Red" ValidationGroup="v1" ErrorMessage="Enter Quantity">*</asp:RequiredFieldValidator>
                                                <asp:RangeValidator ID="RangeValidator1" MinimumValue="1" ValidationGroup="v1" MaximumValue="99999" runat="server" SetFocusOnError="true" ControlToValidate="txtqty" ErrorMessage="Please Enter at lest 1 quantity." ForeColor="Red">*</asp:RangeValidator>
                                            </td>
                                            <td align="center" style="width: 10%">
                                                <asp:ImageButton ID="btnAdd" OnClick="btnAdd_Click" runat="server" ValidationGroup="v1" ImageUrl="~/Images/but_add.gif" ToolTip="Add" Width="45px" Style="vertical-align: bottom;"></asp:ImageButton>
                                                &nbsp;<asp:ImageButton ID="ImageButton1" runat="server" ImageUrl="~/images/but_reset.gif" Style="vertical-align: bottom;" ToolTip="Reset" Width="45px" OnClick="btncancel_Click"></asp:ImageButton>
                                            </td>
                                        </tr>
                                        <tr style="height: 20px;">
                                            <td colspan="9" align="center">
                                                <asp:Label ID="lblMsg" runat="server" Font-Names="Verdana" EnableViewState="false" ForeColor="Red"></asp:Label>
                                                <asp:ValidationSummary ID="ValidationSummary1" runat="server" ValidationGroup="v1" ShowMessageBox="True"></asp:ValidationSummary>
                                            </td>
                                        </tr>
                                    </table>
                                    <%-- </ContentTemplate>--%>
                                    <%-- <Triggers>
                                <asp:PostBackTrigger ControlID="btnAdd" />
                            </Triggers>--%>
                                    <%--  </asp:UpdatePanel>--%>
                                </td>
                            </tr>
                            <tr>
                                <td align="center" width="100%">
                                    <table width="100%">
                                        <tr>
                                            <td align="center" id="tdhide">
                                                <asp:Repeater ID="GridView1" runat="server" OnItemCommand="GridView1_ItemCommand" OnItemDataBound="GridView1_ItemDataBound">
                                                    <HeaderTemplate>
                                                        <table id="tblDataTables" cellpadding="0" cellspacing="0" style="width: 100%;">
                                                            <thead>
                                                                <tr style="background-color: #0D67B5; line-height: 20px; color: White; font-size: 9px; font-family: Verdana;">
                                                                    <th align="center" style="width: 2%;">#
                                                                    </th>
                                                                    <th align="center" style="width: 13%;">SKU No.
                                                                    </th>
                                                                    <th align="center" style="width: 20%;">Product Name
                                                                    </th>
                                                                    <th align="center" style="width: 7%;">Unit
                                                                    </th>
                                                                    <th align="center" style="width: 5%;">R.Points
                                                                    </th>
                                                                    <th align="center" style="width: 5%;">MRP
                                                                    </th>
                                                                    <th align="center" style="width: 5%;">Discount
                                                                    </th>
                                                                    <th align="center" style="width: 5%;">OP/SP
                                                                    </th>
                                                                    <th align="center" style="width: 5%;">Qty.
                                                                    </th>
                                                                    <th align="center" style="width: 10%;">Tax Amt.
                                                                    </th>
                                                                    <th align="center" style="width: 8%;">
                                                                        <asp:Label ID="lbltr" runat="server" Text="TRP" ToolTip="Total Retail Point"></asp:Label>
                                                                    </th>
                                                                    <th align="center" style="width: 8%;">Amount
                                                                    </th>
                                                                    <th align="center" style="width: 7%;">Remove
                                                                    </th>
                                                                </tr>
                                                            </thead>
                                                    </HeaderTemplate>
                                                    <ItemTemplate>
                                                        <tr class="table">
                                                            <td colspan="13" align="center">
                                                                <table width="100%" cellpadding="0" cellspacing="0">
                                                                    <tr>
                                                                        <td align="center" style="width: 2%;">
                                                                            <%# Container.ItemIndex + 1 %>.
                                                                        </td>
                                                                        <td align="left" style="width: 13%;">
                                                                            <asp:Label ID="lblPcode" runat="server" Text='<%#Eval("pcode") %>'></asp:Label>
                                                                            <asp:HiddenField ID="Pid" runat="server" Value='<%#Eval("pid") %>' />
                                                                            <asp:HiddenField ID="HDMDpercentage" runat="server" Value='<%#Eval("MDpercentageRate") %>' />
                                                                            <asp:HiddenField ID="hftme" runat="server" Value='<%#Eval("ME") %>' />
                                                                        </td>
                                                                        <td align="left" style="width: 20%;">
                                                                            <asp:Label ID="lblPName" runat="server" Text='<%#Eval("pname") %>'></asp:Label>
                                                                        </td>
                                                                        <td align="center" style="width: 7%;">
                                                                            <asp:Label ID="lblunit" runat="server" Text='<%#Eval("unit") %>'></asp:Label>
                                                                        </td>
                                                                        <td align="center" style="width: 5%;">
                                                                            <asp:Label ID="lblmrp" runat="server" Text='<%#Eval("points","{0:f}") %>'></asp:Label>
                                                                        </td>
                                                                        <td align="center" style="width: 5%;">
                                                                            <asp:Label ID="lblUnitPrice" runat="server" Text='<%#Eval("MRP") %>'></asp:Label>
                                                                            <asp:Label ID="lblofferprice" runat="server" Visible="false" Text='<%#Eval("offerprice","{0:f}") %>'></asp:Label>
                                                                        </td>
                                                                        <td align="center" style="width: 5%;">
                                                                            <asp:Label ID="lblMdiscount" runat="server" Text='<%#Eval("Mdiscout","{0:f}") %>'></asp:Label>
                                                                        </td>
                                                                        <td align="center" style="width: 5%;">
                                                                            <asp:Label ID="lbldprice" runat="server" Text='<%#Eval("dp","{0:f}") %>' Visible="true"></asp:Label>
                                                                        </td>
                                                                        <td align="center" style="width: 5%;">
                                                                            <asp:Label ID="txtqty" runat="server" Text='<%# Eval("qty") %>'></asp:Label>
                                                                        </td>
                                                                        <td align="center" style="width: 10%;">(<asp:Label ID="lbltaxrate" runat="server" Text='<%#Eval("Taxrate","{0:f}") %>' Visible="true"></asp:Label>)
                                                                        <asp:Label ID="lbltaxamount" runat="server" Text='<%#Eval("Taxrateamt","{0:f}") %>' Visible="true"></asp:Label>
                                                                        </td>
                                                                        <td align="center" style="width: 8%;">
                                                                            <asp:Label ID="lbltbv" runat="server" Text='<%# Eval("totalpoints","{0:f}") %>'></asp:Label>
                                                                        </td>
                                                                        <td align="center" style="width: 8%;">
                                                                            <asp:Label ID="lbltdp" runat="server" Text='<%# Eval("Amount","{0:f}") %>'></asp:Label>
                                                                        </td>
                                                                        <td align="center" style="width: 7%;">
                                                                            <asp:ImageButton ID="imgbtn" runat="server" Height="30" ImageUrl="~/images/Remove_icon.png" OnClientClick="return confirm('Are you sure you want to Remove this product?');" CommandName="Delete" CommandArgument='<%#Eval("pid") %>' />
                                                                        </td>
                                                                    </tr>
                                                                    <tr id="trcombo" runat="server">
                                                                        <td colspan="13" style="font-size: 10px;">
                                                                            <asp:GridView ID="GridView2" AutoGenerateColumns="False" ForeColor="Green" ShowFooter="false" ShowHeader="false" runat="server" Width="100%">
                                                                                <Columns>
                                                                                    <asp:TemplateField HeaderText="Sl. No." HeaderStyle-HorizontalAlign="Left">
                                                                                        <ItemStyle HorizontalAlign="Center" BorderStyle="None" Width="2%" />
                                                                                        <ItemTemplate>
                                                                                            <asp:Label ID="Label1" runat="server" Text="<%# Container.DataItemIndex+1 %>"></asp:Label>.
                                                                                        </ItemTemplate>
                                                                                    </asp:TemplateField>
                                                                                    <asp:TemplateField HeaderText="SKU No." HeaderStyle-HorizontalAlign="Left">
                                                                                        <ItemStyle HorizontalAlign="Left" BorderStyle="None" Width="13%" />
                                                                                        <ItemTemplate>
                                                                                            <asp:Label ID="Gpcode" runat="server" Text='<%# Eval("pCode")%>'></asp:Label>
                                                                                        </ItemTemplate>
                                                                                        <ItemStyle BorderStyle="None" />
                                                                                    </asp:TemplateField>
                                                                                    <asp:TemplateField HeaderText="Product Name" HeaderStyle-HorizontalAlign="Left">
                                                                                        <ItemStyle HorizontalAlign="Left" BorderStyle="None" Width="20%" />
                                                                                        <ItemTemplate>
                                                                                            <asp:Label ID="lbl1" runat="server" Text='<%# Eval("product", "{0:f}")%>'></asp:Label>
                                                                                        </ItemTemplate>
                                                                                    </asp:TemplateField>
                                                                                    <asp:TemplateField HeaderText="Unit" HeaderStyle-HorizontalAlign="Left">
                                                                                        <ItemStyle HorizontalAlign="Center" BorderStyle="None" Width="7%" />
                                                                                        <ItemTemplate>
                                                                                            <asp:Label ID="GUnit" runat="server" Text='<%# Eval("GUnit")%>'></asp:Label>
                                                                                        </ItemTemplate>
                                                                                    </asp:TemplateField>
                                                                                    <asp:TemplateField HeaderText="R.Points" HeaderStyle-HorizontalAlign="Left">
                                                                                        <ItemStyle HorizontalAlign="Center" BorderStyle="None" Width="5%" />
                                                                                        <ItemTemplate>
                                                                                            <asp:Label ID="GPoints" runat="server" Text='<%# Eval("Gpoints","{0:f}")%>'></asp:Label>
                                                                                        </ItemTemplate>
                                                                                    </asp:TemplateField>
                                                                                    <asp:TemplateField HeaderText="MRP" HeaderStyle-HorizontalAlign="Left">
                                                                                        <ItemStyle HorizontalAlign="Center" BorderStyle="None" Width="5%" />
                                                                                        <ItemTemplate>
                                                                                            <asp:Label ID="GMRP" runat="server" Text='<%# Eval("GMRP","{0:f}")%>'></asp:Label>
                                                                                        </ItemTemplate>
                                                                                    </asp:TemplateField>
                                                                                    <asp:TemplateField HeaderText="Discount" HeaderStyle-HorizontalAlign="Left">
                                                                                        <ItemStyle HorizontalAlign="Center" BorderStyle="None" Width="5%" />
                                                                                        <ItemTemplate>
                                                                                            <asp:Label ID="Gdiscount" runat="server" Text='<%# Eval("Gdiscount","{0:f}")%>'></asp:Label>
                                                                                        </ItemTemplate>
                                                                                    </asp:TemplateField>
                                                                                    <asp:TemplateField HeaderText="OP/SP" HeaderStyle-HorizontalAlign="Left">
                                                                                        <ItemStyle HorizontalAlign="Center" BorderStyle="None" Width="5%" />
                                                                                        <ItemTemplate>
                                                                                            <asp:Label ID="GOPSP" runat="server" Text='<%# Eval("OPSP","{0:f}")%>'></asp:Label>
                                                                                        </ItemTemplate>
                                                                                    </asp:TemplateField>
                                                                                    <asp:TemplateField HeaderText="Qty." HeaderStyle-HorizontalAlign="Left">
                                                                                        <ItemStyle HorizontalAlign="Center" BorderStyle="None" Width="5%" />
                                                                                        <ItemTemplate>
                                                                                            <asp:Label ID="lbl2" runat="server" ForeColor="Green" Text='<%# Eval("quantity", "{0:0}")%>'></asp:Label>
                                                                                        </ItemTemplate>
                                                                                    </asp:TemplateField>
                                                                                    <asp:TemplateField HeaderText="Tax Amount" HeaderStyle-HorizontalAlign="Left">
                                                                                        <ItemStyle HorizontalAlign="Center" BorderStyle="None" Width="10%" />
                                                                                        <ItemTemplate>
                                                                                            (<asp:Label ID="GOPSP" runat="server" Text='<%# Eval("GTAXRATE")%>'></asp:Label>%)
                                                                                        <asp:Label ID="GtaxAmount" runat="server" Text='<%# Eval("GtaxAmount","{0:f}")%>'></asp:Label>
                                                                                        </ItemTemplate>
                                                                                    </asp:TemplateField>
                                                                                    <asp:TemplateField HeaderText="TRP" HeaderStyle-HorizontalAlign="Left">
                                                                                        <ItemStyle HorizontalAlign="Center" BorderStyle="None" Width="8%" />
                                                                                        <ItemTemplate>
                                                                                            <asp:Label ID="GTRP" runat="server" Text='<%# Eval("GTRP","{0:f}")%>'></asp:Label>
                                                                                        </ItemTemplate>
                                                                                    </asp:TemplateField>
                                                                                    <asp:TemplateField HeaderText="Amount" HeaderStyle-HorizontalAlign="Left">
                                                                                        <ItemStyle HorizontalAlign="Center" BorderStyle="None" Width="8%" />
                                                                                        <ItemTemplate>
                                                                                            <asp:Label ID="GTAmount" runat="server" Text='<%# Eval("GTAmount","{0:f}")%>'></asp:Label>
                                                                                        </ItemTemplate>
                                                                                    </asp:TemplateField>
                                                                                    <asp:TemplateField HeaderText="Remove" HeaderStyle-HorizontalAlign="Left">
                                                                                        <ItemStyle HorizontalAlign="Center" BorderStyle="None" Width="7%" />
                                                                                        <ItemTemplate>
                                                                                            N/A
                                                                                        </ItemTemplate>
                                                                                    </asp:TemplateField>
                                                                                </Columns>
                                                                            </asp:GridView>
                                                                        </td>
                                                                    </tr>
                                                                </table>
                                                            </td>
                                                        </tr>
                                                    </ItemTemplate>
                                                    <FooterTemplate>
                                                        <tfoot>
                                                            <tr style="background-color: #B4AAAA; font-weight: bold; font-size: 10px; color: Black; font-family: Verdana; line-height: 15px;">
                                                                <td style="width: 2%"></td>
                                                                <td style="width: 13%"></td>
                                                                <td style="width: 20%"></td>
                                                                <td style="width: 5%"></td>
                                                                <td align="right" style="width: 5%"></td>
                                                                <td align="right" style="width: 5%"></td>
                                                                <td align="right" style="width: 5%"></td>
                                                                <td align="right" style="width: 5%">Total:
                                                                </td>
                                                                <td align="center" style="width: 5%">
                                                                    <%# GetQTY()%>
                                                                </td>
                                                                <td style="width: 10%"></td>
                                                                <td align="center" style="width: 8%">
                                                                    <%# GetTBV()%>
                                                                </td>
                                                                <td align="center" style="width: 8%">
                                                                    <%# GetDP()%>
                                                                </td>
                                                                <td align="right" style="width: 7%"></td>
                                                            </tr>
                                                        </tfoot>
                                                        </table>
                                                    </FooterTemplate>
                                                </asp:Repeater>
                                                <br />
                                            </td>
                                        </tr>
                                        <tr>
                                            <td align="center" valign="middle">
                                                <asp:Label ID="paymsg" runat="server" EnableViewState="False" Font-Bold="True" Font-Names="Verdana" Font-Size="12px" ForeColor="Red" ViewStateMode="Disabled"></asp:Label>
                                            </td>
                                        </tr>
                                        <%--<div id="paymentid">--%>
                                            <tr id="paymentid" runat="server">

                                                <td align="center">
                                                    <table id="Table3" runat="server" border="0" class="table" style="width: 100%; height: 50%">
                                                        <tr>
                                                            <td colspan="12" class="tableHeading">
                                                                <strong>Payment Section :</strong>
                                                                <asp:Label ID="labelprint" runat="server" ForeColor="Green"></asp:Label>
                                                              <p style="color:red">  <asp:Literal ID="errortext" runat="server"></asp:Literal></p>
                                                            </td>
                                                            <td></td>
                                                        </tr>
                                                        <tr>
                                                            <td colspan="12">&nbsp;
                                                            </td>
                                                        </tr>
                                                        <tr>
                                                            <td></td>
                                                            <td>
                                                                <asp:Literal ID="literaltotalamount" runat="server"></asp:Literal></td>
                                                        </tr>
                                                        <tr>
                                                            <td align="right">Pay By :
                                                            </td>
                                                            <td>
                                                                <asp:DropDownList ID="dropdownlist1" Font-Size="10px" runat="server" OnSelectedIndexChanged="dropdownlist1_SelectedIndexChanged" ValidationGroup="g3" Width="140px">
                                                                    <asp:ListItem Value="1">Cash</asp:ListItem>
                                                                    <asp:ListItem Value="2">Credit Card</asp:ListItem>
                                                                </asp:DropDownList>
                                                                <asp:CompareValidator ID="CompareValidator4" runat="server" ControlToValidate="DropDownList1" ErrorMessage="Please select Payment Mode" ForeColor="Red" Operator="NotEqual" SetFocusOnError="True" Type="Integer" ValidationGroup="g3" ValueToCompare="0">*</asp:CompareValidator>
                                                            </td>
                                                            <td>Amount  :
                                                            </td>
                                                            <td align="left">
                                                                <asp:TextBox ID="txtpayamount1" runat="server" Font-Names="Verdana" Font-Size="10px" Width="140px" Text="0.00" OnTextChanged="txtpayamount1_TextChanged" AutoPostBack="true"></asp:TextBox>
                                                            </td>
                                                            <td>Change Due  :
                                                            </td>
                                                            <td>
                                                                <asp:TextBox ID="txtpaychangedue1" runat="server" Font-Names="Verdana" Font-Size="10px" Width="140px" Enabled="false"></asp:TextBox>
                                                                <cc1:FilteredTextBoxExtender ID="FilteredTextBoxExtender1" runat="server" TargetControlID="txtpaychangedue1" ValidChars="0123456789">
                                                                </cc1:FilteredTextBoxExtender>
                                                            </td>
                                                        </tr>
                                                        <tr id="payment" runat="server">
                                                            <td align="right">Pay By :
                                                            </td>
                                                            <td>
                                                                <asp:DropDownList ID="dropdownlist2" Font-Size="10px" runat="server" ValidationGroup="g3" Width="140px" OnSelectedIndexChanged="dropdownlist2_SelectedIndexChanged" AutoPostBack="true">
                                                                    <asp:ListItem Value="0">--Select Wallet--</asp:ListItem>
                                                                    <asp:ListItem Value="1">Wallet</asp:ListItem>
                                                             <%--   <asp:ListItem Value="2">Credit Card</asp:ListItem>
                                                                <asp:ListItem Value="3"></asp:ListItem>--%>
                                                                </asp:DropDownList>
                                                                <asp:CompareValidator ID="CompareValidator1" runat="server" ControlToValidate="DropDownList1" ErrorMessage="Please select Payment Mode" ForeColor="Red" Operator="NotEqual" SetFocusOnError="True" Type="Integer" ValidationGroup="g3" ValueToCompare="0">*</asp:CompareValidator>
                                                            </td>
                                                            <td>Amount  :
                                                            </td>
                                                            <td align="left">
                                                                <asp:TextBox ID="txtpayamount2" runat="server" Text="0.00" Enabled="false" Font-Names="Verdana" Font-Size="10px" Width="140px"></asp:TextBox>
                                                            </td>
                                                            <td id="otp" runat="server">OTP      &nbsp;&nbsp;&nbsp;&nbsp; :
                                                            </td>
                                                            <td style="display: inline-flex;">
                                                                <asp:TextBox ID="txtotp" runat="server" Value="" Font-Names="Verdana" Font-Size="10px" Width="80px" placeholder="Enter OTP..!!"></asp:TextBox>
                                                                <asp:ImageButton ID="imgbtnsendotp" runat="server" Visible="true" ImageUrl="~/Images/OTP.gif" BackColor="Blue" OnClick="imgbtnsendotp_Click" Width="50px" Height="18px" />
                                                            </td>

                                                        </tr>
                                                        <tr>

                                                            <td><asp:TextBox ID="txtotp1" runat="server" Visible="false"></asp:TextBox></td>
                                                            <td></td>
                                                            <td></td>
                                                            <td></td>
                                                        </tr>
                                                        <tr>
                                                            <td colspan="12">&nbsp;
                                                            </td>
                                                        </tr>
                                                        <tr align="Right" id="trcomment" runat="server">
                                                            <td align="center" colspan="12">
                                                                <asp:ImageButton ID="btnsave" runat="server" Enabled="False" ImageUrl="~/Images/but_submit1.gif" OnClick="btnsave_Click" ToolTip="Sale" ValidationGroup="g3" />
                                                                <asp:HiddenField ID="hfcount" runat="server" />
                                                                <asp:ImageButton ID="btncancel" runat="server" CausesValidation="False" ImageUrl="~/Images/but_cancel.gif" OnClick="btncancel_Click1" ToolTip="Cancel" />
                                                            </td>
                                                        </tr>
                                                        <tr style="font-size: 10pt">
                                                            <td align="center" colspan="6" style="height: 22px">
                                                                <asp:Label ID="lblotp" runat="server" EnableViewState="false" Style="font-size: 10px; font-family: Verdana;"></asp:Label>
                                                            </td>
                                                        </tr>
                                                    </table>
                                                </td>
                                            </tr>
                                    </table>
                                </td>
                            </tr>
                        </table>
                        <table>
                            <tr>
                                <td align="center" style="width: 1040px">
                                    <asp:HiddenField ID="HiddenField1" runat="server" />
                                    &nbsp;
                                <asp:HiddenField ID="HiddenField2" runat="server" />
                                    <asp:HiddenField ID="hfTotalBV" runat="server" Value="0" />
                                    <asp:HiddenField ID="hfSaved" runat="server" Value="0" />
                                    <asp:HiddenField ID="hfTotalAmount" runat="server" Value="0" />
                                </td>
                            </tr>
                            <tr>
                                <td style="width: 1040px">&nbsp;
                                </td>
                            </tr>
                            <tr>
                                <td style="width: 1040px" align="center">
                                    <asp:ValidationSummary ID="ValidationSummary2" runat="server" ShowMessageBox="True" ShowSummary="False" ValidationGroup="g3" />
                                </td>
                            </tr>
                            <tr>
                                <td>&nbsp;
                                </td>
                            </tr>
                        </table>
                    </ContentTemplate>
                </asp:UpdatePanel>
            </div>
        </div>
    </form>
</body>
</html>
