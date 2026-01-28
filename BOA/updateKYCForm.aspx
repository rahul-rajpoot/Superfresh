<%@ Page Title="" Language="C#" MasterPageFile="~/BOA/AdminMaster.master" AutoEventWireup="true"
    CodeFile="updateKYCForm.aspx.cs" Inherits="BOM_KYCForm1" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="Server">
    <link rel="stylesheet" type="text/css" href="../assets/gritter/css/jquery.gritter.css" />
     <link rel="stylesheet" type="text/css" href="../assets/uniform/css/uniform.default.css" />
     <link rel="stylesheet" type="text/css" href="../assets/chosen-bootstrap/chosen/chosen.css" />
     <link rel="stylesheet" type="text/css" href="../assets/bootstrap-datepicker/css/datepicker.css" />
     <link rel="stylesheet" href="../assets/data-tables/DT_bootstrap.css" />
     <script type="text/javascript" src="../assets/bootstrap-datepicker/js/bootstrap-datepicker.js"></script>
     <script type="text/javascript" src="../assets/bootstrap-daterangepicker/date.js"></script>
     <script type="text/javascript" src="../assets/bootstrap-daterangepicker/daterangepicker.js"></script>
     <script type="text/javascript" src="../assets/bootstrap-timepicker/js/bootstrap-timepicker.js"></script>
  
    <style type="text/css">
        .ui-col-md-12
        {
            z-index:2000;
            }
        .photos > div
        {
            background-color: rgba(128, 128, 128, 0.5);
            border: 1px solid #444;
            float: left;
            height: auto;
            margin: 5px;
            overflow: hidden;
            position: relative;
            width: 100px;
            z-index: 1;
            -webkit-transform: scale(1.0);
            -moz-transform: scale(1.0);
            -ms-transform: scale(1.0);
            -o-transform: scale(1.0);
            transform: scale(1.0);
            -webkit-transition-duration: 0.5s;
            -moz-transition-duration: 0.5s;
            -ms-transition-duration: 0.5s;
            -o-transition-duration: 0.5s;
            transition-duration: 0.5s;
        }
        .photos > div img
        {
            width: 100%;
        }
        .photos > div:hover
        {
            z-index: 10;
            -webkit-transform: scale(5.0);
            -moz-transform: scale(5.0);
            -ms-transform: scale(5.0);
            -o-transform: scale(5.0);
            transform: scale(5.0);
        }
        .photos > div div
        {
            background: url(Images_1/hover.gif) repeat scroll 0 0 transparent;
            cursor: pointer;
            height: 100%;
            left: 0;
            opacity: 0.5;
            position: absolute;
            top: 0;
            width: 100%;
            z-index: 15;
            -webkit-transition-duration: 0.5s;
            -moz-transition-duration: 0.5s;
            -ms-transition-duration: 0.5s;
            -o-transition-duration: 0.5s;
            transition-duration: 0.5s;
        }
        .photos > div:nth-child(1):hover div
        {
            height: 0%;
        }
        
        .photos > div:nth-child(2):hover div
        {
            height: 0%;
            margin-top: 100px;
        }
        .photos > div:nth-child(3):hover div
        {
            width: 0%;
        }
        .photos > div:nth-child(4):hover div
        {
            margin-left: 300px;
            width: 0%;
        }
        .photos > div:nth-child(5):hover div
        {
            height: 0%;
            margin-left: 150px;
            margin-top: 50px;
            width: 0%;
        }
        .photos > div:nth-child(6):hover div
        {
            margin-left: 150px;
            width: 0%;
        }
        .photos > div:nth-child(7):hover div
        {
            height: 0%;
            margin-left: 150px;
            margin-top: 50px;
            width: 0%;
            -webkit-transform: rotateX(360deg);
            -moz-transform: rotate(360deg);
            -ms-transform: rotate(360deg);
            -o-transform: rotate(-360deg);
            transform: rotate(-360deg);
        }
        .photos > div:nth-child(8):hover div
        {
            height: 0%;
            margin-left: 150px;
            margin-top: 50px;
            width: 0%;
            -webkit-transform: rotateZ(600deg);
            -moz-transform: rotateZ(600deg);
            -ms-transform: rotateZ(600deg);
            -o-transform: rotateZ(600deg);
            transform: rotateZ(600deg);
        }
        .photos > div.pair div
        {
            width: 50%;
        }
        .photos > div.pair div:nth-child(odd)
        {
            margin-left: 150px;
        }
        .photos > div.pair:hover div
        {
            width: 0%;
        }
        .photos > div.pair:hover div:nth-child(odd)
        {
            margin-left: 300px;
        }
        
        a[bubbletooltip1]:before
        {
            /* content: "";
            position: absolute;
            border-top: 12px solid #000000;
            border-left: 12px solid transparent;
            border-right: 12px solid transparent;
            visibility: hidden;
            top: -13px;-ms-filter: "progid:DXImageTransform.Microsoft.Alpha(Opacity=50)";
            filter: alpha(opacity=70);
            -moz-opacity: 0.7;
            -khtml-opacity: 0.7; 
            opacity: 0.7;*/ /*left: -12px;*/
        }
        
        a[bubbletooltip1]:after
        {
            position: absolute;
            content: attr(bubbletooltip1);
            color: #FFF;
            text-align: left; /*top: -35px;
             
            left: -26px;*/
            white-space: pre;
            background: #202020;
            padding: 5px 10px;
            -moz-border-radius: 6px;
            -webkit-border-radius: 6px;
            -khtml-border-radius: 6px;
            border-radius: 6px;
            visibility: hidden;
            max-width: 500px; /* -ms-filter: "progid:DXImageTransform.Microsoft.Alpha(Opacity=50)";  IE 8
            filter: alpha(opacity=70); 
            -moz-opacity: 0.7; 
            -khtml-opacity: 0.7; 
            opacity: 0.7; */
        }
        
        a[bubbletooltip1]:hover:before, a[bubbletooltip1]:hover:after
        {
            visibility: visible;
            -moz-transition: visibility 100s linear .3s;
        }
        .rbWidth label
        {
            margin-right: 40px;
        }
    </style>
    <script>
        jQuery(document).ready(function () {


            $("#radio_1, #radio_2").change(function () {
                if ($("#radio_1").is(":checked")) {
                    $('#div24').hide();
                    $('#div17').show();
                    $('#divPan').show();
                }

                if ($("#radio_2").is(":checked")) {
                    $('#div24').show();
                    $('#div17').hide();
                    $('#divPan').hide();
                }

            });


            SearchState();

            Searchdistrict();
            Searchcity();
            //    alert("Page Under Counstrution");
            var prm = Sys.WebForms.PageRequestManager.getInstance();

            prm.add_endRequest(function () {
                // re-bind your jQuery events here
              //  SearchState();
                Searchdistrict();
                Searchcity();
            });

        });


        // Auto fill Sate

        function SearchState() {

            $("#ctl00_ContentPlaceHolder1_txtstate").autocomplete({
                source: function (request, response) {
                    $.ajax({
                        type: "POST",
                        contentType: "application/json; charset=utf-8",
                        url: "Payoutreport.asmx/GetAutoCompletestate",
                        data: "{'statename':'" + $('#ctl00_ContentPlaceHolder1_txtstate').val() + "'}",
                        dataType: "json",
                        success: function (data) {
                            response(data.d);
                        },
                        error: function (result) {

                        }
                    });
                }
            });
        }


        function Searchdistrict() {
            $("#ctl00_ContentPlaceHolder1_txtdistrict").autocomplete({
                source: function (request, response) {
                    $.ajax({
                        type: "POST",
                        contentType: "application/json; charset=utf-8",
                        url: "Payoutreport.asmx/GetAutoCompletedistrict",
                        data: "{'district':'" + $('#ctl00_ContentPlaceHolder1_txtdistrict').val() + "','statename':'" + $('#ctl00_ContentPlaceHolder1_txtstate').val() + "'}",
                        dataType: "json",
                        success: function (data) {
                            response(data.d);
                        },
                        error: function (result) {

                        }
                    });
                }
            });
        }


        function Searchcity() {

            $("#ctl00_ContentPlaceHolder1_txtcity").autocomplete({
                source: function (request, response) {
                    $.ajax({
                        type: "POST",
                        contentType: "application/json; charset=utf-8",
                        url: "Payoutreport.asmx/GetAutoCompleteCity",
                        data: "{'city':'" + $('#ctl00_ContentPlaceHolder1_txtcity').val() + "','district':'" + $('#ctl00_ContentPlaceHolder1_txtdistrict').val() + "'}",
                        dataType: "json",
                        success: function (data) {
                            response(data.d);
                        },
                        error: function (result) {

                        }
                    });
                }
            });
        }
        // pin code bind
        function getpincode() {

            $.ajax({
                type: "POST",
                url: "Payoutreport.asmx/GetAutoCompletepincode",
                data: "{'city':'" + $('#ctl00_ContentPlaceHolder1_txtcity').val() + "'}",
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                success: BindActivetionRequest1,
                error: function (xhr, status, error) {

                }
            });
        }

        function BindActivetionRequest1(msg) {
            var jsonData = msg.d;

            if (jsonData.length > 0) {

                $('#ctl00_ContentPlaceHolder1_txtpincode').val(jsonData);

            }

        }

        //_______________________________________________ Print _________________________________________

        function callPrint() {
            w = window.open("printwelcome.htm?name=KYC Documents Details", "", "location=0,status=1,scrollbars=1,width=1000,height=650");
            w.moveTo(0, 0);
        }
        //______________________________________Pan Card____________________________________________________
        function chkfradio() {
            $("#radio_1").attr('checked', 'checked');
            $('#div24').hide();
            $('#div17').show();
            $('#divPan').show();
        }

        function chkfradioo() {
            $("#radio_2").attr('checked', 'checked');
            $('#div24').show();
            $('#div17').hide();
            $('#divPan').hide();
        }
        function Valindkyc() {


            var Upload_Image = document.getElementById('<%= fukyc.ClientID %>');
            var myfile = Upload_Image.value;
            if (myfile.indexOf("GIF") > 0 || myfile.indexOf("PNG") > 0 || myfile.indexOf("JPG") > 0 || myfile.indexOf("jpg") > 0 || myfile.indexOf("png") > 0 || myfile.indexOf("pdf") > 0) {

            }
            else {
                alert('Please select image file (jpg/gif/png) !!');
                return false;
            }
            var Upload_Image = document.getElementById('<%= fuphoto.ClientID %>');
            var myfile = Upload_Image.value;
            if (myfile.indexOf("GIF") > 0 || myfile.indexOf("PNG") > 0 || myfile.indexOf("JPG") > 0 || myfile.indexOf("jpg") > 0 || myfile.indexOf("png") > 0 || myfile.indexOf("gif") > 0) {

            }
            else {
                alert('Please select image file (jpg/gif/png) !!');
                return false;
            }
            return true;

        }
        //_______________________________

        function ValidatePAN(Obj) {
            if (Obj.value != "") {
                ObjVal = Obj.value;
                var panPat = /^([a-zA-Z]{5})(\d{4})([a-zA-Z]{1})$/;
                if (ObjVal.search(panPat) == -1) {
                    $("#<%=txtpan.ClientID %>").val('');
                    alert("Invalid Pan No");
                    $("#<%=txtpan.ClientID %>").focus();
                    Obj.focus();
                    return false;
                }
            }
        }
        //_______________________________
        function Validpann() {

            if ($("#radio_1").is(":checked") == true) {
                if (document.getElementById("ctl00_ContentPlaceHolder1_txtpan").value == "") {
                    alert("Please enter pan no. !!");
                    document.getElementById("ctl00_ContentPlaceHolder1_txtpan").focus();
                    return false;
                }


                //                var Obj = document.getElementById("ctl00_ContentPlaceHolder1_txtpan").value;
                //                if (Obj.value != "") {
                //                    ObjVal = Obj.value;
                //                    var panPat = /^([a-zA-Z]{5})(\d{4})([a-zA-Z]{1})$/;
                //                    if (ObjVal.search(panPat) == -1) {
                //                        alert("Invalid Pan No");
                //                        Obj.focus();
                //                        return false;
                //                    }
                //                }


                var Upload_Image = document.getElementById('<%= fupan.ClientID %>');
                var myfile = Upload_Image.value;
                if (myfile.indexOf("GIF") > 0 || myfile.indexOf("PNG") > 0 || myfile.indexOf("JPG") > 0 || myfile.indexOf("jpg") > 0 || myfile.indexOf("png") > 0 || myfile.indexOf("gif") > 0) {

                }
                else {
                    alert('Please select image file (jpg/gif/png)!');
                    return false;
                }
                return true;
            }
        }


        function ValidAddresss() {

            if (document.getElementById("ctl00_ContentPlaceHolder1_txtaddress").value == "") {
                alert("Please enter address!!");
                document.getElementById("ctl00_ContentPlaceHolder1_txtaddress").focus();
                return false;
            }
            if (document.getElementById("ctl00_ContentPlaceHolder1_txtstate").value == "") {
                alert("Please enter state !!");
                document.getElementById("ctl00_ContentPlaceHolder1_txtstate").focus();
                return false;
            }
            if (document.getElementById("ctl00_ContentPlaceHolder1_txtdistrict").value == "") {
                alert("Please enter district !!");
                document.getElementById("ctl00_ContentPlaceHolder1_txtdistrict").focus();
                return false;
            }
            if (document.getElementById("ctl00_ContentPlaceHolder1_txtcity").value == "") {
                alert("Please enter city !!");
                document.getElementById("ctl00_ContentPlaceHolder1_txtcity").focus();
                return false;
            }
            if (document.getElementById("ctl00_ContentPlaceHolder1_txtpincode").value == "") {
                alert("Please enter pincode !!");
                document.getElementById("ctl00_ContentPlaceHolder1_txtpincode").focus();
                return false;
            }
            if (document.getElementById("ctl00_ContentPlaceHolder1_ddlAdddocument").value == "0") {
                alert("Please select document !!");
                document.getElementById("ctl00_ContentPlaceHolder1_ddlAdddocument").focus();
                return false;
            }
            var Upload_Image = document.getElementById('<%= fuaddress.ClientID %>');
            var myfile = Upload_Image.value;
            if (myfile.indexOf("GIF") > 0 || myfile.indexOf("PNG") > 0 || myfile.indexOf("JPG") > 0 || myfile.indexOf("jpg") > 0 || myfile.indexOf("png") > 0 || myfile.indexOf("gif") > 0) {

            }
            else {
                alert('Please select image file !!');
                return false;
            }
            return true;
        }
        function ValidBank() {
            if (document.getElementById("ctl00_ContentPlaceHolder1_txtaccname").value == "") {
                alert("Please enter account holder Name!!");
                document.getElementById("ctl00_ContentPlaceHolder1_txtaccname").focus();
                return false;
            }
            if (document.getElementById("ctl00_ContentPlaceHolder1_ddlbankname").value == "") {
                alert("Please enter bank name !!");
                document.getElementById("ctl00_ContentPlaceHolder1_ddlbankname").focus();
                return false;
            }
            if (document.getElementById("ctl00_ContentPlaceHolder1_txtaccountno").value == "") {
                alert("Please enter account no. !!");
                document.getElementById("ctl00_ContentPlaceHolder1_txtaccountno").focus();
                return false;
            }
            if (document.getElementById("ctl00_ContentPlaceHolder1_txtifsccode").value == "") {
                alert("Please enter ifsc code. !!");
                document.getElementById("ctl00_ContentPlaceHolder1_txtifsccode").focus();
                return false;
            }
            return true;
        }

        function ValidIdentity() {
            if (document.getElementById("ctl00_ContentPlaceHolder1_ddlidentity").value == "0") {
                alert("Please select document !!");
                document.getElementById("ctl00_ContentPlaceHolder1_ddlidentity").focus();
                return false;
            }
            if (document.getElementById("ctl00_ContentPlaceHolder1_txtIrefrenceno").value == "") {
                alert("Please enter refrence no. !!");
                document.getElementById("ctl00_ContentPlaceHolder1_txtIrefrenceno").focus();
                return false;
            }
            var Upload_Image = document.getElementById('<%= FileUpload1.ClientID %>');
            var myfile = Upload_Image.value;
            if (myfile.indexOf("GIF") > 0 || myfile.indexOf("PNG") > 0 || myfile.indexOf("JPG") > 0 || myfile.indexOf("jpg") > 0 || myfile.indexOf("png") > 0 || myfile.indexOf("gif") > 0) {

            }
            else {
                alert('Please select image file !!');
                return false;
            }
            return true;
        }




    </script>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="Server">
     
      <asp:ScriptManager ID="script" runat="server"></asp:ScriptManager>
    <asp:UpdatePanel ID="upd1" runat="server">
        <ContentTemplate>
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
                        <h2>Verify KYC Form</h2>
                        <span>Verify KYC Form Of Members</span>
                    </div>
                </div>
                <div class="col-md-8 column hidden">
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


            <div class="panel-content ng-scope">

            <div id="main-content">
                    <div id="errorDiv" runat="server" visible="false" class="alert alert-error">
                        <button data-dismiss="alert" class="close">
                            ×</button>
                        <asp:Label ID="lblErrorText" runat="server" EnableViewState="false"></asp:Label>
                    </div>
                    <div id="successDiv" runat="server" visible="false" class="alert alert-success">
                        <button data-dismiss="alert" class="close">
                            ×</button>
                        <asp:Label ID="lblSuccessText" runat="server" EnableViewState="false"></asp:Label>
                    </div>
                    <div class="row">
                        <div class="col-md-12">
                            <div class="widget">
                                <div class="widget-title">
                                    <h4>
                                        <i class="icon-credit-card"></i>KYC Form</h4>
                                    <span class="tools"><a href="javascript:;" class="icon-download-alt element" data-original-title="Download"
                                        data-toggle="tooltip" data-placement="top"></a><a href="javascript:;" class="icon-print element"
                                            data-original-title="Print" onclick="callPrint();" data-toggle="tooltip" data-placement="top">
                                        </a><a href="javascript:;" class="icon-chevron-down"></a>
                                        <!--<a href="javascript:;" class="icon-remove"></a>-->
                                    </span>
                                </div>
                                <div class="widget-body">
                                    <div class=" " style="display:none">
                                        <div class="text-left span6">
                                            <asp:TextBox runat="server" ID="tbUrl" Style="width: 100%; display: block;" Visible="false"></asp:TextBox>
                                            <a runat="server" id="hfbutton" target="_blank" class="btn btn-success">Download Sample</a>
                                        </div>
                                        <div class="text-right span6">
                                            <h4 style="display:none">
                                                Status :
                                                <asp:Label ID="lblststus" runat="server" Text="OK"></asp:Label></h4>
                                            <asp:Button ID="Button2" CssClass="btn btn-success" runat="server" Text="Upload KYC Form"
                                                Visible="false" />
                                        </div>
                                    </div>
                                    <div class="space15">
                                    </div>
                                    <div class=" ">
                                        <div class="">
                                            <h4>
                                                <asp:Label ID="lbl_headername" runat="server">Upload Documents</asp:Label>
                                            </h4>
                                            <asp:Repeater ID="DocRepeater1" runat="server" OnItemDataBound="DocRepeater1_ItemDataBound">
                                                <HeaderTemplate>
                                                    <table class="table table-borderless table table-striped table-bordered table-advance table-hover">
                                                        <thead>
                                                            <tr>
                                                                <th style="text-align: center; width: 15%">
                                                                    Document Name
                                                                </th>
                                                                <th style="text-align: center; width: 15%">
                                                                    ScanCopy/Update
                                                                </th>
                                                               
                                                                <th style="text-align: center; width: 15%">
                                                                    Document Preview
                                                                </th>
                                                                <th style="text-align: center; width: 15%">
                                                                    Self Approved
                                                                </th>
                                                                <th style="text-align: center; width: 15%">
                                                                    Verified
                                                                </th>
                                                                <th style="text-align: center; width: 10%">
                                                                    Received H/C
                                                                </th>
                                                                 <th class="span3" style="text-align: center; width: 15%">
                                                                    Refrence No.
                                                                </th>
                                                            </tr>
                                                        </thead>
                                                    </table>
                                                </HeaderTemplate>
                                                <ItemTemplate>
                                                    <table class="table table-borderless table table-striped table-bordered table-advance table-hover">
                                                        <tr>
                                                            <td style="text-align: left; width: 15%">
                                                                <strong>
                                                                    <asp:Label ID="lblDocname" runat="server" Text='<%# Eval("partname") %>'></asp:Label>
                                                                    : </strong>
                                                                <asp:HiddenField ID="hfdocid" runat="server" Value='<%# Eval("partid") %>' />
                                                            </td>
                                                            <td style="text-align: center; width: 15%">
                                                                <a runat="server" id="hrf" role="button" data-toggle="modal" class="btn btn-success">
                                                                    <%# Eval("statusname") %>
                                                                </a>
                                                            </td>
                                                           
                                                            <td style="text-align: center; width: 15%">
                                                                <div class="photos">
                                                                    <div>
                                                                        <asp:Image ID="docimage" Visible="false" runat="server" />
                                                                        <div>
                                                                        </div>
                                                                    </div>
                                                                </div>
                                                                <asp:Label ID="imagestaus" Visible="false" runat="server"></asp:Label>
                                                            </td>
                                                            <td style="text-align: center; width: 15%">
                                                                <asp:CheckBox ID="CheckBox1" runat="server" Enabled="false" OnCheckedChanged="Check_Changed"
                                                                    AutoPostBack="true" />
                                                            </td>
                                                            <td style="text-align: center; width: 15%">
                                                                <asp:Image ID="verify" Width="32px" runat="server" />
                                                            </td>
                                                            <td style="text-align: center; width: 10%">
                                                                <asp:Image ID="received" Width="32px" runat="server" />
                                                            </td>
                                                             <td style="text-align: center; width: 15%">
                                                                <asp:Label ID="lblrefrenceno" Text='<%#Eval("refrence") %>' runat="server">N/A</asp:Label>
                                                            </td>
                                                        </tr>
                                                    </table>
                                                </ItemTemplate>
                                            </asp:Repeater>
                                            <br />
                                            <br />
                                            <table id="table1" runat="server" width="100%">
                                                <tr>
                                                    <td colspan="2">
                                                        <table width="100%">
                                                            <tr>
                                                                <td width="20px">
                                                                    <asp:CheckBox ID="CheckBox2" runat="server" AutoPostBack="True" OnCheckedChanged="CheckBox2_CheckedChanged" />
                                                                </td>
                                                                <td>
                                                                    Submit all the attached document hard copy to the any Branch/Office or send by the
                                                                    courior.
                                                                </td>
                                                            </tr>
                                                        </table>
                                                    </td>
                                                </tr>
                                                <tr id="TrChecked" runat="server">
                                                    <td colspan="2" align="center" height="25px">
                                                        <asp:RadioButtonList ID="RadioButtonList1" runat="server" TextAlign="right" RepeatDirection="Horizontal"
                                                            Width="30%" CssClass="rbWidth" AutoPostBack="True" OnSelectedIndexChanged="RadioButtonList1_SelectedIndexChanged">
                                                            <asp:ListItem Value="0">Branch/Office</asp:ListItem>
                                                            <asp:ListItem Value="1">Courier</asp:ListItem>
                                                        </asp:RadioButtonList>
                                                    </td>
                                                </tr>
                                                <tr>
                                                    <td width="50%">
                                                        <table id="tbBranch" runat="server" cellpadding="0" cellspacing="0" width="100%">
                                                            <tr>
                                                                <td height="25px" width="35%" style="padding-left: 40px;">
                                                                    &nbsp; Branch/Office
                                                                </td>
                                                                <td>
                                                                    <asp:TextBox ID="TextBox1" runat="server"></asp:TextBox>
                                                                </td>
                                                            </tr>
                                                            <tr>
                                                                <td height="25px" style="padding-left: 40px;">
                                                                    &nbsp; Submitted Date
                                                                </td>
                                                                <td>
                                                                    <asp:TextBox ID="TextBox2" runat="server"></asp:TextBox>
                                                                </td>
                                                            </tr>
                                                            <tr>
                                                                <td height="25px" style="padding-left: 40px;">
                                                                    &nbsp; Collected By
                                                                </td>
                                                                <td>
                                                                    <asp:TextBox ID="TextBox3" runat="server"></asp:TextBox>
                                                                </td>
                                                            </tr>
                                                        </table>
                                                    </td>
                                                    <td width="50%">
                                                        <table id="TBCourior" runat="server" cellpadding="0" cellspacing="0" width="100%">
                                                            <tr>
                                                                <td height="25px" style="padding-left: 40px;" width="35%">
                                                                    &nbsp; Courior
                                                                </td>
                                                                <td>
                                                                    <asp:TextBox ID="TextBox4" runat="server"></asp:TextBox>
                                                                </td>
                                                            </tr>
                                                            <tr>
                                                                <td height="25px" style="padding-left: 40px;">
                                                                    &nbsp; AWB No.
                                                                </td>
                                                                <td>
                                                                    <asp:TextBox ID="TextBox5" runat="server"></asp:TextBox>
                                                                </td>
                                                            </tr>
                                                            <tr>
                                                                <td height="25px" style="padding-left: 40px;">
                                                                    &nbsp; Submitted Date
                                                                </td>
                                                                <td>
                                                                    <asp:TextBox ID="TextBox6" runat="server"></asp:TextBox>
                                                                </td>
                                                            </tr>
                                                        </table>
                                                    </td>
                                                </tr>
                                                <tr>
                                                    <td colspan="2" align="center" height="25px">
                                                        <asp:Label ID="lblmessages" runat="server" EnableViewState="False"></asp:Label>
                                                    </td>
                                                </tr>
                                                <tr>
                                                    <td colspan="2" align="center" height="25px">
                                                        <asp:Button ID="Button12" CssClass="btn btn-success" runat="server" Text="Confirm"
                                                            OnClick="Button12_Click" />
                                                    </td>
                                                </tr>
                                            </table>
                                        </div>
                                        <p class="hidden">
                                        </p>
                                        <div id="myModal1"class="modal fade bs-example-modal-sm" tabindex="-1" role="dialog"
                        aria-labelledby="myModalLabel2" aria-hidden="true" aria-hidden="true" style="display: none;">
                        <div class="modal-dialog">
                            <div class="modal-content">
                                            <div class="modal-header">
                                                <button type="button" class="close" data-dismiss="modal" aria-hidden="true">
                                                    ×</button>
                                                <h4 id="H2">
                                                    Upload Scan KYC Form&nbsp;&nbsp;<asp:Image ID="imgclose" runat="server" Height="30px"
                                                        Width="30px" ToolTip="Download filled KYC form and signed it properly and upload here"
                                                        ImageUrl="~/img/1425501129_questionmark.png" /></h4>
                                            </div>
                                            <div class="modal-body">
                                                <div id="Div2">
                                                </div>
                                                <div class="form-horizontal">
                                                    <div id="div3" class="control-group">
                                                        <!--Border Color-->
                                                        <label class="control-label">
                                                            Upload Scan KYC Form<span style="color: Red">*</span></label>
                                                        <div class="controls input-icon">
                                                            <asp:FileUpload ID="fukyc" runat="server" />
                                                        </div>
                                                    </div>
                                                    <div id="div26" class="control-group">
                                                        <!--Border Color-->
                                                        <label class="control-label">
                                                            Upload Passport Size Photo<span style="color: Red">*</span></label>
                                                        <div class="controls input-icon">
                                                            <asp:FileUpload ID="fuphoto" runat="server" />
                                                        </div>
                                                    </div>
                                                    <div id="div4" class="control-group">
                                                        <!--Border Color-->
                                                        <label class="control-label">
                                                            Document Unique No.<span style="color: Red">*</span></label>
                                                        <div class="controls input-icon">
                                                            <!--Icon put within Textbox-->
                                                            <asp:TextBox ID="txtkycrefrenceno" CssClass="span6 tooltips" runat="server" data-placement="right"
                                                                data-original-title="Enter Unique No. Of Attached Document"></asp:TextBox>
                                                            <span id="span2" data-original-title="please write a valid New Password">
                                                                <!--Tooltip-->
                                                                <i id="i2"></i>
                                                                <!--Icon-->
                                                            </span>
                                                        </div>
                                                    </div>
                                                </div>
                                            </div>
                                            <div class="modal-footer">
                                                <asp:Button ID="btnupdatekyc" class="btn btn-success" runat="server" Text="Update"
                                                    OnClientClick="return Valindkyc()" OnClick="btnupdatekyc_Click" />
                                                <button class="btn btn-danger" data-dismiss="modal" runat="server" type="button"
                                                    id="Button6">
                                                    <i class="icon-ban-circle icon-white"></i>Cancel</button>
                                            </div>
                                            </div>
                                            </div>
                                        </div>
                                        <div id="myModal2" class="modal fade bs-example-modal-sm" tabindex="-1" role="dialog"
                        aria-labelledby="myModalLabel2" aria-hidden="true" aria-hidden="true" style="display: none;">
                        <div class="modal-dialog">
                            <div class="modal-content">
                                            <div class="modal-header">
                                                <button type="button" class="close" data-dismiss="modal" aria-hidden="true">
                                                    ×</button>
                                                <h4 id="H5">
                                                    Update Pancard Details&nbsp;&nbsp;<asp:Image ID="Image1" runat="server" Height="30px"
                                                        Width="30px" ToolTip="Upload scan copy of pancard here" ImageUrl="~/img/1425501129_questionmark.png" /></h4>
                                            </div>
                                            <div class="modal-body">
                                                <div id="Div16">
                                                </div>
                                                <div class="form-horizontal">
                                                    <div id="div15" class="control-group">
                                                        <!--Border Color-->
                                                        <label class="control-label">
                                                            <input type='radio' id='radio_1' name='type' value='1' />
                                                            PAN Card No.</label>
                                                        <div id="divPan" class="controls input-icon" style="display: none;">
                                                            <asp:TextBox ID="txtpan" CssClass="span6 tooltips" runat="server" data-placement="right"
                                                                data-original-title="Enter pancard no. !!" onblur="ValidatePAN(this);" Style="text-transform: uppercase;"></asp:TextBox>
                                                        </div>
                                                    </div>
                                                    <div id="div18" class="control-group">
                                                        <!--Border Color-->
                                                        <label>
                                                            <input type='radio' id='radio_2' name='type' value='2' />
                                                            A/F (TDS will deduct as double of the TDS rate)</label>
                                                    </div>
                                                    <div id="div24" class="control-group" style="display: none;">
                                                        <!--Border Color-->
                                                        NOTE: Account will adjusted automatically as per your update (Adjustment applicable
                                                        only for current FY since last return file by company).
                                                    </div>
                                                    <div id="div17" class="control-group" style="display: none;">
                                                        <!--Border Color-->
                                                        <label class="control-label">
                                                            Upload Scan Copy<span style="color: Red">*</span></label>
                                                        <div class="controls input-icon">
                                                            <asp:FileUpload ID="fupan" runat="server" />
                                                        </div>
                                                    </div>
                                                </div>
                                            </div>
                                            <div class="modal-footer">
                                                <%--<button class="btn btn-success" type="button" id="Button5" onclick="javascrip:changepassword();">
                                            <i class="icon-ok icon-white"></i>Change Password</button>--%>
                                                <asp:Button ID="Button3" class="btn btn-success" runat="server" Text="Update" OnClientClick="return Validpann()"
                                                    OnClick="btnupdatepan_Click" />
                                                <button class="btn btn-danger" data-dismiss="modal" runat="server" type="button"
                                                    id="Button5">
                                                    <i class="icon-ban-circle icon-white"></i>Cancel</button>
                                            </div>
                                            </div>
                                            </div>
                                        </div>
                                        <%--  Password Change Popup End--%>
                                        <div id="myModal3" class="modal fade bs-example-modal-sm" tabindex="-1" role="dialog"
                        aria-labelledby="myModalLabel2" aria-hidden="true" aria-hidden="true" style="display: none;">
                        <div class="modal-dialog">
                            <div class="modal-content">
                                            <div class="modal-header">
                                                <button type="button" class="close" data-dismiss="modal" aria-hidden="true">
                                                    ×</button>
                                                <h4 id="H1">
                                                    Update Address Details&nbsp;&nbsp;<asp:Image ID="Image2" runat="server" Height="30px"
                                                        Width="30px" ToolTip="Update address details & upload scan copy of address proof here"
                                                        ImageUrl="~/img/1425501129_questionmark.png" /></h4>
                                            </div>
                                            <div class="modal-body">
                                                <div id="ErrorDiv_Popup2">
                                                </div>
                                                <div class="form-horizontal">
                                                    <div id="div1_old2" class="control-group">
                                                        <!--Border Color-->
                                                        <label class="control-label">
                                                            Update Address<span style="color: Red">*</span></label>
                                                        <div class="controls input-icon">
                                                            <!--Icon put within Textbox-->
                                                            <asp:TextBox ID="txtaddress" TextMode="MultiLine" CssClass="span6 tooltips" runat="server"
                                                                data-placement="right" data-original-title="Enter address !!"></asp:TextBox>
                                                            <span id="span1_old2" data-original-title="please enter Address">
                                                                <!--Tooltip-->
                                                                <i id="i1_old2"></i>
                                                                <!--Icon-->
                                                            </span>
                                                        </div>
                                                    </div>
                                                    <div id="div1" class="control-group">
                                                        <!--Border Color-->
                                                        <label class="control-label">
                                                            State<span style="color: Red">*</span></label>
                                                        <div class="controls input-icon">
                                                            <!--Icon put within Textbox-->
                                                            <asp:TextBox ID="txtstate"  CssClass="autosuggestord classic-search span6 tooltips" runat="server" data-placement="right"
                                                                data-original-title="Enter state !!"></asp:TextBox>
                                                            <span id="span1" data-original-title="please enter Address">
                                                                <!--Tooltip-->
                                                                <i id="i1"></i>
                                                                <!--Icon-->
                                                            </span>
                                                        </div>
                                                    </div>
                                                    <div id="div5" class="control-group">
                                                        <!--Border Color-->
                                                        <label class="control-label">
                                                            District<span style="color: Red">*</span></label>
                                                        <div class="controls input-icon">
                                                            <!--Icon put within Textbox-->
                                                            <asp:TextBox ID="txtdistrict" CssClass="autosuggestord2 classic-search span6 tooltips" runat="server" data-placement="right"
                                                                data-original-title="Enter district !!"></asp:TextBox>
                                                            <span id="span3" data-original-title="please enter Address">
                                                                <!--Tooltip-->
                                                                <i id="i3"></i>
                                                                <!--Icon-->
                                                            </span>
                                                        </div>
                                                    </div>
                                                    <div id="div25" class="control-group">
                                                        <!--Border Color-->
                                                        <label class="control-label">
                                                            City<span style="color: Red">*</span></label>
                                                        <div class="controls input-icon">
                                                            <!--Icon put within Textbox-->
                                                            <asp:TextBox ID="txtcity" onblur="javascript:return getpincode();" CssClass="span6 tooltips" runat="server" data-placement="right"
                                                                data-original-title="Enter City !!"></asp:TextBox>
                                                            <span id="span11" data-original-title="please enter city">
                                                                <!--Tooltip-->
                                                                <i id="i11"></i>
                                                                <!--Icon-->
                                                            </span>
                                                        </div>
                                                    </div>
                                                    <div id="div14" class="control-group">
                                                        <!--Border Color-->
                                                        <label class="control-label">
                                                            Pincode<span style="color: Red">*</span></label>
                                                        <div class="controls input-icon">
                                                            <!--Icon put within Textbox-->
                                                            <asp:TextBox ID="txtpincode" CssClass="span6 tooltips" runat="server" data-placement="right"
                                                                data-original-title="Enter pincode !!"></asp:TextBox>
                                                            <span id="span10" data-original-title="please enter Pincode">
                                                                <!--Tooltip-->
                                                                <i id="i10"></i>
                                                                <!--Icon-->
                                                            </span>
                                                        </div>
                                                    </div>
                                                    <div id="div21" class="control-group">
                                                        <!--Border Color-->
                                                        <label class="control-label">
                                                            Document Attach<span style="color: Red">*</span></label>
                                                        <div class="controls input-icon">
                                                            <!--Icon put within Textbox-->
                                                            <asp:DropDownList ID="ddlAdddocument" runat="server">
                                                            </asp:DropDownList>
                                                        </div>
                                                    </div>
                                                    <div id="div1_new2" class="control-group">
                                                        <!--Border Color-->
                                                        <label class="control-label">
                                                            Upload Scan Copy<span style="color: Red">*</span></label>
                                                        <div class="controls input-icon">
                                                            <!--Icon put within Textbox-->
                                                            <asp:FileUpload ID="fuaddress" runat="server" />
                                                        </div>
                                                    </div>
                                                    <div id="div19" class="control-group">
                                                        <!--Border Color-->
                                                        <label class="control-label">
                                                            Document Unique No.</label>
                                                        <div class="controls input-icon">
                                                            <!--Icon put within Textbox-->
                                                            <asp:TextBox ID="txtaddref" CssClass="span6 tooltips" runat="server" data-placement="right"
                                                                data-original-title="Enter Unique No. Of Attached Document"></asp:TextBox>
                                                        </div>
                                                    </div>
                                                </div>
                                            </div>
                                            <div class="modal-footer">
                                                <asp:Button ID="Button11" class="btn btn-success" runat="server" Text="Update" OnClientClick="return ValidAddresss()"
                                                    OnClick="btnupdateadd_Click" />
                                                <button class="btn btn-danger" data-dismiss="modal" runat="server" type="button"
                                                    id="Button4">
                                                    <i class="icon-ban-circle icon-white"></i>Cancel</button>
                                            </div></div>
                                            </div>
                                        </div>
                                        <div id="myModal4" class="modal fade bs-example-modal-sm" tabindex="-1" role="dialog"
                        aria-labelledby="myModalLabel2" aria-hidden="true" aria-hidden="true" style="display: none;">
                        <div class="modal-dialog">
                            <div class="modal-content">
                                            <div class="modal-header">
                                                <button type="button" class="close" data-dismiss="modal" aria-hidden="true">
                                                    ×</button>
                                                <h4 id="H3">
                                                    Update Identity Card&nbsp;&nbsp;<asp:Image ID="Image3" runat="server" Height="30px"
                                                        Width="30px" ToolTip="Upload scan copy of Identity proof here" ImageUrl="~/img/1425501129_questionmark.png" /></h4>
                                            </div>

                                            <div class="modal-body">
                                                <div id="Div6">
                                                </div>
                                                <div class="form-horizontal">
                                                    <div id="div22" class="control-group">
                                                        <!--Border Color-->
                                                        <label class="control-label">
                                                            Document Attach<span style="color: Red">*</span></label>
                                                        <div class="controls input-icon">
                                                            <!--Icon put within Textbox-->
                                                            <asp:DropDownList ID="ddlidentity" runat="server">
                                                            </asp:DropDownList>
                                                        </div>
                                                    </div>
                                                    <div id="div7" class="control-group">
                                                        <!--Border Color-->
                                                        <label class="control-label">
                                                            Upload Scan Copy<span style="color: Red">*</span></label>
                                                        <div class="controls input-icon">
                                                            <!--Icon put within Textbox-->
                                                            <asp:FileUpload ID="FileUpload1" runat="server" />
                                                        </div>
                                                    </div>
                                                    <div id="div8" class="control-group">
                                                        <!--Border Color-->
                                                        <label class="control-label">
                                                            Document Unique No.</label>
                                                        <div class="controls input-icon">
                                                            <!--Icon put within Textbox-->
                                                            <asp:TextBox ID="txtIrefrenceno" CssClass="span6 tooltips" runat="server" data-placement="right"
                                                                data-original-title="Enter Unique No. Of Attached Documnet"></asp:TextBox>
                                                            <span id="span5" data-original-title="Enter Unique No. Of Attached Document">
                                                                <!--Tooltip-->
                                                                <i id="i5"></i>
                                                                <!--Icon-->
                                                            </span>
                                                        </div>
                                                    </div>
                                                </div>
                                            </div>
                                            <div class="modal-footer">
                                                <asp:Button ID="Button7" class="btn btn-success" runat="server" Text="Update" OnClientClick="return ValidIdentity()"
                                                    OnClick="btnIdentitycard_Click" />
                                                <button class="btn btn-danger" data-dismiss="modal" runat="server" type="button"
                                                    id="Button8">
                                                    <i class="icon-ban-circle icon-white"></i>Cancel</button>
                                            </div>
                                        </div>
                                        </div>
                                        </div>
                                        <div id="myModal5" class="modal fade bs-example-modal-sm" tabindex="-1" role="dialog"
                        aria-labelledby="myModalLabel2" aria-hidden="true" aria-hidden="true" style="display: none;">
                        <div class="modal-dialog">
                            <div class="modal-content">
                                            <div class="modal-header">
                                                <button type="button" class="close" data-dismiss="modal" aria-hidden="true">
                                                    ×</button>
                                                <h4 id="H4">
                                                    Account Details&nbsp;&nbsp;<asp:Image ID="Image4" runat="server" Height="30px" Width="30px"
                                                        ToolTip="Update bank details & upload scan copy of passpook if available here"
                                                        ImageUrl="~/img/1425501129_questionmark.png" /></h4>
                                            </div>
                                            <div class="modal-body">
                                                <div id="Div10">
                                                </div>
                                                <div class="form-horizontal">
                                                    <div id="div23" class="control-group">
                                                        <!--Border Color-->
                                                        <label class="control-label">
                                                            Account Holder Name<span style="color: Red">*</span>
                                                        </label>
                                                        <div class="controls input-icon">
                                                            <!--Icon put within Textbox-->
                                                            <asp:TextBox ID="txtaccname" CssClass="span6 tooltips" runat="server" data-placement="right"
                                                                data-original-title="Enter Account Holder Name !!"></asp:TextBox>
                                                            <span id="span4" data-original-title="please write a valid Previous Password">
                                                                <!--Tooltip-->
                                                                <i id="i4"></i>
                                                                <!--Icon-->
                                                            </span>
                                                        </div>
                                                    </div>
                                                    <div id="div11" class="control-group">
                                                        <!--Border Color-->
                                                        <label class="control-label">
                                                            Bank Name<span style="color: Red">*</span>
                                                        </label>
                                                        <div class="controls input-icon">
                                                            <!--Icon put within Textbox-->
                                                            <%--<asp:TextBox ID="txtbankname" CssClass="span6 tooltips" runat="server" data-placement="right"
                                                                data-original-title="Enter bank name !!"></asp:TextBox>--%>
                                                                 <asp:DropDownList ID="ddlbankname" runat="server">
                                                            </asp:DropDownList>
                                                            <span id="span7" data-original-title="please write a valid Previous Password">
                                                                <!--Tooltip-->
                                                                <i id="i7"></i>
                                                                <!--Icon-->
                                                            </span>
                                                        </div>
                                                    </div>
                                                    <div id="div12" class="control-group">
                                                        <!--Border Color-->
                                                        <label class="control-label">
                                                            Account No.<span style="color: Red">*</span></label>
                                                        <div class="controls input-icon">
                                                            <!--Icon put within Textbox-->
                                                            <asp:TextBox ID="txtaccountno" CssClass="span6 tooltips" runat="server" data-placement="right"
                                                                data-original-title="Enter account no !!"></asp:TextBox>
                                                            <span id="span8" data-original-title="please write a valid New Password">
                                                                <!--Tooltip-->
                                                                <i id="i8"></i>
                                                                <!--Icon-->
                                                            </span>
                                                        </div>
                                                    </div>
                                                    <div id="div13" class="control-group">
                                                        <!--Border Color-->
                                                        <label class="control-label">
                                                            IFSC Code<span style="color: Red">*</span></label>
                                                        <div class="controls input-icon">
                                                            <!--Icon put within Textbox-->
                                                            <asp:TextBox ID="txtifsccode" CssClass="span6 tooltips" runat="server" data-placement="right"
                                                                data-original-title="Enter IFSC Code !!"></asp:TextBox>
                                                            <span id="span9" data-original-title="please write a valid Re-Password">
                                                                <!--Tooltip-->
                                                                <i id="i9"></i>
                                                                <!--Icon-->
                                                            </span>
                                                        </div>
                                                    </div>
                                                    <div id="div9" class="control-group">
                                                        <!--Border Color-->
                                                        <label class="control-label">
                                                            Passbook/Cheque Leaf Scan Copy</label>
                                                        <div class="controls input-icon">
                                                            <!--Icon put within Textbox-->
                                                            <asp:FileUpload ID="FileUpload2" runat="server" />
                                                            <!--Icon-->
                                                        </div>
                                                    </div>
                                                    <div id="div20" class="control-group">
                                                        <!--Border Color-->
                                                        <label class="control-label">
                                                            Document Unique No.</label>
                                                        <div class="controls input-icon">
                                                            <!--Icon put within Textbox-->
                                                            <asp:TextBox ID="txtPassRefno" CssClass="span6 tooltips" runat="server" data-placement="right"
                                                                data-original-title="Enter Unique No. Of Attached Document"></asp:TextBox>
                                                            <span id="span6" data-original-title="please write a valid Re-Password">
                                                                <!--Tooltip-->
                                                                <i id="i6"></i>
                                                                <!--Icon-->
                                                            </span>
                                                        </div>
                                                    </div>
                                                </div>
                                            </div>
                                            <div class="modal-footer">
                                                <asp:Button ID="Button9" class="btn btn-success" runat="server" Text="Update" OnClientClick="return ValidBank()"
                                                    OnClick="btnaccountdetails_Click" />
                                                <button class="btn btn-danger" data-dismiss="modal" runat="server" type="button"
                                                    id="Button10">
                                                    <i class="icon-ban-circle icon-white"></i>Cancel</button>
                                            </div>
                                        </div>
                                        </div>
                                        </div>
                                    </div>
                                    <asp:Literal runat="server" ID="litError" Mode="PassThrough" Visible="false"></asp:Literal>
                                </div>
                            </div>
                        </div>
                    </div>
                   
                    </div>
                    </div>
                </div>
              
        </ContentTemplate>
        <Triggers>
            <asp:PostBackTrigger ControlID="btnupdatekyc" />
            <asp:PostBackTrigger ControlID="Button3" />
            <asp:PostBackTrigger ControlID="Button11" />
            <asp:PostBackTrigger ControlID="Button7" />
            <asp:PostBackTrigger ControlID="Button9" />
        </Triggers>
    </asp:UpdatePanel>
    <!-- BEGIN JAVASCRIPTS -->
    <!-- Load javascripts at bottom, this will reduce page load time -->
    <!-- ie8 fixes -->
    <!--[if lt IE 9]>
   <script src="js/excanvas.js"></script>
   <script src="js/respond.js"></script>
   <![endif]-->
     
    <!-- END JAVASCRIPTS -->
</asp:Content>
