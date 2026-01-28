<%@ Page Title="" Language="C#" MasterPageFile="~/BOA/AdminMaster.master" AutoEventWireup="true" EnableViewState="true" CodeFile="CompanyMailSettings.aspx.cs" Inherits="BOA_CompanyMailSettings" %>

<%@ Register Assembly="AjaxControlToolkit" Namespace="AjaxControlToolkit" TagPrefix="ajax" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="Server">
    <link rel="stylesheet" type="text/css" href="../assets/uniform/css/uniform.default.css" />
    <link rel="stylesheet" type="text/css" href="../assets/bootstrap-wysihtml5/bootstrap-wysihtml5.css" />
    <link rel="stylesheet" href="../assets/data-tables/DT_bootstrap.css" />
    <script type="text/javascript" src="../assets/bootstrap-wysihtml5/wysihtml5-0.3.0.js"></script>
    <script type="text/javascript" src="../assets/bootstrap-wysihtml5/bootstrap-wysihtml5.js"></script>

    <script src="../assets/fancybox/source/jquery.fancybox.pack.js"></script>
    <script>

        //---------------- Get Mail data-------------------//
        $(document).ready(function () {

            $.ajax({
                type: "POST",
                contentType: "application/json; charset=utf-8",
                url: "getdata.asmx/GetCompanyMailSettings",
                data: "{comsid:''}",
                dataType: "json",
                success: function (r) {


                    var ddlcaption = $("[id*=ddlcaption]");
                    ddlcaption.empty().append('<option selected="selected" value="0">Please select</option>');
                    $.each(r.d, function () {
                        ddlcaption.append($("<option></option>").val(this['comsid']).html(this['caption']));
                    });

                },
                error: function (Result) {
                    alert("Error");
                }

            });
            // link_changeMailPreview1();
        });
        function getCompanyMailSettings(comsid) {
            debugger;
            $.ajax({
                type: "POST",
                contentType: "application/json; charset=utf-8",
                url: "getdata.asmx/GetCompanyMailSettingsDetails",
                data: "{comsid:'" + comsid + "'}",
                dataType: "json",
                success: bindcaptiondata,
                error: function (Result) {
                    alert("Error");
                }

            });
        }

        function bindcaptiondata(msg) {

            var jsonData = msg.d;
            $("#<%=txtsubject.ClientID%>").val(jsonData[0].Subject);

            // $("#<%=txtbodymessage.ClientID%>").val(jsonData[0].Body_Message);
            $("#<%=txthostemail.ClientID%>").val(jsonData[0].sender_SMTP);
            $("#<%=txtsendemail.ClientID%>").val(jsonData[0].senderemailid);
            $("#<%=txtsendpass1.ClientID%>").val(jsonData[0].senderpassword);
             $("#<%=txtbodymessage.ClientID%>").val(jsonData[0].Body_Message);
            $("#<%=txtheadermessage.ClientID%>").val(jsonData[0].Header_message);
            $("#<%=txtbodymessage.ClientID%>").data("wysihtml5").editor.getValue();// to get the value
            $("#<%=txtbodymessage.ClientID%>").data("wysihtml5").editor.setValue(jsonData[0].Body_Message);// to set the value

            link_changeMailPreview1();


        <%--   $("#<%=txtmsg.ClientID%>").val(jsonData[0].Body_Message);
            $("#<%=txtmsg1.ClientID%>").val(jsonData[0].Body_Message);
            $("#<%=txtmsg2.ClientID%>").val(jsonData[0].Body_Message);
            $("#<%=txtmsg3.ClientID%>").val(jsonData[0].Body_Message);
            $("#<%=txtmsg4.ClientID%>").val(jsonData[0].Body_Message);--%>
        }

        //--------------END Get Mail Data------------------//
        var valid = true;
        var AnnText = "";
        var comsid = "0";
        var senderemailid = "";
        var senderpassword = "";
        var sender_SMTP = "";
        var subject = "";
        var Header_message = "";

        function insertAnnouncement() {
            debugger;
            var valid = true;
            AnnText = $("#<%=txtbodymessage.ClientID%>").val();
            id = document.getElementById("ddlcaption");
            comsid = id.options[id.selectedIndex].value;
            senderemailid = $("#<%=txtsendemail.ClientID%>").val();
            senderpassword = $("#<%=txtsendpass1.ClientID%>").val();
            sender_SMTP = $("#<%=txthostemail.ClientID%>").val();
            subject = $("#<%=txtsubject.ClientID%>").val();
            Header_message = $("#<%=txtheadermessage.ClientID%>").val();
            if (senderemailid == "") {
                popupMessage += '<%=  MSG.Show("Blank_Announcement") %>';
              valid = false;
          }
          if (senderpassword == "") {
              popupMessage += '<%=  MSG.Show("Blank_Announcement") %>';
                valid = false;
            }
            if (sender_SMTP == "") {
                popupMessage += '<%=  MSG.Show("Blank_Announcement") %>';
                valid = false;
            }
            if (AnnText == "") {
                popupMessage += '<%=  MSG.Show("Blank_Announcement") %>';
                    valid = false;
                }
           <%-- if (subject == "") {
                popupMessage += '<%=  MSG.Show("Blank_Announcement") %>';
                 valid = false;
             }--%>
            if (valid == false) {
                alert(popupMessage);
                return false;
            }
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
            $.ajax({
                type: "POST",
                contentType: "application/json; charset=utf-8",
                url: "getData.asmx/UpdateCompanyMailSetting",
                data: "{ Comsid:" + comsid + ",SenderMail:'" + senderemailid + "',SenderPassword:'" + senderpassword + "',SenderMailSMPT:'" + sender_SMTP + "',BodyMessage:'" + AnnText + "',subject:'" + subject + "',Headermessage:'" + Header_message + "', QueryType:'Update'}",
                dataType: "json",
                success: AnnSuccess,
                failure: AnnFailed
            });
            function AnnSuccess(insertResult) {

                var AnnID = insertResult.d;
                if (AnnID != "") {
                    alert("Setting Update Successfully");
                }
                else {
                    popup("There is some error so we are reloading this page and please try again.");
                    $("#btSubmit").removeAttr("disabled");
                    window.location.reload();
                }
                return true;
            }
            function AnnFailed(result) {

                popup("Error : " + result);
                $("#btSubmit").removeAttr("disabled");
                return false;
            }
        }

        //______ End__________//
        function link_changeMailPreview1() {
            id = document.getElementById("ddlcaption");
            comsid = id.options[id.selectedIndex].value;

            href = '<a target="_blank"    href="CompanyMailformat.aspx?id=' + comsid + '" class="btn btn-link">Mail Preview</a>';


            document.getElementById("link_changeMailPreview").innerHTML = href;

        }
    </script>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="Server">
    <asp:ScriptManager ID="sc1" runat="server"></asp:ScriptManager>
    <div class="main-content">
        <div class="breadcrumbs">
            <ul>
                <li><a href="Default.aspx" title="">Dashboard</a></li>
                <li><a href="#" title="">Settings</a></li>
                <li><a href="#" title="">Mail Settings</a></li>
            </ul>
        </div>
        <div class="heading-sec">
            <div class="row">
                <div class="col-md-4 column">
                    <div class="heading-profile">
                        <h2>Manage Settings</h2>
                        <span>Manage your mail settings</span>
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


        <!-- Panel Content -->

        <div class="panel-content ng-scope">
            <div id="row">
    


            <!-- END PAGE HEADER-->
            <div id="errorDiv">
            </div>
            <div id="errorT" runat="server" visible="false">
                <button data-dismiss="alert" class="close">
                    ×</button>
                <asp:Label ID="lblshow" runat="server"></asp:Label>
            </div>
            <!-- Deposit In Account CONTENT -->

            <!-- END Deposit In Account CONTENT -->
            <div class="col-md-12">
                <div class="inbox-lists">
                    <div class="inbox-action mainheading">
                        <div class="inbox-action mainheading">
                            <h4>
                                <i class="icon-briefcase">  </i>Selected Caption:</h4>
                            <span class="tools"><a href="javascript:;" id="A1s" class="icon-chevron-down"></a>
                            </span>
                        </div>
                        <div class="form-group" style="text-align: center; padding-top: 5px;">

                            <select id="ddlcaption" onchange="getCompanyMailSettings(this.value)" class="form-control" placeholder="--Please Select Caption--"></select>

                        </div>
                    </div>
                </div>
            </div>
            <div class="col-md-12">
                <div class="inbox-lists">
                    <div class="inbox-action mainheading">
                        <div class="inbox-action mainheading">
                            <h4>
                                <i class="icon-briefcase">  </i>Company Credentials Mail Settings:</h4>
                            <span class="tools"><a href="javascript:;" id="A1" class="icon-chevron-down"></a>
                            </span>
                        </div>
                        <div id="div3" class="widget-body">
                            <div class="form-horizontal">
                                <div class="col-md-6">
                                    <div class="control-group">
                                        <label class="control-label">
                                            Sender Email Id</label>
                                        <div class="controls">
                                            <asp:TextBox ID="txtsendemail" CssClass="form-control"
                                                runat="server" data-placement="right" data-original-title="Enter Sender Email"></asp:TextBox>
                                        </div>
                                    </div>

                                    <div class="control-group">
                                        <label class="control-label">
                                            Sender SMTP</label>
                                        <div class="controls">
                                            <asp:TextBox ID="txthostemail" CssClass="form-control"
                                                runat="server" data-placement="right" data-original-title="Enter Host Email."></asp:TextBox>
                                        </div>
                                    </div>
                                </div>
                                <div class="col-md-6">


                                    <div class="control-group">
                                        <label class="control-label">
                                            Sender Password</label>
                                        <div class="controls">
                                            <asp:TextBox ID="txtsendpass1" CssClass="form-control"
                                                runat="server" data-placement="right" data-original-title="Enter Sender Password"></asp:TextBox>
                                        </div>
                                    </div>
                                </div>
                                <br clear="all">
                            </div>
                        </div>
                    </div>
                </div>
            </div>



            <div class="col-md-12">
                <div class="inbox-lists">
                    <div class="inbox-action mainheading">
                        <div class="inbox-action mainheading">
                            <h4>
                                <i class="icon-globe">  </i>Caption Send Mail:</h4>
                            <span class="tools"><a href="javascript:;" id="A2" class="icon-chevron-down"></a>
                            </span>
                        </div>
                        <div id="div_LoginDetails" class="widget-body">
                            <div class="form-horizontal">
                                <div class="col-md-6">

                                    <div class="control-group">
                                        <label class="control-label">
                                            Subject</label>
                                        <div class="controls">
                                            <asp:TextBox ID="txtsubject" CssClass="form-control"
                                                runat="server" data-placement="right" data-original-title="Enter Subject."></asp:TextBox>
                                        </div>
                                    </div>

                                    <div class="control-group">
                                        <label class="control-label">
                                            Header Message</label>
                                        <div class="controls">
                                            <asp:TextBox ID="txtheadermessage" CssClass="form-control" TextMode="MultiLine"
                                                runat="server" data-placement="right" data-original-title="Enter Header Message."></asp:TextBox>
                                        </div>
                                    </div>

                                </div>

                                <div class="col-md-6">



                                    <a role="button" id="link_changeMailPreview">Mail Preview</a>

<img src="../image/Logo.jpg" />
                                </div>
                                <br clear="all">
                            </div>

                            <div class="widget-body form">
                                <!-- BEGIN FORM-->
                                <%--<form  class="form-horizontal">--%>
                                <div class="control-group">
                                    <label class="control-label">Editor</label>
                                    <div class="controls">
                                        <asp:TextBox TextMode="MultiLine" class="form-control wysihtml5" Rows="12" ID="txtbodymessage" runat="server"></asp:TextBox>
                                    </div>
                                </div>

                            </div>
                            <%--</form>--%>
                            <!-- END FORM-->
                        </div>

                        <div class="control-group" style="text-align: center;">
                            <label class="control-label">
                            </label>
                            <div class="form-actions">
                                <button type="button" id="btSubmit" runat="server" class="btn btn-warning" onclick="return insertAnnouncement();">
                                    <i class="icon-plus icon-white"></i>
                                    Submit</button>
                                <button type="reset" class="btn btn-info" onclick="Reset();"><i class="icon-ban-circle icon-white"></i>Reset</button>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </div>



    </div>
    <!-- END PAGE CONTAINER-->
        </div>
    
    <script type="text/javascript" src="../assets/uniform/jquery.uniform.min.js"></script>
</asp:Content>

