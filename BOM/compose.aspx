<%@ Page Title="" Language="C#" MasterPageFile="~/BOM/newMaster.master" AutoEventWireup="true" CodeFile="compose.aspx.cs" Inherits="BOM_newcompose" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="Server">

      <script type="text/javascript">

          $(window).load(function () {
              $('.is-shown22').addClass('active');
              $('.nav-item').removeClass('active');
          });

</script>

    <script>

        //______________________________ Document Ready ___________________________
        var Regno = 0;
        $(document).ready(function () {
            Regno = '<%= Session["MaxReg"] %>';


        });

        //______________________________ Administrator || Member radio Button Click ______________________

        var QueryType = "None";
        function Administrator() {
            QueryType = "Administrator";
            $('#tags_1').hide();
            $('#Admini_to').show();
            $('#Admini_to').removeClass('hidden');
            $('#memberDiv_select').hide();
            $('#memberDiv_select').addClass('hidden');
            $('#AdminDiv_Select').show();
            $('#AdminDiv_Select').removeClass('hidden');
        }
        function Member() {
            QueryType = "None";
            $('#tags_1').show();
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
            if (subject.length <= 0) {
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

            mail_details.fromRegno = '<%=  Session["MaxReg"] %>';
            $.ajax({
                type: "POST",
                url: "Getdata_member.asmx/SendMessage",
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
            var jsonData = output.d;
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
    <div class="app-content content">
        <div class="content-wrapper">
             <div class="content-header row">
          <div class="content-header-left col-md-12  col-12 mb-2 breadcrumb-new">
            <h3 class="content-header-title mb-0 d-inline-block">Compose Message </h3>
            <div class="row breadcrumbs-top d-inline-block">
              <div class="breadcrumb-wrapper col-12">
                <ol class="breadcrumb">
                  <li class="breadcrumb-item"><a href="default.aspx">Home</a>
                  </li>
                  <li class="breadcrumb-item"><a href="#">Message Center </a>
                  </li>
                  <li class="breadcrumb-item active"><a href="#">   Compose Message  </a>
                  </li>
                </ol>
              </div>
            </div>
          </div>
          
        </div>





            <div class="content-body"><!-- Basic form layout section start -->
	<div class="row match-height">
		<div class="col-md-12">
			<div class="card">
                <div class="card-header">
					<h4 class="card-title" id="basic-layout-form"><i class="ft-user"></i>Personal Details</h4>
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


                <div class="card-content collapse show">
					<div class="card-body card-bodyother  pt-0">
                        <div class="row justify-content-md-center">

<div class="form-horizontal col-sm-6">
                        <div id="errorDiv">
                        </div>
                        <div class="control-group">
                            <div class="row">
                                <label class="col-sm-5">
                                    <input type="radio" name="optionsRadios1" onclick="Administrator();" value="Administrator" />
                                    Administrator
                                </label>
                                <label class="col-sm-4">
                                    <input type="radio" name="optionsRadios1" onclick="Member();" value="Member" checked />
                                    Customer
                                </label>
                            </div>
                        </div>
                        <div class="col-sm-12 mb-1">
                            <div class="row">
                            <label>
                                To:</label>
                           
                                <input id="tags_1" type="text" class="form-control" />
                                
                                <div class="col-sm-12">
                            <div class="row">
                                
                                <div id="Admini_to" class="tagsinput hidden " style="width: 100%; height: 100px;" >
                                    <span class="tag"><span>Administrator&nbsp;&nbsp;</span><a href="#" title="Removing tag">x</a></span><div
                                        id="tags_1_addTag">
                                        <input id="tags_1_tag" value="" data-default="Add a userid" style="color: rgb(102, 102, 102);
                                            width: 80px;"></div>
                                    <div class="tags_clear">
                                    </div>
                                </div>

                            </div>
                            </div>



                            </div>
                        </div>
                        <div class="col-sm-12 mb-1">
                            <div class="row">
                            <label>
                                Subject:</label>
                                <input type="text" placeholder="Subject" id="text_Subject" class="form-control" />
                        
                            </div>
                        </div>
                        <div class="col-sm-12 mb-1">
                            <div class="row">
                            <label>
                                Message Type:</label>
                                <select class="form-control" id="Message_Type" tabindex="1">
                                    <option value="Other">Other</option>
                                    <option value="Greeting">Greeting</option>
                                    <option value="Meeting">Meeting</option>
                                    <option value="Withdrwal">Withdrwal</option>
                                    <option value="Joining">Joining</option>
                                </select>
                            </div>
                        </div>
                        <div class="col-sm-12 mb-1">
                            <div class="row">
                            <label>
                                Message:</label>
                           
                                <textarea class="form-control" id="text_message" rows="6"></textarea>
                           </div>
                        </div>
                        <div class="col-sm-12 mb-1">
                            <div class="row">
                            <label>
                                Attachment:</label>
                                <a href="#myModal3" role="button" class="btn btn-light w-100" data-toggle="modal" >Upload
                                    File</a>
                                </div>
                        </div>
                        <div id="myModal3" class="modal fade" tabindex="-1" role="dialog" aria-labelledby="myModalLabel3"
                            aria-hidden="true">
                            <div class="modal-header" style="background:background: #fff;">
                                <button type="button" class="close" data-dismiss="modal" aria-hidden="true">
                                    ×</button>
                                <h3 id="myModalLabel3">
                                    File Upload Here</h3>
                            </div>
                            <div class="modal-body text-center" style="background:background: #fff;">
                                <iframe id="uploadFrame" frameborder="0" height="380px" width="500px" scrolling="no"
                                    src="fileAttachmentst.aspx"></iframe>
                            </div>
                            <div class="modal-footer" style="background:background: #fff;">
                                <button class="btn" data-dismiss="modal" aria-hidden="true">
                                    Close</button>
                                <button data-dismiss="modal" aria-hidden="true" class="btn btn-primary">
                                    Confirm</button>
                            </div>
                        </div>
                        <div class="col-sm-12 mb-1" id="memberDiv_select">
                            <div class="row">
                                <div class="w-100">
                                    <p>
                                        Send To :
                                    </p>
                                </div>
                                <label class="checkbox-inline">
                                    <input type="checkbox" value="" id="send_all_chk"/>
                                         All Customer &nbsp;&nbsp;&nbsp; <a href="#" onclick="window.open('group.aspx', 'abookgroup', 'status=yes,width=550,height=370,resizable=yes,scrollbars=yes')">
                                        Select Group </a>
                                </label>
                            </div>
                        </div>
                        <div class="control-group hidden" id="AdminDiv_Select">
                            <label class="control-label">
                                &nbsp;</label>
                            <div class="controls">
                                <div class="span1">
                                    <p>
                                        Receipt
                                    </p>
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
                        <div class="form-actions  justify-content-md-center text-center">
                            <button type="button" onclick="SendMail();" id="Sendbtn" class="btn btn-success">
                                <i class="icon-ok"></i>Send</button>
                            <button type="button" class="btn btn-danger">
                                <i class=" icon-remove"></i>Cancel</button>
                            <button type="button" class="btn">
                                <i class="  icon-caret-left"><a href="newMailbox.aspx">Back to Inbox</a></i></button>
                        </div>
                    </div>

                            </div>





                    <!-- END FORM-->
                    </div>
                </div> </div>
                </div>
            </div>
        </div>
    </div>
        </div>


    <script>
        $(document).ready(function () {
            $("input[name$='cars']").click(function () {
                var test = $(this).val();

                $("div.desc").hide();
                $("#Cars" + test).show();
            });
        });
    </script>
</asp:Content>
<asp:Content ID="Content3" ContentPlaceHolderID="ContentPlaceHolder2" runat="Server">
</asp:Content>

