<%@ Page Title="" Language="C#" MasterPageFile="~/BOA/AdminMaster.master" AutoEventWireup="true" CodeFile="ComposeMail.aspx.cs" Inherits="BOA_ComposeMails" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="Server">
    <script src="d_newdhr/js/jquery-2.1.3.js"></script>
    <script>

        //______________________________ Document Ready ___________________________
        var Regno = 0;
        $(document).ready(function () {
            Regno = 0;


        });

        //______________________________ Administrator || Member radio Button Click ______________________
        var QueryType = "None";
        function Administrator() {
            QueryType = "Administrator";
            $('#tags_1_tagsinput').hide();
            $('#Admini_to').show();
            $('#Admini_to').removeClass('hidden');
            $('#memberDiv_select').hide();
            $('#memberDiv_select').addClass('hidden');
            $('#AdminDiv_Select').show();
            $('#AdminDiv_Select').removeClass('hidden');
        }
        function Member() {
            QueryType = "None";
            $('#tags_1_tagsinput').show();
            $('#Admini_to').hide();
            $('#AdminDiv_Select').hide();
            $('#Admini_to').addClass('hidden');
            $('#memberDiv_select').show();
            $('#memberDiv_select').removeClass('hidden');
        }
        //________________________________ Send Mail Click_____________________________________
        function SendMail() {
            var mail_details = {};
            var type = "";
            var to = $('#tags_1').val();
            mail_details.to = to;
            var message = $('#text_message').val();
            mail_details.message = message;

            var subject = $('#text_Subject').val();
            if (to.length<=0) {
                $("#Sendbtn").attr("disabled", "disabled");
                $('html, body').animate({ scrollTop: 0 }, '0.2');
                $('#errorDiv').html("<button data-dismiss='alert' class='close'>×</button><strong>Warning </strong>, Sender's Filled Is Empty.");
                $('#errorDiv').removeClass().addClass("alert alert-warning");
                $('#errorDiv').show();
                return false;
            }

            if (subject.length <= 0)
            {
                mail_details.subject = "Subject Empty";
            }
            else {
                mail_details.subject = subject;
            }
            var message_Type = $('#Message_Type').val();
            mail_details.messagetype = message_Type;
            var sendAll = document.getElementById("send_all_chk");
            if (sendAll.checked == true) {
                if (QueryType == "None") {
                    mail_details.QuertType = "ALLMember";
                }
                else {
                    mail_details.QuertType = "Administrator";
                }
            }
            else {
                if (QueryType == "Administrator") {
                    mail_details.QuertType = "Administrator";
                }
                else {
                    mail_details.QuertType = "Multiple";
                }
            }

            mail_details.fromRegno = 0;
            $.ajax({
                type: "POST",
                url: "../BOM/Getdata_member.asmx/SendMessage",
                data: "{ msgparam:" + JSON.stringify(mail_details) + " }",
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                success: SavdetailsSuccess,
                error: function (xhr, status, error) {
                    $('html, body').animate({ scrollTop: 0 }, '0.2');
                    $('#errorDiv').html("<button data-dismiss='alert' class='close'>×</button>Sorry, There are techinical error please try again. !!");
                    $('#errorDiv').removeClass().addClass("alert alert-error");
                    $('#errorDiv').show();
                }

            });

        }
        function Send() {

        }
        function SavdetailsSuccess(output) {
            $("#Sendbtn").attr("disabled", "disabled");
            var jsonData = output.d;
            $('html, body').animate({ scrollTop: 0 }, '0.2');
            $('#errorDiv').html("<button data-dismiss='alert' class='close'>×</button><strong>Success </strong>, Message send successfully.");
            $('#errorDiv').removeClass().addClass("alert alert-success");
            $('#errorDiv').show();
        }



    </script>

</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="Server">
    <div class="main-content">
        <div class="breadcrumbs">
            <ul>
              <li><a href="Default.aspx" title="">Dashboard</a></li>
                <li><a href="#" title="">Customer Support</a></li>
              <li><a href="#" title="">Compose New Message</a></li>
            </ul>
        </div>
        <div class="heading-sec">
            <div class="row">
                <div class="col-md-4 column">
                    <div class="heading-profile">
                        <h2>Send Message to Customer</h2>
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
            <div id="main-content">
                    
                    <div id="errorDiv"></div>
                    <!-- ANNOUNCEMENT EDITOR -->

                <div class="row">
		<div class="col-md-12" >
			<div class="inbox-sec">
				<div class="row">
					
					<div class="col-sm-12 sortable">
						<div class="inbox-lists">




           
                                <div class="inbox-action mainheading">
                                    <div class="row">
                                        <div class="col-sm-4">
                                    <h4><i class="fa fa-pencil"></i> Compose Message</h4>
                                            </div>
                                        <div class="col-sm-8">
                                   
                                            </div>
                                        </div>
                                </div>

                            <div class="mesages-lists">
								<div id="searchDir" class="stepsForm sf-theme-red">

                                <div class="ng-pristine ng-valid form">
                                    <!-- BEGIN FORM-->
                                    <div class="form-horizontal row">

                                        <div class="full-d5">

                                        <div class="col-sm-6">
                                            <label class=" ">&nbsp;</label>
                                            <div class="controls">
                                                <label class="radio span2 hidden">
                                                    <input type="radio" name="optionsRadios1" onclick="Administrator();" value="Administrator" />
                                                    Administrator
                                                </label>
                                                <label class="radio span3 hidden">
                                                    <input type="radio" name="optionsRadios1" onclick="Member();" value="Member" checked />
                                                    Member
                                                </label>

                                            </div>
                                        </div>
                                            </div>
                                        <div class="full-d5">
                                        <div class="col-sm-6">
                                            <label class=" ">To:</label>
                                            <div class="">
                                                <input id="tags_1" type="text" class="m-wra tags span6" />
                                                <div id="Admini_to" class="tagsinput hidden" style="width: auto; height: 100px;">
                                                    <span class="tag"><span>Administrator&nbsp;&nbsp;</span><a href="#" title="Removing tag">x</a></span><div id="tags_1_addTag">
                                                        <input id="tags_1_tag" value="" data-default="Add a userid" style="color: rgb(102, 102, 102); width: 80px;">
                                                    </div>
                                                    <div class="tags_clear"></div>
                                                </div>
                                            </div>
                                        </div>

                                              </div>
                                        <div class="full-d5">


                                        <div class="col-sm-6">
                                            <label class=" ">Subject:</label>
                                            <div class="controls">
                                                <input type="text" placeholder="Subject" id="text_Subject" class="span4" />

                                            </div>
                                        </div>

                                              </div>
                                        <div class="full-d5">


                                        <div class="col-sm-6">
                                            <label class=" ">Message Type:</label>
                                            <div class="controls">
                                                <select class="input-large m-wrap span4" id="Message_Type" tabindex="1">
                                                    <option value="Other">Other</option>
                                                    <option value="Greeting">Greeting</option>
                                                    <option value="Meeting">Meeting</option>
                                                    <option value="Withdrwal">Withdrwal</option>
                                                    <option value="Joining">Joining</option>

                                                </select>
                                            </div>
                                        </div>
                                              </div>
                                        <div class="full-d5">
                                        <div class="col-sm-12">
                                            <label class=" ">Message:</label>
                                            <div class="controls">
                                                <textarea class="span12 wysihtml5" id="text_message" rows="6"></textarea>
                                            </div>
                                        </div>
                                              </div>
                                        <div class="full-d5">
                                        <div class="col-sm-4" style="display: none;">
                                            <label class=" ">Attachment:</label>
                                            <div class="controls span3">
                                                <a href="#myModal3" role="button" class="btn btn-block " data-toggle="modal">Upload File</a>
                                            </div>
                                        </div>
                                              </div>
                                        <div class="full-d5">
                                        <div id="myModal3" class="modal hide fade" tabindex="-1" role="dialog" aria-labelledby="myModalLabel3" aria-hidden="true" style="display: none;">
                                            <div class="modal-header">
                                                <button type="button" class="close" data-dismiss="modal" aria-hidden="true">×</button>
                                                <h3 id="myModalLabel3">File Uploasd Here</h3>
                                            </div>
                                            <div class="modal-body">




                                                <iframe id="uploadFrame" frameborder="0" height="380px" width="500px" scrolling="no" src="fileAttachmentst.aspx"></iframe>
                                            </div>
                                            <div class="modal-footer">
                                                <button class="btn" data-dismiss="modal" aria-hidden="true">Close</button>
                                                <button data-dismiss="modal" class="btn btn-primary">Confirm</button>
                                            </div>
                                        </div>


                                        <div class="col-sm-12" id="memberDiv_select">
                                            <label class=" ">&nbsp;</label>
                                            <div class="controls">
                                                <div class="div-00">
                                                    <p>Send To :  </p>
                                                </div>
                                                <div class="sf-check div-00">
                                                <label>
                                                    <input type="checkbox" value="" id="send_all_chk" /> <span></span>
                                                    All Member
                                                    </label>
                                                    </div>
                                                <div class="div-00">
                                          <a href="#" onclick="window.open('group.aspx', 'abookgroup', 'status=yes,width=550,height=370,resizable=yes,scrollbars=yes')" class="hidden">Select Group </a>
                                                </div>
                                            </div>
                                        </div>
  </div>
                                        <div class="full-d5">
                                        <div class="col-sm-4 hidden" id="AdminDiv_Select">
                                            <label class=" ">&nbsp;</label>
                                            <div class="controls">
                                                <div class="span1">
                                                    <p>Receipt </p>
                                                </div>

                                                <label class="checkbox">

                                                    <input type="checkbox" value="" />
                                                    On Read
                                                </label>
                                                <label class="checkbox">
                                                    <input type="checkbox" value="" />
                                                    On Delievery
                                                </label>

                                            </div>
                                        </div>
                                              </div>
                                        <div class="full-d5">

                                        <div class="form-actions col-sm-12">
                                            <button type="button" onclick="SendMail();" id="Sendbtn" class="btn btn-success"> Send</button>
                                            <button type="button" class="btn btn-danger"> Cancel</button>
                                            <button type="button" class="btn btn-warning"> Back to Inbox</button>
                                        </div>
                                            </div>
                                    </div>
                                    <!-- END FORM-->
                                </div>
                            </div>
                            <!-- END SAMPLE FORM PORTLET-->
                        </div>
                    </div>
                </div>
							</div><!-- Inbox lists -->

                </div>
                <!-- END PAGE CONTAINER-->
            
        </div>


    </div>
      </div>
                <!-- END PAGE CONTAINER-->
            
        </div>


    </div>
    <style>
       
        .div-00 {
    width: auto !important;
    float: left;
    
}textarea#text_message {
    height: auto;
}
        .sf-check.div-00 {
    padding-top: 5px;
    padding-left: 9px;
}
        .div-00 a {
    margin-top: 6px;
    float: left;
    color: #0087ff;
}
        .full-d5 {
        width:100%; float:left;
        }
    </style>
</asp:Content>

