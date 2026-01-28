<%@ Page Title="" Language="C#" MasterPageFile="~/BOA/AdminMaster.master" AutoEventWireup="true" CodeFile="Testimonial.aspx.cs" Inherits="BOA_Testimonial" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="Server">
    <script src="d_newdhr/js/jquery-2.1.3.js"></script>
    <script src="../assets/fancybox/source/jquery.fancybox.pack.js"></script>
    <script>
        var newstype = '0';

        //---------------- Get data-------------------//
        jQuery(document).ready(function () {

            getallAnn();
            $("#<%=btnupdate.ClientID%>").hide();
        });
        function getallAnn() {
            $.ajax({
                type: "POST",
                url: "getData.asmx/Gettestimonial",
                //Pass the "Count" parameter, via JSON object.
                data: "{annID:''}",
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                success: BuildTable,
                error: function (xhr, status, error) {
                    alert(xhr.statusText);
                }

            });
        }

        function BuildTable(msg) {
            var table = '';
            var jsonData = msg.d;
            for (var iCount = 0; iCount < jsonData.length; iCount++) {
                var row = '<tr>';

                row += '<td>' + (iCount + 1) + '</td>';
                row += '<td>' + jsonData[iCount].name + '</td>';
                row += '<td class="hidden-phone">' + jsonData[iCount].testimonialheading + '</td>';
                row += '<td>' + jsonData[iCount].Message + '</td>';
                row += '<td class="hidden-phone">' + jsonData[iCount].Date + '</td>';
                row += '<td><label class="badge badge-success" style="font-size: x-small;background-color: coral;margin-top: 9px;">' + jsonData[iCount].publishsta + '</label></td>';
                row += '<td ><label class="alert alert-success">' + jsonData[iCount].changestatustext + '</label></td>';
                //row += '<td class="hidden-phone"><code>' + jsonData[iCount].DisplaySide + '</code></td>';
                //row += '<td><a  class="" href="#!" onclick="return editAnnouncement(' + jsonData[iCount].msgID + ');" style="text-decoration:none;"> | <i class=" icon-remove-sign"></i><span class="hidden-phone"> edit</span> </a> </td>';
                row += '<td><a  class="" href="#!" onclick="return deleteAnnouncementnewsByID(' + jsonData[iCount].msgID + ');" style="text-decoration:none;">  <i class=" icon-remove-sign"></i><span class="hidden-phone"> Delete</span> </a> | <a href="#!" onclick="return deleteAnnouncement(' + jsonData[iCount].msgID + ');" style="text-decoration:none;"><i class="' + jsonData[iCount].StsIcon + '"></i><span class="hidden-phone"> ' + jsonData[iCount].ChangeStatus + '</span> </a> | <a  class="" href="#!" onclick="return editAnnouncement(' + jsonData[iCount].msgID + ');" style="text-decoration:none;"><i class=" icon-remove-sign"></i><span class="hidden-phone"> Edit</span> </a></td>';
               // row += '<td class="hidden-phone">  <a href="documents_images.aspx?data=' + jsonData[iCount].msgID + '"> Manage Image</a></td>';
                //row += '<td><img src="' + jsonData[iCount].images + '" /></td>';
                row += '</tr>';

                table += row;
            }
           // $("#<%=btnupdate.ClientID%>").hide();
            $('#repMsg').html(table);
            
        }

        //_________________ update_______________//

        function updatetestimonial()
        {
            var msgID = $("#<%=hfID.ClientID%>").val();
            var name=$("#<%=txtname.ClientID%>").val();
            var gender=$("#<%=ddlgender.ClientID%>").val();
            var testimonialheading=$("#<%=txthead.ClientID%>").val();
            var address=$("#<%=txtaddress.ClientID%>").val();
            var message = $("#<%=txtArea1.ClientID%>").val();
            var publish = $("#<%=ddl_publish.ClientID%>").val();
            

            $.ajax({
                type: "POST",
                url: "getData.asmx/updatetestimonialbyid",
                data: "{annID:'" + msgID + "',name:'" + name + "',gender:'" + gender + "',testimonialheading:'" + testimonialheading + "',address:'"+address+"',message:'"+message+"',publish:'"+publish+"'}",
                datatype: "json",
                contentType: "application/json; charset=utf-8",
                success: updateSucess,
                error: function () { alert("Error while update"); return false;}

            });
        }

        function updateSucess(msg) {
            var jsonData = msg.d;
            $('#errorDiv').html("Update successfully");
            $('#err').html("Update successfully");
            $('#errorDiv').removeClass().addClass('alert alert-danger');
            $('#err').removeClass().addClass('alert alert-danger');

            getallAnn();
            return false;
        }



        //_________________ Edit_______________//
        function editAnnouncement(msgID) {
            debugger;
            getAnnouncementByID(msgID);
            $("#<%=hfID.ClientID%>").val(msgID);

        }

        function getAnnouncementByID(msgID) {

            $.ajax({
                type: "POST",
                url: "getData.asmx/Gettestimonial",
                data: "{annID:'" + msgID + "'}",
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                success: getAnnouncementByIDSuccess,
                error: function (xhr, status, error) {
                    //alert(xhr.statusText);
                    alert(status);
                    return false;
                }

            });
        }
        function getAnnouncementByIDSuccess(msg) {

            var jsonData = msg.d;

            $("#<%=hfID.ClientID%>").val(jsonData[0].msgID);

          <%--  $("#<%=txtArea1.ClientID%>").val(jsonData[0].Message);
            var aa = document.getElementById("ctl00_ContentPlaceHolder1_txtArea1");
            aa.value = "ctl00_ContentPlaceHolder1_txtArea1";--%>

            $("#<%=txtname.ClientID%>").val(jsonData[0].name);

            $("#<%=txthead.ClientID%>").val(jsonData[0].testimonialheading);
            $("#<%=txtArea1.ClientID%>").val(jsonData[0].Message);
            $("#<%=txtaddress.ClientID%>").val(jsonData[0].address);

            $("#<%=ddlgender.ClientID%>").val(jsonData[0].gender);

            $("#<%=txtmobile.ClientID%>").val(jsonData[0].mobile);
            $("#<%=ddl_publish.ClientID%>").val(jsonData[0].publish)
            $("#<%=btnupdate.ClientID%>").show();
            $("#<%=btSubmit.ClientID%>").hide();

        }
        var msgID1 = 0;
        function deleteAnnouncement(msgID) {
            msgID1 = msgID;  
            deleteAnnouncementByID(msgID1);
            alert(msgID1);
        }
        function deleteAnnouncementByID(msgID1) {
            $.ajax({
                type: "POST",
                url: "getData.asmx/Deletetestimonial",
                data: "{AnID:" + msgID1 + "}",
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                success: deleteSucess,
                error: function (xhr, status, error) {
                    alert(xhr.statusText);
                    //alert(status);
                    return false;
                }

            });
        }

        function deleteAnnouncementnewsByID(msgID) {
            $.ajax({
                type: "POST",
                url: "getData.asmx/Deletetestimonial_new",
                data: "{AnID:" + msgID + "}",
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                success: deleteSucess2,
                error: function (xhr, status, error) {
                    alert(xhr.statusText);
                    //alert(status);
                    return false;
                }

            });
        }

        function deleteSucess2(msg) {
            var jsonData = msg.d;
            $('#errorDiv').html("Testimonial Deleted");
            $('#err').html("Testimonial Deleted");
            $('#errorDiv').removeClass().addClass('alert alert-danger');
            $('#err').removeClass().addClass('alert alert-danger');
            getallAnn();
            return false;
        }

        function deleteSucess(msg) {
            var jsonData = msg.d;
            $('#errorDiv').html("Status Changed successfully");
            $('#err').html("Status Changed successfully");
            $('#errorDiv').removeClass().addClass('alert alert-danger');
            $('#err').removeClass().addClass('alert alert-danger');

            getallAnn();
            return false;
        }
        //_______________________________________________//

        //----------VALIDATE FORM AND CALL ADD STUDENT FUNCTION------
        function insertAnnouncement() {
            debugger;
            var valid = true;
            var popupMessage = "";

            var Ann = $("#<%=txtArea1.ClientID%>").val();
            var Name = $("#<%=txtname.ClientID%>").val();

            var gender = $("#<%=ddlgender.ClientID%>").val();
            var mobile = $("#<%=txtmobile.ClientID%>").val();
            
            
            
            var address = $("#<%=txtaddress.ClientID%>").val();
            
            var heading = $("#<%=txthead.ClientID%>").val();

            if (Ann == "") {
                Ann = $("#<%=txtArea1.ClientID%>").val();
            }
            if (Name == "") {
                $('html, body').animate({ scrollTop: 0 }, '0.2');
                $('#errorDiv').show();
                $('#errorDiv').removeClass().addClass('alert alert-danger');
                $('#errorDiv').html("<button data-dismiss='alert' class='close'>×</button> <strong>Required ,</strong> Please Enter Name<br />");
                return false;
            }
            if (Ann == "") {
                $('html, body').animate({ scrollTop: 0 }, '0.2');
                $('#errorDiv').show();
                $('#errorDiv').removeClass().addClass('alert alert-danger');
                $('#errorDiv').html("<button data-dismiss='alert' class='close'>×</button> <strong>Required ,</strong> Please Enter Testimonials<br />");
                return false;
            }
            if (gender == "NULL") {
                $('html, body').animate({ scrollTop: 0 }, '0.2');
                $('#errorDiv').show();
                $('#errorDiv').removeClass().addClass('alert alert-danger');
                $('#errorDiv').html("<button data-dismiss='alert' class='close'>×</button> <strong>Required ,</strong> Please Select  Gender <br />");
                return false;
            }
            if (address == "") {
                $('html, body').animate({ scrollTop: 0 }, '0.2');
                $('#errorDiv').show();
                $('#errorDiv').removeClass().addClass('alert alert-danger');
                $('#errorDiv').html("<button data-dismiss='alert' class='close'>×</button> <strong>Required ,</strong> Please Enter Address<br />");
                return false;
            }
            if (heading == "") {
                $('html, body').animate({ scrollTop: 0 }, '0.2');
                $('#errorDiv').show();
                $('#errorDiv').removeClass().addClass('alert alert-danger');
                $('#errorDiv').html("<button data-dismiss='alert' class='close'>×</button> <strong>Required ,</strong> Please Enter Testimonial Heading <br />");
                return false;
            }

            //if (valid == false) {
            //    $('#errorDiv').html(popupMessage);
            //    $('#err').html(popupMessage);

            //    $('#errorDiv').removeClass().addClass('alert alert-danger');
            //    $('#err').removeClass().addClass('alert alert-danger');
            //    //alert();
            //    return false;
            //}

            if (AddAnnouncement()) {
                return true;
            }
            else {
                return false;
            }
            return true;
        }

        //----------INSERT UPDATE ANNOUNCEMENT----------------
        function AddAnnouncement() {
            debugger;

            $("#btSubmit").attr("disabled", "disabled");
            var AnnText = $("#<%=txtArea1.ClientID%>").val();
            var name = $("#<%=txtname.ClientID%>").val();

            var gender = $("#<%=ddlgender.ClientID%>").val();
            var mobile = $("#<%=txtmobile.ClientID%>").val();
            var companyname = $("#<%=txtcompanyname.ClientID%>").val();
            var designation = $("#<%=txtdesignation.ClientID%>").val();
            var videourl = $("#<%=txturl.ClientID%>").val();
            var address = $("#<%=txtaddress.ClientID%>").val();
            var country = $("#<%=txtcountry.ClientID%>").val();
            var state = $("#<%=txtstate.ClientID%>").val();
            var city = $("#<%=txtcity.ClientID%>").val();
            var pin = $("#<%=txtpin.ClientID%>").val();
            var heading = $("#<%=txthead.ClientID%>").val();

            $.ajax({
                type: "POST",
                contentType: "application/json; charset=utf-8",
                url: "getData.asmx/AddAnnouncement1",
                data: "{ AnID: 0,name: '" + name + "' ,gender: '" + gender + "' ,mobile: '" + mobile + "' ,companyname: '" + companyname + "' ,designation: '" + designation + "' ,videourl: '" + videourl + "' , address: '" + address + "',country: '" + country + "' ,state: '" + state + "' ,city: '" + city + "' ,pin: '" + pin + "',AnnText: '" + AnnText + "' , view:'" + newstype + "',heading: '" + heading + "' }",
                dataType: "json",
                success: AnnSuccess,
                failure: AnnFailed
            });
            function AnnSuccess(insertResult) {
                var AnnID = insertResult.d;
                if (AnnID != "") {
                    $('#errorDiv').html("Testimonial Added Successfully");
                    $('#err').html("Testimonial Added Successfully");
                    $('#errorDiv').removeClass().addClass('alert alert-success');
                    $('#err').removeClass().addClass('alert alert-success');
                    getallAnn();
                }
                else {
                    $('#errorDiv').html("There is some error so we are reloading this page and please try again.");
                    $("#btSubmit").removeAttr("disabled");
                    $('#errorDiv').removeClass().addClass('alert alert-danger');
                    $('#err').removeClass().addClass('alert alert-danger');
                    window.location.reload();
                }
                return true;
            }
            function AnnFailed(result) {
                //popup("Error : " + result);
                $('#errorDiv').html(result);
                $('#err').html(result);

                $('#errorDiv').removeClass().addClass('alert alert-danger');
                $('#err').removeClass().addClass('alert alert-danger');
                $("#btSubmit").removeAttr("disabled");
                return false;
            }
        }

        //______ End__________/
    </script>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="Server">

    <div class="main-content">
         <div class="breadcrumbs">
    <ul>
      <li><a href="Default.aspx" title="">Dashboard</a></li>
        <li><a href="#" title="">Masters</a></li>
      <li><a href="#" title="">Manage Testimonials</a></li>
    </ul>
  </div>
        <div class="heading-sec">
            <div class="row">
                <div class="col-md-4 column">
                    <div class="heading-profile">
                        <h2>Testimonial</h2>
                        <span>Let your customer know it.</span>
                    </div>
                </div>
                <div class="col-md-8 column hidden">
                    <div class="top-bar-chart">
                        <div class="quick-report">
                            <div class="quick-report-infos">
                                <p>Total Business</p>
                                <h3><%= Session["A_CurrencySymbol"]%><asp:Label ID="lblTotalAmount" runat="server" Text="XXXXX"></asp:Label></h3>
                            </div>
                            <span class="bar2">5,7,4,6,9,10,13,6,5,4,7,6,5,3</span>
                        </div>
                        <div class="quick-report">
                            <div class="quick-report-infos">
                                <p>Amount Distributed</p>
                                <h3><%= Session["A_CurrencySymbol"]%><asp:Label ID="lblAmountDistributed" runat="server" Text="XXXXX"></asp:Label></h3>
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

            <div class="row">
		<div class="col-md-12">
			<div class="inbox-sec">
				<div class="row">

					<div class="col-sm-12">
						<div class="inbox-lists">
                     <div class="inbox-action mainheading">
                        <h4><i class="fa fa-edit"></i> Testimonial</h4></div>

                              <%--New Show Option Start --%>

                            	<div class="mesages-lists">
								<div id="searchDir" class="stepsForm sf-theme-red">

                 <div class="widget-body form form-d-text">
                     <div id="errorDiv"></div>
                 <div class="div-dh-full-radio hidden">

                              
                                <div class=" center">
                                        <div class=" stepsForm sf-theme-red button-d-radio">
                                                <div id="Div1" class="sf-radio">
                                                     <label>
                                                        <input onclick="NewsTypFuncation('0');" runat="server" id="Radio_Announcment" type="radio" name="optionsRadios1" value="0" checked="" />
                                                     <span></span> On Dashboard
                                                     </label>
                                                </div>

                                                <div id="Div2" class="sf-radio">
                                                    <label>
                                                    <input onclick="NewsTypFuncation('1');" runat="server" id="Radio_News" type="radio" name="optionsRadios1" value="1" />
                                                <span></span> On Visitor Page
                                                        </label>
                                                </div>

                                                <div id="Div3" class="sf-radio">
                                                    <label>
                                                        <input onclick="NewsTypFuncation('2');" runat="server" id="Radio_Both" type="radio" name="optionsRadios1" value="2" />
                                                <span></span> Both
                                                         </label>
                                                        </div>
                                        </div>
                                </div>
                 </div>

                                    <div id="div_border_name" class="col-sm-6" >  <!--Border Color-->
                                       <label >Name <span class="text-error"></span></label>
                                     <div class="sf_columns"  > <!--Icon put within Textbox-->
                                            <asp:TextBox ID="txtname" CssClass="span8 tooltips"  runat="server" data-placement="right" onkeyup="nameValidate();"  data-original-title="Enter Name" ></asp:TextBox>
                                            <span id="span_id_name" data-original-title="please write a valid Company Name"></span>  <!--Tooltip-->
                                           <i id="icon_id_name" ></i>
										   <!--Icon-->
                                       </div>
                                    </div>

                                                         <div id="div1_mo" class="col-sm-6">
                                        <!--Border Color-->
                                        <label class="control-label">
                                           Mobile No.</label>
                                        <div class="sf_columns">
                                            <!--Icon put within Textbox-->
                                            <%--<asp:TextBox ID="txtmobilecode" CssClass="mobile-phone91" Text="+63 "   runat="server"></asp:TextBox>--%>
                                             <asp:TextBox ID="txtmobilecode"  CssClass="mobile-phone91"  runat="server" Enabled="false"  data-placement="right" data-original-title="Mobile Country Code"></asp:TextBox>
                                            <asp:TextBox ID="txtmobile" MaxLength="10" onkeyup="moValidate();" CssClass="mobile-phone10"
                                            runat="server" data-placement="right" data-original-title="Enter Mobile No"></asp:TextBox>
                                            <span id="span1_mo" data-original-title="please write a valid Mobile No."></span>
                                                <!--Tooltip-->
                                                <i id="i1_mo"></i>
                                                <!--Icon-->
                                        </div>
                                    </div>


                                     <div class="col-sm-6">
                                        <label class="control-label">
                                            Select Gender</label>
                                        <div class="controls">
                                            <asp:DropDownList ID="ddlgender" runat="server" CssClass="span8 tooltips" data-placement="right" data-original-title="Select Gender">
                                                <asp:ListItem Value="NULL">-- Select Gender --</asp:ListItem>
                                                <asp:ListItem Value="male">Male</asp:ListItem>
                                                <asp:ListItem Value="female">Female</asp:ListItem>
                                                <asp:ListItem Value="other">Other</asp:ListItem>
                                            </asp:DropDownList>
                                        </div>
                                    </div>







                                                 <div id="div_border_heading" class="col-sm-6" >  <!--Border Color-->
                                       <label >Testimonial Heading<span class="text-error"></span></label>
                                     <div class="sf_columns"  > <!--Icon put within Textbox-->
                                            <asp:TextBox ID="txthead" CssClass="span8 tooltips"  runat="server" data-placement="right" onkeyup="nameValidate();"  data-original-title="Enter Name" ></asp:TextBox>
                                            <span id="span_id_heading" data-original-title="please write a valid Company Name"></span>  <!--Tooltip-->
                                           <i id="icon_id_heading" ></i>
										   <!--Icon-->
                                       </div>
                                    </div>




                                    <div id="div_border_fname" class="col-sm-6 hidden" >  <!--Border Color-->
                                       <label >CompanyName <span class="text-error"></span></label>
                                     <div class="sf_columns"  > <!--Icon put within Textbox-->
                                            <asp:TextBox ID="txtcompanyname" CssClass="span8 tooltips"  runat="server" data-placement="right"   data-original-title="Enter Company Name"  ></asp:TextBox>
                                            <span id="span_id_fname" data-original-title="please write a valid Company Name">  <!--Tooltip-->
                                           <i id="icon_id_fname" ></i>
										   <!--Icon-->
                                       </div>
                                    </div>
                                    <div id="div_border_designation" class="col-sm-6 hidden" >  <!--Border Color-->
                                       <label >Designation<span class="text-error"></span></label>
                                     <div class="sf_columns"  > <!--Icon put within Textbox-->
                                            <asp:TextBox ID="txtdesignation" CssClass="span8 tooltips"  runat="server" data-placement="right"  data-original-title="Enter Designation"  ></asp:TextBox>
                                            <span id="span_id_designation"  <!--Tooltip-->
                                           <i id="icon_id_designation" ></i>
										   <!--Icon-->
                                       </div>
                                    </div>
                                    <div id="div_border_url" class="col-sm-6  hidden" >  <!--Border Color-->
                                       <label >Insert Video Url<span class="text-error"></span></label>
                                     <div class="sf_columns"  > <!--Icon put within Textbox-->
                                            <asp:TextBox ID="txturl" CssClass="span8 tooltips"  runat="server" data-placement="right"  data-original-title="Enter url"  ></asp:TextBox>
                                            <span id="span_id_url"  <!--Tooltip-->
                                           <i id="icon_id_url" ></i>
										   <!--Icon-->
                                       </div>
                                    </div>

                                      <div id="div_country" class="col-sm-6  hidden" >  <!--Border Color-->
                                       <label >Country <span class="text-error"></span></label>
                                     <div class="sf_columns"  > <!--Icon put within Textbox-->
                                            <asp:TextBox ID="txtcountry" CssClass="span8 tooltips"  runat="server" data-placement="right" onkeyup="CountryValidate();"  data-original-title="Please enter Country"  ></asp:TextBox>
                                            <span id="span_id_country" data-original-title="please write a valid country">  <!--Tooltip-->
                                           <i id="i1_country" ></i>
										   <!--Icon-->
                                       </div>
                                    </div>

                                      <div id="div_state" class="col-sm-6  hidden" >  <!--Border Color-->
                                       <label >State <span class="text-error"></span></label>
                                     <div class="sf_columns"  > <!--Icon put within Textbox-->
                                            <asp:TextBox ID="txtstate" CssClass="span8 tooltips"  runat="server" data-placement="right" onkeyup="StateValidate();"  data-original-title="Please enter State"  ></asp:TextBox>
                                            <span id="span_id_state" data-original-title="please write a valid Last Name">  <!--Tooltip-->
                                           <i id="i4_state" ></i>
										   <!--Icon-->
                                       </div>
                                    </div>

                                      <div id="div_city" class="col-sm-6 hidden" >  <!--Border Color-->
                                       <label >City <span class="text-error"></span></label>
                                     <div class="sf_columns"  > <!--Icon put within Textbox-->
                                            <asp:TextBox ID="txtcity" CssClass="span8 tooltips"  runat="server" data-placement="right" onkeyup="CityValidate();"  data-original-title="Please enter City"  ></asp:TextBox>
                                            <span id="span_id_city" >  <!--Tooltip-->
                                           <i id="i3_city" ></i>
										   <!--Icon-->
                                       </div>
                                    </div>

                                     <div id="div1_pin" class="col-sm-6  hidden" >  <!--Border Color-->
                                       <label class="control-label">Pin Code <span class="text-error"></span></label>
                                     <div   class="sf_columns"  > <!--Icon put within Textbox-->
                                             <asp:TextBox ID="txtpin" data-mask="999999" onkeyup="PinValidate();" CssClass="span8   tooltips" runat="server" data-placement="right" data-original-title="Please enter Pincode"  ></asp:TextBox>
                                               <span id="span1_pin">  <!--Tooltip-->
                                           <i id="i1_pin" ></i>  <!--Icon-->
                                       </div>
                                    </div>

                                     <div id="div_border_document" class="col-sm-6" style="display:none">
                                        <!--Border Color-->
                                        <label class="control-label">
                                           Select Documents</label>
                                            <asp:Image ID="document_image" AlternateText="No Image Found"  Width="200px" Height="100px"  runat="server" />

                                        <li><a   role="button"  data-toggle="modal"  href="#myModal4"   ><i class="icon-paper-clip"></i> Select Documents</a></li>
                                    </div>

                                   <div id="div_border_lname" class="col-sm-6 hidden">
                                        <!--Border Color-->
                                        <label style="width:100%;">
                                            Select Image</label>
                                            <asp:Image ID="profile_long_Image" AlternateText="No Image Found"  style="height: 50px;width: 84px;border-width:0px;"  runat="server" />
                                           <li style="width:100%;float:left;list-style: none;height: 39px;line-height: 30px;">
                                                <a role="button"  data-toggle="modal"  href="#myModal3"   ><i class="icon-paper-clip"></i> Select Image</a>
                                           </li>
                                    </div>

                                    <div id="div1_address" class="col-sm-6" >  <!--Border Color-->
                                       <label > Address <span class="text-error"></span></label>
                                     <div class="sf_columns"  > <!--Icon put within Textbox-->
                                            <asp:TextBox ID="txtaddress" CssClass="span8 tooltips"  runat="server"
                                             data-placement="right" onkeyup="AddressValidate();"
                                             data-original-title="Enter Address" TextMode="MultiLine"  ></asp:TextBox>
                                            <span id="span1_address" data-original-title="please write a valid address">  <!--Tooltip-->
                                           <i id="i1_address" ></i>
										   <!--Icon-->
                                       </div>
                                    </div>



                                    <div class="col-sm-6">
                              <label class="control-label"> Testimonials</label>
                              <div class="controls">
                                 <textarea class="form-control" rows="2" id="txtArea1" runat="server"></textarea>
                              </div>
                           </div>
                                         <div class="col-sm-6" ">
                                        <label class="control-label">
                                            Publish Status</label>
                                        <div class="controls">
                                            <asp:DropDownList ID="ddl_publish" runat="server" CssClass="span8 tooltips" data-placement="right" data-original-title="Select status">
                                                <asp:ListItem Value="NULL">-- Select  --</asp:ListItem>
                                                <asp:ListItem Value="0">Not Publish</asp:ListItem>
                                                <asp:ListItem Value="1">Publish</asp:ListItem>
                                            </asp:DropDownList>
                                        </div>
                                    </div>
   

                            <div class="widget-body form">
                  
                                <div class="span12"></div>

                                  <div id="myModal3" class="modal fade" tabindex="-1" role="dialog" aria-labelledby="myModalLabel2" aria-hidden="true">
                            <div class="modal-dialog">
                        <div class="modal-content">
                                <div class="modal-header">
                           <button type="button" class="close" data-dismiss="modal" aria-hidden="true">
                               ×</button>
                           <h4 id="H1">
                               Change Image</h4>
                       </div>
                       <div class="modal-body">
                       <div id="ErrorDiv_Popup2"></div>

                                <div class="form-horizontal">

                                    <div id="div1_repassword2" class="col-sm-6" >  <!--Border Color-->
                                       <label class="control-label">Select Image </label>
                                     <div   class="sf_columns">
                                         <asp:FileUpload ID="FileUpload1" runat="server" />
                                         <span id="span1_repassword2" data-original-title="please write a valid Re-Password">  <!--Tooltip-->
                                        <i id="i1_repassword2" ></i>  <!--Icon-->
                                           </span>
                                       </div>
                                    </div>
                                    </div>
                       </div>

                       <div class="modal-footer">
                       <asp:Label ID="lblMessage" runat="server" ForeColor="Red"
                        EnableViewState="False"></asp:Label>

                           <asp:Button ID="button1" runat="server" Text="submit" class="btn btn-success" onclick="button1_Click" />

                               <button class="btn btn-danger" data-dismiss="modal" runat="server" type="button"  id="Button4" ><i class="icon-ban-circle icon-white"></i> Cancel</button>
                       </div>
                            </div>
                                </div>
                   </div>

                                  <div id="myModal4" class="modal fade" tabindex="-1" role="dialog" aria-labelledby="myModalLabel2" aria-hidden="true">

                                     <div class="modal-dialog">
                        <div class="modal-content">
                               <div class="modal-header">
                           <button type="button" class="close" data-dismiss="modal" aria-hidden="true">
                               ×</button>
                           <h4 id="H1">
                               Change Image</h4>
                       </div>
                       <div class="modal-body">
                       <div id="ErrorDiv_Popup3">
                       </div>

                                <div class="form-horizontal">

                                    <div id="div1_repassword3" class="col-sm-4" >  <!--Border Color-->
                                       <label class="control-label">Select documents </label>
                                     <div   class="sf_columns">
                                         <asp:FileUpload ID="FileUpload2" runat="server" />
                                         <span id="span1_repassword3" >  <!--Tooltip-->
                                        <i id="i1_repassword3" ></i>  <!--Icon-->
                                           </span>
                                       </div>
                                    </div>
                                    </div>
                       </div>

                       <div class="modal-footer">
                       <asp:Label ID="Label1" runat="server" ForeColor="Red"
                        EnableViewState="False"></asp:Label>

                           <asp:Button ID="button2" runat="server" Text="submit" class="btn btn-success" OnClick="button2_Click" />

                               <button class="btn btn-danger" data-dismiss="modal" runat="server" type="button"  id="Button3" ><i class="icon-ban-circle icon-white"></i> Cancel</button>
                       </div>
                            </div>
                                         </div>
                   </div>

                                <div class="text-center textbuttondiv col-sm-12">
                                    <button type="button" id="btSubmit" runat="server" class="btn btn-warning" onclick="return insertAnnouncement();">
                                        <i class="icon-plus icon-white"></i>Submit</button>

                                     <button type="button" id="btnupdate" runat="server" class="btn btn-success" onclick="return updatetestimonial()">
                                        <i class="icon-edit icon-white"></i>Update</button>

                                    <button type="reset" class="btn btn-info" onclick="Reset();"><i class="icon-ban-circle icon-white"></i> Reset</button>
                                </div>
                                <%--<div class="text-center textbuttondiv col-sm-12">
                                    <div id="err"></div>
                                </div>--%>
                            </div>

                     </div>
                        </div>
                                    </div>
                            </div><!-- Inbox lists -->
					</div>
				</div>
			</div>
		</div>
	</div>

                   <div class="row">
		<div class="col-md-12">
			<div class="inbox-sec">
				<div class="row">

					<div class="col-sm-12">
						<div class="inbox-lists">
                             <div class="inbox-action mainheading">
                                <h4><i class="fa fa-list"></i> Testimonial List</h4>
                            </div>
                            <div class="mesages-lists">

							<div class="slimScrollDiv" style="position: relative; overflow: hidden; width: 100%;">
                                <ul class="message-list message-list2" style="overflow: hidden; width: 100%;">

                            <div class="row">
                            <div class="col-sm-12">
                            <div class="table-d">
                            <div class="table-responsive">

                                <table class="table table-striped table-bordered dataTable no-footer">
                                    <thead>
                                    <tr>
                                        <th width="5%">#</th>
                                        <th width="15%">Name</th> 
                                        <th width="15%">Testimonial Heading</th>
                                        <th width="15%">Testimonial</th>
                                        <th width="15%" class="hidden-phone">Date</th>
                                        <th width="5%" class="hidden-phone">Publish</th>
                                         <th width="10%" class="hidden-phone" >Status</th>
                                        <th width="20" >Update Status</th>
                                         <%--<th width="20%" class="hidden-phone" >Document Images</th>--%>
                                    </tr>
                                    </thead>
                                    <tbody id="repMsg">
                                    </tbody>
                                </table>

            <!-- END ANNOUNCEMENT CONTENT -->
             <asp:HiddenField ID="hfID" runat="server" />
            <!-- END PAGE CONTENT-->

         <!-- END PAGE CONTAINER-->
      </div>
     </div><!-- Inbox lists -->
					</div>
				</div>	</div>
				</div>
			</div>
		</div>
	</div></div>
				</div>
			</div>
		</div>
	</div>
    </div>
             <div id="myModal2" class="modal fade" tabindex="-1" role="dialog" aria-labelledby="myModalLabel2"
                    aria-hidden="true">
                    <div class="modal-dialog">
                        <div class="modal-content">
                    <div class="modal-header">
                        <button type="button" class="close" data-dismiss="modal" aria-hidden="true">
                            ×</button>
                        <h4 id="myModalLabel2">
                            Delete Testimonials</h4>
                        
                    </div>
                    <div class="modal-body">
                        <h5>
                            Are you sure you want to delete this testimonial.</h5>
                    </div>
                    <div class="modal-footer">
                        <button data-dismiss="modal" class="btn sky-skin" onclick="deleteAnnouncementByID();">
                            Yes</button>
                        <button type="button" class="btn btn-danger" data-dismiss="modal" aria-hidden="true">
                            NO</button>
                    </div>
                            </div>
                        </div>
                </div>

</span></span></span></span></span></span></span></span>

</asp:Content>