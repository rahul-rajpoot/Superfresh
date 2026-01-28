<%@ Page Title="" Language="C#" MasterPageFile="~/BOA/AdminMaster.master" AutoEventWireup="true" CodeFile="MembersSearch1.aspx.cs" Inherits="BOA_MembersSearch1" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="Server">
    <script src="d_newdhr/js/jquery-2.1.3.js"></script>

    <!--- PAGE SPECIFIC SCRIPTS ENDS -->
    <script>
        $(function () {
            // $("#datepicker").datepicker();
        });
    </script>
    <script>
        $(function () {
            //  $("#datepicker1").datepicker();
        });
    </script>

    <script>
        $(function () {
            //$("#fromDOA").datepicker();
        });
    </script>
    <script>
        $(function () {
            //$("#toDoA").datepicker();
        });
    </script>
    <script>


        var today = new Date();
        var dd = today.getDate();
        var mm = today.getMonth() + 1; //January is 0!
        var yyyy = today.getFullYear();

        if (dd < 10) {
            dd = '0' + dd
        }

        if (mm < 10) {
            mm = '0' + mm
        }

        today = dd + '/' + mm + '/' + yyyy;
        var type_value = "Free";
        var id = getQuery('search_text');
        var loginid = '';


        //________________________________________________Document Ready _________________________________
        jQuery(document).ready(function () {
            //  $('#datepicker').val(today);
            //  $('#datepicker1').val(today);

            if (id != undefined) {

                loginid = id;
                today = '';
                $('#ctl00_ContentPlaceHolder1_txtUserName').val(loginid);
                $('#datepicker').val('');
                $('#datepicker1').val('');
                GetEVoucher(loginid, '', '', '', '', '', '', '', '', '', $('#datepicker').val(), $('#datepicker1').val(), '', '', '0', '0', '0', '0');

            }
            else {
                GetEVoucher('', '', '', '', '', '', '', '', '', '', $('#datepicker').val(), $('#datepicker1').val(), '', '', '0', '0', '0', '0');
            }

            // getParams();
            GetRAnkList('0');
            GetCountryList(96);
            GetStateList(96);
            //  GetdistrictList('0')
            //  GetdiCityList('0')


        });

        function getQuery(key) {
            var temp = location.search.match(new RegExp(key + "=(.*?)($|\&)", "i"));
            if (!temp) return;
            return temp[1];
        }
        function reset() {
            $('#datepicker').val('');
            $('#datepicker1').val('');

        }

        function GetRAnkList(s) {
            $.ajax({
                type: "POST",
                url: "getData.asmx/GetKit",
                //Pass the "Count" parameter, via JSON object.
                data: "{kid:'" + s + "', kitType:'-1'}",
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                success: BuildTable,
                error: function (xhr, status, error) {

                }

            });
        }
        function BuildTable(msg) {
            var JoinCtr = 0;
            var RechargeCtr = 0;
            var table = '<option  value="" >--Select Package--</option>';
            var jsonData = msg.d;
            for (var iCount = 0; iCount < jsonData.length; iCount++) {
                if (jsonData[iCount].kitType == '1' && JoinCtr == '0') {
                    JoinCtr = JoinCtr + 1;
                    table += '<optgroup label="----Upgrade Package----" />'
                }
                if (jsonData[iCount].kitType == '0' && RechargeCtr == '0') {
                    RechargeCtr = RechargeCtr + 1;
                    table += '<optgroup label="----Joining Package----" />'
                }
                else {
                }
                table += '<option value=' + jsonData[iCount].kID + '>' + jsonData[iCount].kitCode + '</option>';
            }
            //  $('#ddlrank').html(table);

        }

        function GetCountryList(countryid) {
            var _Category = {};
            _Category.CID = countryid;
            //alert(countryid);
            _Category.countryid = 96;
            $.ajax(
			{
			    type: "POST",
			    url: "getData.asmx/GetCountryList",
			    data: "{CountryId:0 }",
			    contentType: "application/json; charset=utf-8",
			    dataType: "json",
			    success: BuildCountryropDownList,
			    error: function (xhr, status, error) {
			        $('html, body').animate({ scrollTop: 0 }, '0.2');
			        $('#errorDiv').show();
			        $('#errorDiv').removeClass().addClass('alert alert-error');
			        $('#errorDiv').html("<button data-dismiss='alert' class='close'>×</button> <strong>Error , </strong>There are some technical error. Please Try Again.");
			    }

			});
        }

        function BuildCountryropDownList(result) {

            var JoinCtr = 0;
            var RechargeCtr = 0;
            var table = '<option  value="0" >  Select Country  </option>';


            var table
            var jsonData = result.d;

            for (var iCount = 0; iCount < jsonData.length; iCount++) {
                table += '<option value=' + jsonData[iCount].cid + '>' + jsonData[iCount].Countryname + '</option>';
            }
            $('#ddl_country').html(table);
            $('#ddl_country').val('96');

        }
        function GetStateList(countryid) {

            var _Category = {};
            _Category.CID = countryid;
            //alert(countryid);
            _Category.countryid = 96;
            $.ajax(
			{
			    type: "POST",
			    url: "getData.asmx/getStateList",
			    data: "{CountryId:'" + countryid + "' }",
			    contentType: "application/json; charset=utf-8",
			    dataType: "json",
			    success: BuildsateDownList,
			    error: function (xhr, status, error) {
			        $('html, body').animate({ scrollTop: 0 }, '0.2');
			        $('#errorDiv').show();
			        $('#errorDiv').removeClass().addClass('alert alert-error');
			        $('#errorDiv').html("<button data-dismiss='alert' class='close'>×</button> <strong>Error , </strong>There are some technical error. Please Try Again.");
			    }

			});
        }

        function BuildsateDownList(result) {

            var JoinCtr = 0;
            var RechargeCtr = 0;
            var table = '<option  value="0" >  Select State  </option>';


            var table
            var jsonData = result.d;

            for (var iCount = 0; iCount < jsonData.length; iCount++) {
                table += '<option value=' + jsonData[iCount].sid + '>' + jsonData[iCount].Statename + '</option>';
            }
            $('#ddlstate').html(table);
            $('#ddldistrict').attr('enabled', 'enabled');

        }

        function Changcountry(sid) {
            GetStateList(sid);

        }
        function GetdistrictList(countryid) {

            var _Category = {};
            _Category.CID = countryid;
            //alert(countryid);
            _Category.countryid = 96;
            $.ajax(
			{
			    type: "POST",
			    url: "getData.asmx/getdistrictList",
			    data: "{CountryId:'" + countryid + "' }",
			    contentType: "application/json; charset=utf-8",
			    dataType: "json",
			    success: BuildDistrictDownList,
			    error: function (xhr, status, error) {
			        $('html, body').animate({ scrollTop: 0 }, '0.2');
			        $('#errorDiv').show();
			        $('#errorDiv').removeClass().addClass('alert alert-error');
			        $('#errorDiv').html("<button data-dismiss='alert' class='close'>×</button> <strong>Error , </strong>There are some technical error. Please Try Again.");
			    }

			});
        }
        function ChangState(sid) {
            GetdistrictList(sid);

        }


        function BuildDistrictDownList(result) {

            var JoinCtr = 0;
            var RechargeCtr = 0;
            var table = '<option  value="0" >  Select District  </option>';



            var jsonData = result.d;

            for (var iCount = 0; iCount < jsonData.length; iCount++) {
                table += '<option value=' + jsonData[iCount].distID + '>' + jsonData[iCount].DistName + '</option>';
            }
            $('#ddldistrict').html(table);

        }

        function GetdiCityList(countryid) {

            var _Category = {};
            _Category.CID = countryid;
            //alert(countryid);
            _Category.countryid = 96;
            $.ajax(
			{
			    type: "POST",
			    url: "getData.asmx/GetcityList",
			    data: "{distid:'" + countryid + "' }",
			    contentType: "application/json; charset=utf-8",
			    dataType: "json",
			    success: BuildCityDownList,
			    error: function (xhr, status, error) {
			        $('html, body').animate({ scrollTop: 0 }, '0.2');
			        $('#errorDiv').show();
			        $('#errorDiv').removeClass().addClass('alert alert-error');
			        $('#errorDiv').html("<button data-dismiss='alert' class='close'>×</button> <strong>Error , </strong>There are some technical error. Please Try Again.");
			    }

			});
        }
        function Changedistrict(Distid) {
            GetdiCityList(Distid);

        }


        function BuildCityDownList(result) {

            var JoinCtr = 0;
            var RechargeCtr = 0;
            var table = '<option  value="0" >  Select City  </option>';


            var table
            var jsonData = result.d;

            for (var iCount = 0; iCount < jsonData.length; iCount++) {
                table += '<option value=' + jsonData[iCount].CTID + '>' + jsonData[iCount].cityName + '</option>';
            }
            $('#ddlcity').html(table);

        }


        function GetRAnkList(countryid) {

            var _Category = {};
            _Category.CID = countryid;
            //alert(countryid);
            _Category.countryid = 96;
            $.ajax(
			{
			    type: "POST",
			    url: "getData.asmx/GetRank",
			    data: "{Rank:0 }",
			    contentType: "application/json; charset=utf-8",
			    dataType: "json",
			    success: BuildRankropDownList,
			    error: function (xhr, status, error) {
			        $('html, body').animate({ scrollTop: 0 }, '0.2');
			        $('#errorDiv').show();
			        $('#errorDiv').removeClass().addClass('alert alert-error');
			        $('#errorDiv').html("<button data-dismiss='alert' class='close'>×</button> <strong>Error , </strong>There are some technical error. Please Try Again.");
			    }

			});
        }

        function BuildRankropDownList(result) {
            var JoinCtr = 0;
            var RechargeCtr = 0;
            var table = '<option  value="" >  Select Rank  </option>';
            var table
            var jsonData = result.d;
            for (var iCount = 0; iCount < jsonData.length; iCount++) {
                table += '<option value=' + jsonData[iCount].payid + '>' + jsonData[iCount].pay + '</option>';
            }
            $('#ddlrank').html(table);


        }

        //_______________________________________________Get All E- Voucher List _________________________________________

        function GetEVoucher(loginid, name, sname, directMember, mobile, email, kid, activated, pan, bank, calenderfrom, calenderto, pinno, panno, distid, ctid, cid, sid) {

            $.ajax({

                type: "POST",
                url: "getData.asmx/Membersearch3",
                data: "{loginid:'" + loginid + "', name:'" + name + "',sname:'" + sname + "',directMember:'" + directMember + "',mobile:'" + mobile + "', email:'" + email + "', kid : '" + kid + "', activated : '" + activated + "',  pan:'" + pan + "',bank:'" + bank + "',calenderfrom:'" + calenderfrom + "',calenderto:'" + calenderto + "', pinno:'" + pinno + "', panno : '" + panno + "',  distid:'" + distid + "',ctid:'" + ctid + "',cid:'" + cid + "',sid:'" + sid + "',fromdoa:'" + $("#fromDOA").val() + "',toDOA:'" + $("#toDoA").val() + "'}",
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                success: BindListVoucher1,
                error: function (xhr, status, error) {
                }
            });
        }
        function BindListVoucher1(msg) {

            var table = '';
            var jsonData = msg.d;

            for (var iCount = 0; iCount < jsonData.length; iCount++) {
                var row = '<tr>';
                row += '<td>' + (iCount + 1) + '</td>';
                row += '<td>' + jsonData[iCount].loginid + '</td>';
                row += '<td class="hidden-phone">' + jsonData[iCount].name + '</td>';
                row += '<td class="hidden-phone">' + jsonData[iCount].kid + '</td>';

                row += '<td class="hidden-phone">' + jsonData[iCount].regdate + '</td>';
                row += '<td class="hidden-phone">' + jsonData[iCount].confdate + '</td>';
                row += '<td class="hidden-phone">' + jsonData[iCount].sloginid + '</td>';
                //row += '<td>' + jsonData[iCount].PS + ' </td>';
                //row += '<td> ' + jsonData[iCount].PGS + '</td>';
                //row += '<td>' + jsonData[iCount].TGS + ' </td>';
                //row += '<td>' + jsonData[iCount].CGS + ' </td>';
                row += '<td>' + jsonData[iCount].mobile + '</td>';
                row += '<td>' + jsonData[iCount].package + '</td>';
                // row+='<td>'+jsonData[iCount].PS+'</td>';
                row += '<td>' + jsonData[iCount].emailid + '</td>';
                // row += '<td>' + jsonData[iCount].mempan + '</td>';
                //row += '<td>' + jsonData[iCount].accountno + '</td>';
                // row += '<td>' + jsonData[iCount].corebank + '</td>';
                // row += '<td>' + jsonData[iCount].ifsccode + '</td>';
                //  row += '<td class="hidden-phone">' + jsonData[iCount].country + '</td>';
                // row += '<td class="hidden-phone">' + jsonData[iCount].state + '</td>';
                //  row += '<td class="hidden-phone">' + jsonData[iCount].district + '</td>';
                // row += '<td class="hidden-phone">' + jsonData[iCount].city + '</td>';
                row += '<td class="hidden-phone">' + jsonData[iCount].address + '</td>';
                row += '<td><span title="' + jsonData[iCount].Password + '">*****</span></td>';
                row += '<td><span title="' + jsonData[iCount].trPassword + '">*****</span></td>';

                row += '<td  class="hidden-phone"><a href="ProfileView.aspx?id=' + jsonData[iCount].regno + '" target="_blank"  >View</a></td>';
                row += '</tr>';
                table += row;
            }
            $('#repMsg').html(table);
            $('#example').dataTable().val(table);
            $('#progressdiv').html("");
            $('#progressicon_text').html("");
            $('#progressicon_text_Name').html("");
            $('#progressicon_text_sname').html("");
            $('#progressicon_text_dm').html("");
            $('#progressicon_mobile').html("");
            $('#progressicon_Email').html("");
        }
        function GetKIT(loginid, name, sname, directMember, mobile, email, kid, pan, bank, calenderfrom, calenderto) {
            $.ajax({

                type: "POST",
                url: "getData.asmx/Membersearch2",
                data: "{loginid:'" + loginid + "', name:'" + name + "',sname:'" + sname + "',directMember:'" + directMember + "',mobile:'" + mobile + "', email:'" + email + "', kid : '" + kid + "',  pan:'" + pan + "',bank:'" + bank + "',calenderfrom:'" + calenderfrom + "',calenderto:'" + calenderto + "'}",
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                success: BindListVoucher,
                error: function (xhr, status, error) {
                }
            });
        }

        function BindListVoucher(msg) {
            debugger;
            var table = '';
            var jsonData = msg.d;
            for (var iCount = 0; iCount < jsonData.length; iCount++) {
                var row = '<tr>';
                row += '<td>' + jsonData[iCount].loginid + '</td>';
                row += '<td class="hidden-phone">' + jsonData[iCount].name + '</td>';
                row += '<td class="hidden-phone">' + jsonData[iCount].kid + '</td>';
                row += '<td>' + jsonData[iCount].mobile + '</td>';
                row += '<td class="hidden-phone">' + jsonData[iCount].regdate + '</td>';
                row += '<td class="hidden-phone">' + jsonData[iCount].confdate + '</td>';
                row += '<td class="hidden-phone">' + jsonData[iCount].sloginid + '</td>';
                row += '<td>' + jsonData[iCount].emailid + '</td>';
                row += '<td>' + jsonData[iCount].mempan + '</td>';
                row += '<td>' + jsonData[iCount].accountno + '</td>';
                row += '<td>' + jsonData[iCount].corebank + '</td>';
                row += '<td>' + jsonData[iCount].ifsccode + '</td>';

                row += '<td class="hidden-phone">' + jsonData[iCount].address + '</td>';
                row += '<td><span  title="' + jsonData[iCount].Password + '">*****</span></td>';
                row += '<td> <span  title="' + jsonData[iCount].trPassword + '">*****</span> </td>';
                row += '<td  class="hidden-phone"><a href="ProfileView.aspx?id=' + jsonData[iCount].regno + '" target="_blank"  >View</a></td>';
                row += '</tr>';
                table += row;
            }
            $('#repMsg').html(table);
            //  $('#example').dataTable().val(table);
            $('#progressdiv').html("");
            $('#progressicon_text').html("");
            $('#progressicon_text_Name').html("");
            $('#progressicon_text_sname').html("");
            $('#progressicon_text_dm').html("");
            $('#progressicon_mobile').html("");
            $('#progressicon_Email').html("");
        }

        //_______________________________________________ Name Search on (TextChang) _________________________________________


        //_______________________________________________ Sponsor Name Search on (TextChang) _________________________________________


        //_______________________________________________ Direct Member Name Search on (TextChang) _________________________________________



        //_______________________________________________ Email Name Search on (TextChang) _________________________________________
        function GetEmailWise() {
            if ($("#<%=txtEmail.ClientID%>").val().length >= 0) {
                $('#progressicon_Email').html('<img src="../assets/pre-loader/Textpreloader.GIF"   />');
                setTimeout(function GetEmailWise() { GetEVoucher('', '', '', '', '', $("#<%=txtEmail.ClientID%>").val(), '', '', '', '', $('#datepicker').val(), $('#datepicker1').val(), $('#ctl00_ContentPlaceHolder1_txtpin').val(), $('#ctl00_ContentPlaceHolder1_txtpan').val(), $('#ddldistrict').val(), $('#ddlcity').val(), $('#ddl_country').val(), $('#ddlstate').val()) }, 100);
            }
        }
        //_______________________________________________ Filter Kid, Username and Sale Date on List Evoucher Button _________________________________________

        function FilterListEvoucher() {
            var loginid = $("#<%= txtUserName.ClientID%>").val();
            var name = $("#<%= txtname.ClientID%>").val();
            var sname = $("#<%= txt_sname.ClientID%>").val();
            var directMember = $("#<%= txt_dm.ClientID%>").val();
            var mobile = $("#<%= txtMobile.ClientID%>").val();
            var email = $("#<%= txtEmail.ClientID%>").val();
            var kid = $('#ddlrank').val();
            var activated = $('#ddlactivation').val();
            var pan = $("#<%= Select1.ClientID%>").val();
            var bank = $("#<%= Select2.ClientID%>").val();

            $('#progressdiv').html('<img src="../img/progress_loading.GIF" />');
            setTimeout(function GetName() { GetEVoucher(loginid, name, sname, directMember, mobile, email, kid, activated, pan, bank, $('#datepicker').val(), $('#datepicker1').val(), $('#ctl00_ContentPlaceHolder1_txtpin').val(), $('#ctl00_ContentPlaceHolder1_txtpan').val(), $('#ddldistrict').val(), $('#ddlcity').val(), $('#ddl_country').val(), $('#ddlstate').val()) }, 100);
        }

        // ctl00_ContentPlaceHolder1_txtpin
        // ctl00_ContentPlaceHolder1_txtpan
        // ddldistrict
        // ddlcity
        // ddl_country
        // ddlstate
        //_______________________________________________ Print _________________________________________

        function callPrint() {
            w = window.open("printwelcome.htm?name=Member List", "", "location=0,status=1,scrollbars=1,width=1000,height=650");
            w.moveTo(0, 0);
        }
        //________________________________________________Query String  _________________________________

        function getParams() {
            var idx = document.URL.indexOf('?');
            var params = new Array();
            if (idx != -1) {
                var pairs = document.URL.substring(idx + 1, document.URL.length).split('&');
                for (var i = 0; i < pairs.length; i++) {
                    nameVal = pairs[i].split('=');
                    params[nameVal[0]] = nameVal[1];
                    SearchTextFuncation(nameVal[1]);
                }
            }
            else {
                GetEVoucher('', '', '', '', '', '', '', '', '', '', '', '', '', '0', '0', '0', '0');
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
                        <h2>Member Search</h2>
                        <span>Member Search</span>
                    </div>
                </div>
                <div class="col-md-8 column">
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
                <!-- BEGIN PAGE CONTAINER-->

                <div class="row">
                    <div class="col-md-12">
                        <div class="inbox-sec">
                            <div class="row">

                                <div class="col-sm-12">
                                    <div class="inbox-lists">
                                        <div class="inbox-action mainheading">
                                            <h4>
                                                <i class="fa fa-credit-card"></i>Search Member</h4>
                                        </div>
                                        <div id="errorDiv">
                                        </div>
                                        <div class="mesages-lists">
                                            <div id="searchDir" class="stepsForm sf-theme-red">
                                                <div class=" ng-pristine ng-valid">
                                                    <div class="row">
                                                        <div class="col-sm-4">
                                                            <label>
                                                                Rank</label>
                                                            <div class="sf_columns">


                                                                <select data-placeholder="-- Select --" class="span8" id="ddlrank" onchange="Getkit1(this.value);"></select>


                                                            </div>
                                                        </div>

                                                        <div class="col-sm-4">
                                                            <label>
                                                                Select Registration Date
                                                            </label>
                                                            <div class="sf_columns">
                                                                <%--  <div id="form-date-range" class="btn">
                                                <i class="icon-calendar"></i>&nbsp;<span></span> <b class="caret"></b>
                                            </div>--%>
                                                                <input class="mobile-phone50" type="text" id="datepicker">
                                                                <input class="mobile-phone50" type="text" id="datepicker1">
                                                            </div>
                                                        </div>

                                                        <div class="col-sm-4">
                                                            <label>
                                                                Activated By</label>
                                                            <div class="sf_columns">


                                                                <select data-placeholder="-- Select --" class="span8" id="ddlactivation">
                                                                    <option value="0">--select---</option>
                                                                    <option value="1">Self Activated</option>
                                                                    <option value="2">Activated By Admin</option>
                                                                </select>


                                                            </div>
                                                        </div>

                                                        <div class="col-sm-4">
                                                            <label>
                                                                Select Activation Date
                                                            </label>
                                                            <div class="sf_columns">
                                                                <%--  <div id="form-date-range" class="btn">
                                                <i class="icon-calendar"></i>&nbsp;<span></span> <b class="caret"></b>
                                            </div>--%>
                                                                <input class="mobile-phone50" type="text" id="fromDOA">
                                                                <input class="mobile-phone50" type="text" id="toDoA">
                                                            </div>
                                                        </div>

                                                        <div class="col-sm-4">
                                                            <label>
                                                                User Name/Unique Id</label>
                                                            <div class="sf_columns input-icon">
                                                                <input type="text" id="txtUserName" class="span8" onkeyup="return GetMemberWise();"
                                                                    runat="server" />
                                                                <span id="span_id_fname" class="input-warning "><i id="progressicon_text"></i></span>
                                                            </div>
                                                        </div>

                                                        <div class="col-sm-4">
                                                            <label>
                                                                Name</label>
                                                            <div class="sf_columns input-icon">
                                                                <input type="text" id="txtname" class="span8" onkeyup="return GetName();" runat="server" />
                                                                <span id="span_id_name" class="input-warning "><i id="progressicon_text_Name"></i>
                                                                </span>
                                                            </div>
                                                        </div>

                                                        <div class="col-sm-4">
                                                            <label>
                                                                Sponsor ID</label>
                                                            <div class="sf_columns input-icon">
                                                                <input type="text" id="txt_sname" class="span8" onkeyup="return Getsname();" runat="server" />
                                                                <span id="span_id_sname" class="input-warning "><i id="progressicon_text_sname"></i>
                                                                </span>
                                                            </div>
                                                        </div>

                                                        <div class="col-sm-4">
                                                            <label>
                                                                Direct Member</label>
                                                            <div class="sf_columns input-icon">
                                                                <input type="text" id="txt_dm" class="span8" onkeyup="return GetDm();" runat="server" />
                                                                <span id="span_id_dm" class="input-warning "><i id="progressicon_text_dm"></i></span>
                                                            </div>
                                                        </div>

                                                        <div class="col-sm-4">
                                                            <label>
                                                                Select Country</label>
                                                            <div class="sf_columns">


                                                                <select data-placeholder="-- Select  Country--" class="span8" id="ddl_country" onchange="Changcountry(this.value);">
                                                                </select>


                                                            </div>
                                                        </div>

                                                        <div class="col-sm-4">
                                                            <label>
                                                                Select State</label>
                                                            <div class="sf_columns">


                                                                <select data-placeholder="-- Select state--" class="span8" id="ddlstate" onchange="ChangState(this.value);"></select>


                                                            </div>
                                                        </div>

                                                        <div class="col-sm-4">
                                                            <label>
                                                                Select District</label>
                                                            <div class="sf_columns">


                                                                <select data-placeholder="-- Select  Country--" class="span8" id="ddldistrict" onchange="Changedistrict(this.value);">
                                                                    <option value="0">Select District  </option>
                                                                </select>


                                                            </div>
                                                        </div>

                                                        <div class="col-sm-4">
                                                            <label>
                                                                Select City</label>
                                                            <div class="sf_columns">


                                                                <select data-placeholder="-- Select state--" class="span8" id="ddlcity" onchange="Changcity(this.value);">
                                                                    <option value="0">Select City  </option>
                                                                </select>


                                                            </div>
                                                        </div>

                                                        <div class="col-sm-4">
                                                            <label>
                                                                Pincode No.</label>
                                                            <div class="sf_columns input-icon">
                                                                <input type="text" id="txtpin" class="span8" onkeyup="return GetMobileWise();"
                                                                    runat="server" />
                                                                <span id="span1" class="input-warning "><i id="I1"></i>
                                                                </span>
                                                            </div>
                                                        </div>
                                                        <div class="col-sm-4">
                                                            <label>
                                                                PAN No.</label>
                                                            <div class="sf_columns input-icon">
                                                                <input type="text" id="txtpan" class="span8" onkeyup="return GetEmailWise();" runat="server" />
                                                                <span id="span2" class="input-warning "><i id="I2"></i></span>
                                                            </div>
                                                        </div>

                                                        <div class="col-sm-4">
                                                            <label>
                                                                Mobile No.</label>
                                                            <div class="sf_columns input-icon">
                                                                <input type="text" id="txtMobile" class="span8" onkeyup="return GetMobileWise();"
                                                                    runat="server" />
                                                                <span id="span_id_mobile" class="input-warning "><i id="progressicon_mobile"></i>
                                                                </span>
                                                            </div>
                                                        </div>
                                                        <div class="col-sm-4">
                                                            <label>
                                                                Email ID</label>
                                                            <div class="sf_columns input-icon">
                                                                <input type="text" id="txtEmail" class="span8" onkeyup="return GetEmailWise();" runat="server" />
                                                                <span id="span_id_Email" class="input-warning "><i id="progressicon_Email"></i></span>
                                                            </div>
                                                        </div>




                                                        <div class="widget-body" style="display: none;">
                                                            <div class="span6">
                                                                <div class="col-sm-4">
                                                                    <label>
                                                                        PAN No.</label>
                                                                    <div class="sf_columns input-icon">
                                                                        <select data-placeholder="-- Select --" class="span8" runat="server" tabindex="-1"
                                                                            id="Select1">
                                                                            <option value='0'>--Select--</option>
                                                                            <option value="1">Update</option>
                                                                            <option value="2">Not Update</option>
                                                                        </select>
                                                                    </div>
                                                                </div>
                                                            </div>
                                                            <div class="span6" style="display: none;">
                                                                <div class="col-sm-4">
                                                                    <label>
                                                                        Bank</label>
                                                                    <div class="sf_columns input-icon">
                                                                        <select data-placeholder="-- Select --" class="span8" runat="server" tabindex="-1"
                                                                            id="Select2">
                                                                            <option value='0'>--Select--</option>
                                                                            <option value="1">Update</option>
                                                                            <option value="2">Not Update</option>
                                                                        </select>
                                                                    </div>
                                                                </div>
                                                            </div>
                                                        </div>



                                                        <div class="col-sm-12 text-center">
                                                            <button type="button" id="btnlistvoucher" onclick="return FilterListEvoucher();"
                                                                class="btn btn-info">
                                                                Search Member</button>
                                                            <button type="button" id="Button1" onclick="return reset();"
                                                                class="btn btn-danger">
                                                                Reset</button>

                                                        </div>

                                                        <div id="progressdiv" class="span6">
                                                        </div>


                                                    </div>
                                                </div>
                                            </div>
                                        </div>
                                    </div>
                                </div>
                            </div>
                            <!-- END EVOUCHER DETAILS -->
                        </div>
                        <!-- END FORM-->
                        <!-- EVOUCHER LIST  -->
                        <div class="inbox-sec">
                            <div class="row">

                                <div class="col-sm-12">
                                    <div class="inbox-lists">
                                        <div class="inbox-action mainheading">
                                            <div class="row">
                                                <div class="col-sm-6">

                                                    <h4>
                                                        <i class="icon-list-ol"></i>Member List
                                                    </h4>
                                                </div>
                                                <div class="col-sm-6">

                                                    <span class="tools"><a href="#" onclick="tableToExcel('example', 'Member' , 'Member List')" class="icon-download-alt element" data-original-title="Download" data-toggle="tooltip" data-placement="top"></a><a href="javascript:;" class="icon-print element" data-original-title="Print" onclick="callPrint();" data-toggle="tooltip" data-placement="top"></a><a href="javascript:;" class="icon-chevron-down"></a>
                                                        <!--<a href="javascript:;" class="icon-remove"></a>-->
                                                    </span>

                                                </div>
                                            </div>
                                        </div>

                                        <div class="mesages-lists">

                                            <div class="slimScrollDiv" style="position: relative; overflow: hidden; width: 100%;">


                                                <div class="rowa">
                                                    <div class="col-sm-12">
                                                        <div class="table-d">

                                                            <div class="table-responsive" id="printT">
                                                                <table class="table table-striped table-bordered table-advance table-hover" id="example">
                                                                    <thead>

                                                                        <tr style="background-color: #F0F0F0">
                                                                            <th>#</th>

                                                                            <th width="10%">
                                                                                <i class="icon-user"></i>Username
                                                                            </th>
                                                                            <th class="hidden-phone">
                                                                                <i class="icon-user-md"></i>Name
                                                                            </th>
                                                                            <th class="hidden-phone">
                                                                                <i class="icon-user-md"></i>Rank
                                                                            </th>
                                                                            <th class="hidden-phone">
                                                                                <i class="icon-calendar"></i>Registration Date
                                                                            </th>
                                                                            <th class="hidden-phone">
                                                                                <i class="icon-calendar"></i>Activation Date
                                                                            </th>
                                                                            <th width="10%">
                                                                                <i class="icon-user"></i>SponsorID
                                                                            </th>
                                                                            <th class="hidden-phone">
                                                                                <i class=" icon-phone"></i>Mobile
                                                                            </th>
                                                                            <th class="hidden-phone">
                                                                                <i class="icon-briefcase"></i>Package
                                                                            </th>

                                                                            <th class="hidden-phone">
                                                                                <i class=" icon-share-alt"></i>Email Id
                                                                            </th>
                                                                            <th>
                                                                                <i class=" icon-key"></i>Address
                                                                            </th>
                                                                            <th>
                                                                                <i class=" icon-key"></i>Password
                                                                            </th>
                                                                            <th>
                                                                                <i class=" icon-key"></i>E-Password
                                                                            </th>
                                                                            <th class="hidden-phone" width="5%">
                                                                                <i class="icon-money"></i>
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
                                            </div>
                                        </div>
                                    </div>
                                </div>
                            </div>
                            <!-- END EVOUCHER LIST -->
                            <!-- END PAGE CONTENT-->
                        </div>
                        <!-- END PAGE CONTAINER-->
                    </div>
                </div>
            </div>
        </div>
</asp:Content>

