<%@ Page Title="" Language="C#" MasterPageFile="~/visitor.master" AutoEventWireup="true" CodeFile="testimonial.aspx.cs" Inherits="testimonials" %>

<asp:Content ID="Content1" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">
  <link rel="stylesheet" href="assets-home/css/inner-css.css"> 

    <!-- START SECTION BANNER -->
      <section class="background_bg breadcrumb_section overlay_bg_50 page-title-light fixed_bg" data-img-src="assets-home/images/testimonial-bg.jpg">
          <div class="container">
    	<div class="row align-items-center">
        	<div class="col-sm-6">
            	<div class="page-title">
            		<h1>Testimonial</h1>
                </div>
            </div>
            <div class="col-sm-6">
                <nav aria-label="breadcrumb">
                  <ol class="breadcrumb justify-content-sm-end">
                    <li class="breadcrumb-item"><a href="#">Home</a></li>
                    <li class="breadcrumb-item active" aria-current="page">Testimonial</li>
                  </ol>
                </nav>
            </div>
        </div>
    </div>
</section>
<!-- END SECTION BANNER -->


    <!-- START SECTION TESTIMONIAL -->
    <section class="bg-light">
        <div class="container">
               <div class="row justify-content-center">
                    <div class="col-lg-6 col-md-9 animation text-center" data-animation="fadeInUp" data-animation-delay="0.2s">
                        <div class="heading_s3 text-center">
                            <h2>What Our Client Says ?</h2>
                        </div>

                    </div>
                </div>
            <div class="row align-items-center">
               
                <div class="col-lg-12">
                    <div class="testimonial_slider testimonial_style-3 carousel_slide-3 owl-carousel owl-theme animation" data-margin="10" data-loop="true" data-autoplay="true" data-animation="fadeInUp" data-animation-delay="0.4s" data-nav="true" data-dots="false">
                        <div class="item">
                            <div class="testimonial_box box_shadow3 radius_box_10 bg-white">
                                <div class="testimonial_img">
                                    <img class="rounded-circle m-auto" src="assets-home/images/user1.jpg" alt="user">
                                </div>
                                <div class="testi_meta">
                                    <h6>Radha Jha</h6>

                                    <p>“They guided me for all my queries and helped me to achieve good results.”</p>
                                </div>
                            </div>
                        </div>
                        <div class="item">
                            <div class="testimonial_box box_shadow3 radius_box_10 bg-white">
                                <div class="testimonial_img">
                                    <img class="rounded-circle m-auto" src="assets-home/images/user2.jpg" alt="user">
                                </div>
                                <div class="testi_meta">
                                    <h6>Ramesh Sharma</h6>

                                    <p>“I had the best experience with them. My daughter got excellent grades.”</p>
                                </div>
                            </div>
                        </div>
     <div class="item">
                            <div class="testimonial_box box_shadow3 radius_box_10 bg-white">
                                <div class="testimonial_img">
                                    <img class="rounded-circle m-auto" src="assets-home/images/user2.jpg" alt="user">
                                </div>
                                <div class="testi_meta">
                                    <h6>Ramesh Sharma</h6>

                                    <p>“I had the best experience with them. My daughter got excellent grades.”</p>
                                </div>
                            </div>
                        </div>
                             <div class="item">
                            <div class="testimonial_box box_shadow3 radius_box_10 bg-white">
                                <div class="testimonial_img">
                                    <img class="rounded-circle m-auto" src="assets-home/images/user2.jpg" alt="user">
                                </div>
                                <div class="testi_meta">
                                    <h6>Ramesh Sharma</h6>

                                    <p>“I had the best experience with them. My daughter got excellent grades.”</p>
                                </div>
                            </div>
                        </div>

                    </div>
                </div>
            </div>
        </div>
    </section>
    <!-- END SECTION TESTIMONIAL -->

</asp:Content>

