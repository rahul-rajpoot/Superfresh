<%@ Page Language="C#"  AutoEventWireup="true"  CodeFile="ManageLoyalityScheme.aspx.cs"  Inherits="BOA_ManageLoyalityScheme"  MasterPageFile="~/BOA/adminDynamic.master" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="Server">
    <!-- PAGE SPECIFIC SCRIPTS -->
    <link href="../assets/fancybox/source/jquery.fancybox.css" rel="stylesheet" />
    <link rel="stylesheet" type="text/css" href="../assets/gritter/css/jquery.gritter.css" />
    <link rel="stylesheet" type="text/css" href="../assets/uniform/css/uniform.default.css" />
    <link rel="stylesheet" type="text/css" href="../assets/chosen-bootstrap/chosen/chosen.css" />
    <link rel="stylesheet" type="text/css" href="../assets/bootstrap-daterangepicker/daterangepicker.css" />
    <link rel="stylesheet" type="text/css" href="../assets/bootstrap-datepicker/css/datepicker.css" />
    <link rel="stylesheet" href="../assets/data-tables/DT_bootstrap.css" />
    <script type="text/javascript" src="../assets/bootstrap-datepicker/js/bootstrap-datepicker.js"></script>
    <script type="text/javascript" src="../assets/bootstrap-daterangepicker/date.js"></script>
    <script type="text/javascript" src="../assets/bootstrap-daterangepicker/daterangepicker.js"></script>
    <script type="text/javascript" src="../assets/bootstrap-timepicker/js/bootstrap-timepicker.js"></script>
    <script src="../Controler%20JS/voucher_status.js" type="text/javascript"></script>
    <script src="../assets/bootstrap-inputmask/bootstrap-inputmask.min.js" type="text/javascript"></script>
    <!--- PAGE SPECIFIC SCRIPTS ENDS -->
    <%--    <script src="../Controler%20JS/list_voucher.aspx.js" type="text/javascript"></script>--%>
    <%--  <script  type="text/javascript">
        var type_value = 0;
        jQuery(document).ready(function () {
            Getlot('0');
            GetCatalog('0');
            GetCategoryCatalogwise('0');
            var lotid = getUrlVars()["id"];
            if (lotid == undefined) {
                $('#progressdiv').html('<img src="../img/progress_loadings.GIF" />');
                setTimeout(function () {
                    GetProductEvoucher('0', '', '', '0', '0', '0', '', '0');
                }, 200);
            }
            else {
                $('#progressdiv').html('<img src="../img/progress_loadings.GIF" />');
                setTimeout(function () {
                    GetProductEvoucher(lotid, '', '', '0', '0', '0', '', '0');
                }, 200);
            }
        });

        function getUrlVars() {
            var vars = [], hash;
            var hashes = window.location.href.slice(window.location.href.indexOf('?') + 1).split('&');
            for (var i = 0; i < hashes.length; i++) {
                hash = hashes[i].split('=');
                vars.push(hash[0]);
                vars[hash[0]] = hash[1];
            }
            return vars;
        }


        //------------------Bind Catalog-----------------------------

        function GetCatalog(catalogid) {
            var _Catelog = {};
            _Catelog.catalogid = catalogid;
            $.ajax({
                type: "POST",
                url: "getData.asmx/GetCatalog",
                data: "{catalogid:" + catalogid + " }",
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                success: BuildCategoryDropDownList,
                error: function (xhr, status, error) {
                    $('html, body').animate({ scrollTop: 0 }, '0.2');
                    $('#errorDiv').show();
                    $('#errorDiv').removeClass().addClass('alert alert-error');
                    $('#errorDiv').html("<button data-dismiss='alert' class='close'>×</button> <strong>Error , </strong>There are some technical error. Please Try Again.");
                }
            });
        }
        function BuildCategoryDropDownList(result) {
            var JoinCtr = 0;
            var RechargeCtr = 0;
            var table = '<option  value="0" > Select Company </option>';
            var jsonData = result.d;
            for (var iCount = 0; iCount < jsonData.length; iCount++) {
                table += '<option value=' + jsonData[iCount].catalogid + '>' + jsonData[iCount].catalogname + '</option>';
            }
            $("#<%=Select1.ClientID%>").html(table);
        }

        //--------------------------Bind Category --------------

        function GetCategoryCatalogwise(catalogid) {
            var _Catalog = {};
            _Catalog.catalogid = catalogid;
            $.ajax({
                type: "POST",
                url: "getData.asmx/GetCategorycatalogwise",
                data: "{catalog:" + JSON.stringify(_Catalog) + " }",
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                success: BuildCategoryDropDownList1,
                error: function (xhr, status, error) {
                    $('html, body').animate({ scrollTop: 0 }, '0.2');
                    $('#errorDiv').show();
                    $('#errorDiv').removeClass().addClass('alert alert-error');
                    $('#errorDiv').html("<button data-dismiss='alert' class='close'>×</button> <strong>Error , </strong>There are some technical error. Please Try Again.");
                }
            });
        }
        function BuildCategoryDropDownList1(result) {
            var JoinCtr = 0;
            var RechargeCtr = 0;
            var table = '<option  value="0" >  Select </option>';
            var jsonData = result.d;
            for (var iCount = 0; iCount < jsonData.length; iCount++) {
                table += '<option value=' + jsonData[iCount].categoryid + '>' + jsonData[iCount].catname + '</option>';
            }
            $("#<%=Select2.ClientID%>").html(table);
        }

        //_________________________Bind Grid_________________________
        function GetProductEvoucher(lotid, datefrom, dateto, catalog, category, lotno, Evouchercode, ostatus) {

            $.ajax({
                type: "POST",
                url: "getData.asmx/GetProductEvoucher",
                data: "{lotid:" + lotid + ",solddate_from:'" + datefrom + "',solddate_to:'" + dateto + "', Catalog:'" + catalog + "' ,Category:'" + category + "',lotno:'" + lotno + "',code:'" + Evouchercode + "',status:'" + ostatus + "'}",
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                success: BindProductEvoucher,
                error: function (xhr, status, error) {

                }

            });
        }
        function BindProductEvoucher(msg) {

            var table = '';
            var jsonData = msg.d;
            $('#example').DataTable().fnDestroy();
            for (var iCount = 0; iCount < jsonData.length; iCount++) {
                var row = '<tr>';

                row += '<td>' + (iCount + 1) + '</td>';
                row += '<td>' + jsonData[iCount].lotno + '</td>';
                row += '<td>' + jsonData[iCount].catalogname + '</td>';
                row += '<td>' + jsonData[iCount].categoryname + '</td>';
                row += '<td>' + jsonData[iCount].pcode + '</td>';
                row += '<td class="hidden-phone">' + jsonData[iCount].mrp + '</td>';
                row += '<td class="hidden-phone">' + jsonData[iCount].lotconfirmdate + '</td>';
                row += '<td class="hidden-phone">' + jsonData[iCount].oactive + '</td>';
                row += '</tr>';
                table += row;
            }

            $('#repMsg').html(table);
            $('#progressdiv').html("");
            $('#example').dataTable().val(table);

        }
        //_________________________________ Bind Lot_______________________
        function Getlot(lotid) {

            $.ajax({
                type: "POST",
                url: "getData.asmx/GetLotDetails",
                data: "{lotid:" + lotid + " }",
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                success: BindDdlLot,
                error: function (xhr, status, error) {
                    $('html, body').animate({ scrollTop: 0 }, '0.2');
                    $('#errorDiv').show();
                    $('#errorDiv').removeClass().addClass('alert alert-error');
                    $('#errorDiv').html("<button data-dismiss='alert' class='close'>×</button> <strong>Error , </strong>There are some technical error. Please Try Again.");
                }

            });
        }
        function BindDdlLot(result) {
            var JoinCtr = 0;
            var RechargeCtr = 0;
            var table = '<option  value="0" > -- Select --  </option>';
            var jsonData = result.d;
            for (var iCount = 0; iCount < jsonData.length; iCount++) {
                table += '<option value=' + jsonData[iCount].lid + '>' + jsonData[iCount].lotno + '</option>';
            }
            $("#<%=sel1.ClientID%>").html(table);
        }

        //______________________________________________Evoucher Type Select______________________________

        function Free() {
            var free_v = $("#<%= Radio_free.ClientID%>").val();
            type_value = free_v;


        }

        function Sold() {
            var sold_v = $("#<%= Radio_sold.ClientID%>").val();
            type_value = sold_v;

        }

        //_________________Filter_____________________
        function FilterListEvoucher() {
            var errorText = '';
            var lotid = getUrlVars()["id"];

            var calender = $('#form-date-range').text();

            var parm = document.getElementById('<%= sel1.ClientID %>')
            var lotno = parm.options[parm.selectedIndex].value;

            var code = $("#<%=txtUserName.ClientID%>").val();

            var parm1 = document.getElementById('<%= Select1.ClientID %>')
            var catalog = parm1.options[parm1.selectedIndex].value;

            var parm2 = document.getElementById('<%= Select2.ClientID %>')
            var category = parm2.options[parm2.selectedIndex].value;

            if (lotid == undefined) {
                $('#progressdiv').html('<img src="../img/progress_loadings.GIF" />');
                setTimeout(function FilterListEvoucher() { GetProductEvoucher('0', calender, '', catalog, category, lotno, code, type_value) }, 100);
            }
            else {
                $('#progressdiv').html('<img src="../img/progress_loadings.GIF" />');
                setTimeout(function FilterListEvoucher() { GetProductEvoucher(lotid, calender, '', catalog, category, lotno, code, type_value) }, 100);
            }
        }


        function callPrint() {
            w = window.open("printwelcome.htm?name=Voucher List", "", "location=0,status=1,scrollbars=1,width=1000,height=650");
            w.moveTo(0, 0);
        }
 
    </script>--%>
    <style>
        .DisplayNone
        {
            display: none;
        }
    </style>
    <script type="text/javascript">

        var Lsmid = '';
        //_________________Document Ready_____________________
        $(document).ready(function () {
            $('#Addpartwidget').addClass('DisplayNone');
            getSchemeList();
        });

        //_________________On Add new click Method_____________________
        function OpencreateSchemeBox() {
            $('#Addpartwidget').removeClass('DisplayNone');
            $('#<%=txtschemename.ClientID%>').html('');
            $('#<%=txtdatefrom.ClientID%>').html('');
            $('#<%=txtdateto.ClientID%>').html('');
            $('#<%=txtamount.ClientID%>').html('');
            $('#<%=txtpoints.ClientID%>').html('');
            $('#<%=txtdescription.ClientID%>').html('');
            $('#btn_update').hide();
            return false;
        }

        //_________________On click percentage method_____________________
        function GetMemberWise() {
            var value1 = $('#<%=txtpoints.ClientID%>').val();
        }

        //_________________Email validating Function_____________________
        function validateemail(sText) {
            var i;
            var zero = 0;
            var one = 10;
            for (i = 0; i < sText.length; i++) { //alert(sText.charAt(i));
                if ("@" == sText.charAt(i)) {
                    var c;
                    var len = sText.length;
                    //alert(sText.charAt(i));
                    //alert(sText.charAt(i));
                    var p = sText.substring((i + 1), (len))
                    //alert(p);
                    for (c = 0; c < p.length; c++) {
                        if ("." == p.charAt(c)) {
                            //alert("correct");
                            return true;
                        }
                        else if (c == p.length) {
                            alert("Your Email Id Is Not In '.' Format");
                            document.getElementById("txtEmailId").focus();
                            //document.F1.email.value="";
                            return one;
                        }
                    }
                }
                else if (i == (sText.length - 1)) {
                    alert("Your Email Id Is Not In @  Format");
                    document.getElementById("txtEmailId").focus();
                    return one;
                }
            }
        }

        //_________________Numeric value validating Function_____________________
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

        //_________________Validating values entered by Member_____________________
        function CheckValidation() {

            if (document.getElementById("<%= txtschemename.ClientID %>").value == "") {
                alert("Enter Scheme Name !");
                document.getElementById("<%= txtschemename.ClientID %>").focus();
                return false;
            }
            if (IsNumeric(document.getElementById("<%= txtschemename.ClientID %>").value)) {
                alert("Enter Correct Scheme Name !");
                document.getElementById("<%= txtschemename.ClientID %>").focus();
                return false;
            }
            if (document.getElementById("<%= txtdatefrom.ClientID %>").value == "") {
                alert("Enter From Date. !");
                document.getElementById("<%= txtdatefrom.ClientID %>").focus();
                return false;
            }
            if (document.getElementById("<%= txtdateto.ClientID %>").value=="") {
                alert("Enter To Date !");
                document.getElementById("<%= txtdateto.ClientID %>").focus();
                return false;
            }
            if (document.getElementById("<%= txtamount.ClientID %>").value == "") {
                alert("Enter Minimum Amount !");
                document.getElementById("<%= txtamount.ClientID %>").focus();
                return false;
            }
            if (!IsNumeric(document.getElementById("<%= txtamount.ClientID %>").value)) {
                alert("Enter Valid Minimum Amount !");
                document.getElementById("<%= txtamount.ClientID %>").focus();
                return false;
            }

            if (document.getElementById("<%= txtpoints.ClientID %>").value == "") {
                alert("Enter Loyalty Percentage !");
                document.getElementById("<%= txtpoints.ClientID %>").focus();
                return false;
            }
            if (!IsNumeric(document.getElementById("<%= txtpoints.ClientID %>").value)) {
                alert("Enter Valid Loyalty Percentage !");
                document.getElementById("<%= txtpoints.ClientID %>").focus();
                return false;
            }
            var radio = 0;
            if ($('#<%=check1.ClientID %>').parent().hasClass('checked')) {
                radio = 1;
            }
            else {
                radio = 0;
            }
            var querytype = 'Insert';
            InsertLoyaltyScheme(document.getElementById("<%= txtschemename.ClientID %>").value, document.getElementById("<%= txtdatefrom.ClientID %>").value, document.getElementById("<%= txtdateto.ClientID %>").value, document.getElementById("<%= txtpoints.ClientID %>").value, document.getElementById("<%= txtdescription.ClientID %>").value, radio, querytype);
        }


        //_________________Method for creating new schemec and value saved in data base _____________________
        function InsertLoyaltyScheme(schemename, fromdate, todate, Points,Description,active,querytype) {
              
            $.ajax({
                type: "POST",
                url: "getdata.asmx/InsertLoyalityScheme",
                data: "{schemename:'" + schemename + "' ,fromdate:'" + fromdate + "' ,todate:'" + todate + "' ,Points:'" + Points + "' ,Description:'" + Description + "',active:'" + active + "',querytype:'" + querytype + "'}",
                dataType: "json",
                contentType: "application/json; charset=utf-8",
                success: binddetail,
                error: function (xhr, status, error) {

                }
            });
           }
            function binddetail(result) {
                var selctedval = result.d;
                if (selctedval == '1') {
                    getSchemeList();
                    $("#btn_add").attr("disabled", "disabled");
                    $('html, body').animate({ scrollTop: 0 }, '0.2');
                    $('#errorDiv').html("Scheme Is added Successfully!!");
                    $('#errorDiv').removeClass().addClass("<button data-dismiss='alert' class='close'>×</button> alert alert-success");
                    $('#errorDiv').show();
                }
                else {
                    getSchemeList();
                    $("#btn_add").removeAttr("disabled", "disabled");
                    $('html, body').animate({ scrollTop: 0 }, '0.2');
                    $('#errorDiv').html("Please try after some time !!");
                    $('#errorDiv').removeClass().addClass("<button data-dismiss='alert' class='close'>×</button> alert alert-error");
                    $('#errorDiv').show();

                }
            }

            //_________________Method To reset page _____________________
           function Reset() {
                window.location = "ManageLoyalityScheme.aspx";
            }

            //_________________Function to bind grid for displaying values _____________________
            function getSchemeList() {
                 $.ajax({
                    type: "POST",
                    url: "getData.asmx/getLoyaltySchemeList",
                    contentType: "application/json; charset=utf-8",
                    dataType: "json",
                    success: BindActivetionRequest,
                    error: function (xhr, status, error) {
                        alert(xhr.responseText);
                    }

                });
            }
            function BindActivetionRequest(msg) {
                var table = '';
                var jsonData = msg.d;
                for (var iCount = 0; iCount < jsonData.length; iCount++) {
                    var row = '<tr>';
                    row += '<td>' + (iCount + 1) + '</td>';
                    row += '<td>' + jsonData[iCount].Schemename + '</td>';
                    row += '<td>' + jsonData[iCount].Fromdate + '</td>';
                    row += '<td>' + jsonData[iCount].Todate + '</td>';
                    row += '<td>' + jsonData[iCount].Amount + '</td>';
                    row += '<td>' + jsonData[iCount].Loyalitypercentage + '</td>';
                    if (jsonData[iCount].Active == '0') {
                        row += '<td class="hidden-phone"><a href="#" onclick="return Editscheme(' + jsonData[iCount].Lsmid + ');" style="text-decoration:none;"><span class="btn btn-success">Edit</span></a>|<a href="#" onclick="DeleteScheme(' + jsonData[iCount].Lsmid + ');" style="text-decoration:none;"><span class="btn btn-warning">Delete</span></a>|<a href="#myModal2" data-toggle="modal" onclick="return ChangeStatus(' + jsonData[iCount].Lsmid + ');" style="text-decoration:none;"><span class="btn btn-warning">Activate</span></a></td>';
                    }
                    else {
                        row += '<td class="hidden-phone"><a href="#" onclick="return Editscheme(' + jsonData[iCount].Lsmid + ');" style="text-decoration:none;"><span class="btn btn-success">Edit</span></a>|<a href="#" onclick="DeleteScheme(' + jsonData[iCount].Lsmid + ');" style="text-decoration:none;"><span class="btn btn-warning">Delete</span></a>|<a href="#myModal2" data-toggle="modal"  onclick="return ChangeStatus(' + jsonData[iCount].Lsmid + ');" style="text-decoration:none;"><span class="btn btn-warning">Deactivate</span></a></td>';
                    }
                    row += '</tr>';
                    table += row;
                }
                $('#repMsg').html(table);
                $('#example').dataTable().val(table);

            }

            //_________________Function To assign Lsmid _____________________
            function ChangeStatus(Lsmid1) {
                Lsmid = Lsmid1;
            }
            //_________________Function To Change Status of scheme _____________________
            function UpdateConfirmation() {
                var scheme = {};
                var query = "ChangeStatus";
                scheme.QueryType = query;
                scheme.Lsmid = Lsmid;
                $.ajax({
                    type: "POST",
                    url: "getData.asmx/ManageSchemestatus",
                    data: "{proParam:" + JSON.stringify(scheme) + " }",
                    contentType: "application/json; charset=utf-8",
                    dataType: "json",
                    success: ChangeStatusSuccessMsg,
                    error: function (xhr, status, error) {
                        $('html, body').animate({ scrollTop: 0 }, '0.2');
                        $('#errorDiv').show();
                        $('#errorDiv').removeClass().addClass('alert alert-error');
                        $('#errorDiv').html("<button data-dismiss='alert' class='close'>×</button> <strong>Error , </strong>There are some technical error. Please Try Again.");

                    }
                });
            }
            function ChangeStatusSuccessMsg(succRes) {
                var result = succRes.d;
                if (result > 0) {
                    $('html, body').animate({ scrollTop: 0 }, '0.2');
                    $('#errorDiv').show();
                    $('#errorDiv').removeClass().addClass('alert alert-success');
                    $('#errorDiv').html("<button data-dismiss='alert' class='close'>×</button> <strong>Success , </strong>Scheme status change successfully.");
                    getSchemeList();
                }
                else {
                    $('html, body').animate({ scrollTop: 0 }, '0.2');
                    $('#errorDiv').show();
                    $('#errorDiv').removeClass().addClass('alert alert-error');
                    $('#errorDiv').html("<button data-dismiss='alert' class='close'>×</button> <strong>Failed , </strong>Scheme status not changed.");
                }
            }

            //_________________Function To assign Lsmid _____________________
            function Editscheme(Lsmid1) {
                Lsmid = Lsmid1;
                if (Lsmid > 0) {
                    GetSchemeDetails(Lsmid);
                }
            }
            //_________________Function To GET scheme Details _____________________
            function GetSchemeDetails(Lsmid) {
                $.ajax({
                    type: "POST",
                    url: "getData.asmx/GetSchemeDetails",
                    data: "{lsmid:" +Lsmid + " }",
                    contentType: "application/json; charset=utf-8",
                    dataType: "json",
                    success: ChangeStatusSuccess,
                    error: function (xhr, status, error) {
                        $('html, body').animate({ scrollTop: 0 }, '0.2');
                        $('#errorDiv').show();
                        $('#errorDiv').removeClass().addClass('alert alert-error');
                        $('#errorDiv').html("<button data-dismiss='alert' class='close'>×</button> <strong>Error , </strong>There are some technical error. Please Try Again.");

                    }
                });
            }

            function ChangeStatusSuccess(succRes) {
                var result = succRes.d;
                var lmsid = '';
                var schemename = '';
                var fromdate = '';
                var todate = '';
                var description = '';
                var amount = '';
                var loyality_percentage = '';
                var active = '';
                if (result.length > 0) {
                    $('#Addpartwidget').removeClass('DisplayNone');
                    $('#btn_add').addClass('DisplayNone');
                    $('#btn_update').removeClass('DisplayNone');
                    $("#<%= txtschemename.ClientID %>").val(result[0].Schemename);
                    $("#<%= txtdatefrom.ClientID %>").val(result[0].Fromdate);
                    $("#<%= txtdateto.ClientID %>").val(result[0].Todate);
                    $("#<%= txtamount.ClientID %>").val(result[0].Amount);
                    $("#<%= txtpoints.ClientID %>").val(result[0].Loyalitypercentage);
                    $("#<%= txtdescription.ClientID %>").val(result[0].Description);
                    if (result[0].Active == "1") {
                        $("#<%= check1.ClientID %>").parent().addClass('checked');
                    }
                 }
                else {
                    $('#Addpartwidget').addClass('DisplayNone');
                }
                return false;
            }
            //_________________Validating values entered by Member on Updation_____________________

            function UpdateScheme() {
            
                if (document.getElementById("<%= txtschemename.ClientID %>").value == "") {
                    alert("Enter Scheme Name !");
                    document.getElementById("<%= txtschemename.ClientID %>").focus();
                    return false;
                }
                if (IsNumeric(document.getElementById("<%= txtschemename.ClientID %>").value)) {
                    alert("Enter Correct Scheme Name !");
                    document.getElementById("<%= txtschemename.ClientID %>").focus();
                    return false;
                }
                if (document.getElementById("<%= txtdatefrom.ClientID %>").value == "") {
                    alert("Enter From Date. !");
                    document.getElementById("<%= txtdatefrom.ClientID %>").focus();
                    return false;
                }
                if (document.getElementById("<%= txtdateto.ClientID %>").value == "") {
                    alert("Enter To Date !");
                    document.getElementById("<%= txtdateto.ClientID %>").focus();
                    return false;
                }

                if (document.getElementById("<%= txtamount.ClientID %>").value == "") {
                    alert("Enter Minimum Amount !");
                    document.getElementById("<%= txtamount.ClientID %>").focus();
                    return false;
                }
                if (!IsNumeric(document.getElementById("<%= txtamount.ClientID %>").value)) {
                    alert("Enter Valid Minimum Amount !");
                    document.getElementById("<%= txtamount.ClientID %>").focus();
                    return false;
                }
                if (document.getElementById("<%= txtamount.ClientID %>").value == "") {
                    alert("Enter Loyalty Percentage !");
                    document.getElementById("<%= txtamount.ClientID %>").focus();
                    return false;
                }
                if (!IsNumeric(document.getElementById("<%= txtpoints.ClientID %>").value)) {
                    alert("Enter Valid Loyalty Percentage !");
                    document.getElementById("<%= txtpoints.ClientID %>").focus();
                    return false;
                }
                var radio = 0;
                if ($('#<%=check1.ClientID %>').parent().hasClass('checked')) {
                    radio = 1;
                    }
             else {
                    radio = 0;
                }
                var querytype = 'Update';
                UpdateLoyaltyscheme(Lsmid,document.getElementById("<%= txtschemename.ClientID %>").value, document.getElementById("<%= txtdatefrom.ClientID %>").value, document.getElementById("<%= txtdateto.ClientID %>").value, document.getElementById("<%= txtpoints.ClientID %>").value, document.getElementById("<%= txtdescription.ClientID %>").value, radio, querytype);
            }


            //_________________Method for creating new schemec and value saved in data base _____________________
            function UpdateLoyaltyscheme(Lsmid,schemename, fromdate, todate, Points, Description, active, querytype) {
               
                $.ajax({
                    type: "POST",
                    url: "getdata.asmx/UpdateLoyalityScheme",
                    data: "{Lsmid:'" + Lsmid + "',schemename:'" + schemename + "' ,fromdate:'" + fromdate + "' ,todate:'" + todate + "' ,Points:'" + Points + "' ,Description:'" + Description + "',active:'" + active + "',querytype:'" + querytype + "'}",
                    dataType: "json",
                    contentType: "application/json; charset=utf-8",
                    success: binddetail1,
                    error: function (xhr, status, error) {
                       
                    }
                });
            }
            function binddetail1(result) {
                var selctedval = result.d;
                if (selctedval == '1') {
                    getSchemeList();
                    $("#btn_update").attr("disabled", "disabled");
                    $('html, body').animate({ scrollTop: 0 }, '0.2');
                    $('#errorDiv').html("Scheme Is Updated Successfully!!");
                    $('#errorDiv').removeClass().addClass("<button data-dismiss='alert' class='close'>×</button> alert alert-success");
                    $('#errorDiv').show();
                }
                else {
                    $("#btn_update").removeAttr("disabled", "disabled");
                    $('html, body').animate({ scrollTop: 0 }, '0.2');
                    $('#errorDiv').html("Please try after some time !!");
                    $('#errorDiv').removeClass().addClass("<button data-dismiss='alert' class='close'>×</button> alert alert-error");
                    $('#errorDiv').show();

                }
            }
    </script>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="Server">
    <!-- BEGIN PAGE -->
    <div id="main-content">
        <!-- BEGIN PAGE CONTAINER-->
        <div class="container-fluid">
            <!-- BEGIN PAGE HEADER-->
            <div class="row-fluid">
                <div class="span12">
                    <!-- BEGIN THEME CUSTOMIZER-->
                    <!-- END THEME CUSTOMIZER-->
                    <h3 class="page-title">
                        Manage Loyalty Scheme <small></small>
                    </h3>
                    <ul class="breadcrumb">
                        <li><a href="Default.aspx"><i class="icon-home"></i></a><span class="divider">&nbsp;</span></li>
                        <li><a href="#">Masters</a> <span class="divider">&nbsp;</span></li>
                        <li><a href="ManageLoyalityScheme.aspx">Manage Loyalty Scheme</a><span class="divider-last">&nbsp;</span></li>
                        <li class="pull-right search-wrap">
                            <form class="hidden-phone" action="MemberSearch.aspx" method="get">
                            <div class="search-input-area">
                                <input id="Quick_member_Serch" class="search-query" type="text" placeholder="Quick Promoter Search">
                                <i class="icon-search" id="btn_QuickMemberSearch"></i>
                            </div>
                            </form>
                        </li>
                    </ul>
                </div>
            </div>
            <!-- END PAGE HEADER-->
            <!-- BEGIN PAGE CONTENT-->
            <!-- BEGIN FORM-->
            <%-- <form action="#"   class="form-horizontal">--%>
            <div class="form-horizontal">
                <!-- EVOUCHER DETAILS -->
                <div class="row-fluid" id="Addpartwidget">
                    <div class="span12">
                        <div class="widget">
                            <div class="widget-title">
                                <h4>
                                    <i class="icon-credit-card"></i>Create Scheme</h4>
                                <span class="tools"><a href="javascript:;" class="icon-chevron-down"></a></span>
                            </div>
                            <div id="errorDiv">
                            </div>
                            <div id="errorT" runat="server">
                            </div>
                            <div class="widget-body">
                                <div class="span6">
                                    <div class="control-group">
                                        <label class="control-label">
                                            &nbsp;Scheme Name</label>
                                        <div class="controls input-icon">
                                            <input type="text" id="txtschemename" class="span8" runat="server" onclick="return txtschemename_onclick()" />
                                            <span id="span_txtschemename" class="input-warning "><i id="I_txtschemename"></i>
                                            </span>
                                        </div>
                                    </div>
                                </div>
                                <div class="span6">
                                    <div class="control-group">
                                        <label class="control-label" style="width: 100px">
                                            Date Range
                                        </label>
                                        <div class="controls">
                                            <asp:TextBox ID="txtdatefrom" CssClass=" tooltips  m-ctrl-medium date-picker span4"
                                                data-mask="99/99/9999" placeholder="DD/MM/YYYY" runat="server" data-placement="right"
                                                data-original-title="Enter Date from Ex- DD/MM/YYYY"></asp:TextBox>
                                            <span class="text-inline">&nbsp; To&nbsp;</span>
                                            <asp:TextBox ID="txtdateto" CssClass=" tooltips  m-ctrl-medium date-picker span4"
                                                data-mask="99/99/9999" placeholder="DD/MM/YYYY" runat="server" data-placement="right"
                                                data-original-title="Enter Date To Ex- DD/MM/YYYY"></asp:TextBox>
                                        </div>
                                    </div>
                                </div>
                                <div class="clearfix">
                                </div>
                            </div>
                            <div class="widget-body">
                                <div class="span6">
                                    <div class="control-group">
                                        <label class="control-label">
                                           Minimum Amount</label>
                                        <div class="controls input-icon">
                                            <span class="add-on">
                                                <%=  Session["CurrencySymbol"]%></span>
                                            <input type="text" id="txtamount" class="span8" onkeyup="return GetMemberWise();"
                                                runat="server" />
                                            <span id="span_txtamount" class="input-warning "><i id="I_txtamount"></i></span>
                                        </div>
                                    </div>
                                </div>
                                <div class="span6">
                                    <div class="control-group">
                                        <label class="control-label">
                                            Points</label>
                                        <div class="controls input-icon">
                                            &nbsp;<input type="text" id="txtpoints" class="span4" onkeyup="GetMemberWise();"
                                                runat="server" />&nbsp;&nbsp;%
                                        </div>
                                    </div>
                                </div>
                                <div class="clearfix">
                                </div>
                            </div>
                            <div class="widget-body">
                                <div class="span6">
                                    <div class="control-group">
                                        <label class="control-label">
                                            Description</label>
                                        <div class="controls input-icon">
                                            <textarea type="text" rows="3" cols="3" id="txtdescription" class="span8" runat="server" />
                                        </div>
                                    </div>
                                </div>
                                <div class="span6">
                                    <div class="control-group">
                                        <label class="control-label">
                                            Active</label>
                                        <div class="controls">
                                            <asp:CheckBox ID="check1" runat="server"/>
                                        </div>
                                    </div>
                                </div>
                                <div class="clearfix">
                                </div>
                            </div>
                            <div class="widget-body">
                                <div class="span12 center" align="center">
                                    <button class="btn btn-success" type="button" id="btn_add" onclick="javascrip:CheckValidation();"
                                        tabindex="8">
                                        <i class=" icon-plus icon-white"></i>Add Scheme</button>
                                    <button class="btn btn-info" type="button" id="btn_update" onclick="javascrip:UpdateScheme();"
                                        tabindex="10">
                                        <i class="icon-refresh icon-white"></i>Update</button>
                                    <button class="btn btn-inverse" runat="server" type="reset" tabindex="9" id="btn_reset"
                                        onclick="Reset();">
                                        <i class="icon-remove icon-white"></i>Reset</button>
                                </div>
                            </div>
                            <br clear="all">
                        </div>
                    </div>
                </div>
            </div>
            <!-- END EVOUCHER DETAILS -->
            <!-- END FORM-->
            <!-- EVOUCHER LIST  -->
            <div class="row-fluid">
                <div class="span12">
                    <div class="widget">
                        <div class="widget-title">
                            <h4>
                                <i class="icon-list-ol"></i>Loyalty Scheme List
                            </h4>
                            <span class="tools"><a href="javascript:;" class="icon-download-alt element" data-original-title="Download"
                                data-toggle="tooltip" data-placement="top"></a><a href="javascript:;" class="icon-print element"
                                    data-original-title="Print" onclick="callPrint();" data-toggle="tooltip" data-placement="top">
                                </a><a href="javascript:;" class="icon-chevron-down"></a>
                                <!--<a href="javascript:;" class="icon-remove"></a>-->
                            </span>
                        </div>
                        <div class="widget-body" id="Div1">
                            <div class="clearfix">
                                <div class="btn-group">
                                    <button id="Button3" onclick="return OpencreateSchemeBox();" class="btn green">
                                        Add New <i class="icon-plus"></i>
                                    </button>
                                </div>
                            </div>
                            <div class="space15">
                            </div>
                            <table class="table table-striped table-hover table-bordered" id="Table1">
                                <thead>
                                    <tr style="background-color: #F0F0F0">
                                        <th>
                                            S.No.
                                        </th>
                                        <th>
                                            Scheme Name
                                        </th>
                                        <th>
                                            From(Date)
                                        </th>
                                        <th>
                                            To(Date)
                                        </th>
                                        <th>
                                         Minimum Amount(<%=Session["CurrencySymbol"]%>)
                                        </th>
                                        <th class="hidden-phone">
                                            Points
                                        </th>
                                        <th class="hidden-phone">
                                            Options
                                        </th>
                                    </tr>
                                </thead>
                                <tbody id="repMsg">
                                </tbody>
                            </table>
                        </div>
                    </div>
                </div>
            </div>
            <!-- END EVOUCHER LIST -->
            <!-- END PAGE CONTENT-->
        </div>
        <!-- END PAGE CONTAINER-->
        <!-- END PAGE -->
        <!-- BEGIN JAVASCRIPTS -->
        <!-- Load javascripts at bottom, this will reduce page load time -->
        <!-- ie8 fixes -->
        <!--[if lt IE 9]>
   <script src="js/excanvas.js"></script>
   <script src="js/respond.js"></script>
   <![endif]-->
    </div>
     <div id="myModal2" class="modal hide fade" tabindex="-1" role="dialog" aria-labelledby="myModalLabel2"
                    aria-hidden="true">
                    <div class="modal-header">
                        <button type="button" class="close" data-dismiss="modal" aria-hidden="true">
                            ×</button>
                        <h3 id="myModalLabel2">
                            Change Scheme Status</h3>
                    </div>
                    <div class="modal-body">
                        <p>
                            Are you sure you want to change the status.</p>
                    </div>
                    <div class="modal-footer">
                        <button data-dismiss="modal" class="btn btn-primary" onclick="UpdateConfirmation();">
                            OK</button>
                        <button data-dismiss="modal" class="btn btn-primary" style="background: black;">
                            No</button>
                    </div>
                </div>
    <script type="text/javascript" src="../assets/chosen-bootstrap/chosen/chosen.jquery.min.js"></script>
    <script type="text/javascript" src="../assets/uniform/jquery.uniform.min.js"></script>
    <script type="text/javascript" src="../assets/data-tables/jquery.dataTables.js"></script>
    <script type="text/javascript" src="../assets/data-tables/DT_bootstrap.js"></script>
    <script type="text/javascript" src="../assets/bootstrap-datepicker/js/bootstrap-datepicker.js"></script>
    <script type="text/javascript" src="../assets/bootstrap-daterangepicker/date.js"></script>
    <script type="text/javascript" src="../assets/bootstrap-daterangepicker/daterangepicker.js"></script>
    <script type="text/javascript" src="../js/scripts.js"></script>
    <!-- END JAVASCRIPTS -->
    </div> </div> </div> </div> </div> </div> </div> </div> </div> </div> </div> </div>
    </div> </div> </div> </div> </div> </div> </div> </div> </div> </div> </div> </div>
    </div> </div>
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
</div>
</div>
</div>
</div>
</div>
</div>
</div>
</asp:Content>
