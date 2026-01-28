<%@ Page Language="C#" AutoEventWireup="true" CodeFile="testimonialdetail.aspx.cs" MasterPageFile="~/index.master" Inherits="testimonialdetail" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
<link rel="stylesheet" href="css-home/gallery/dist/css/lightbox.min.css">
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">


		
<section class="main_shop_area">
  <div class="breadcrumbs">
   <div class="back-color ptb10 border-bottom">
    <div class="container">
      <div class="row">
        <div class="col-md-12">
          <div class="container-inner">
            <ul>
              <li class="home"> <a href="index.html">Home</a> <span> <i class="fa fa-angle-right"></i> </span> </li>
              <li class="category3"> <strong>Testimonial</strong> </li>
            </ul>
          </div>
        </div>
      </div>
    </div>
    </div>
    <div class="back-color about-section">
      <div class="container">
        <div class="row">
          <div class="col-md-12 col-sm-12 col-xs-12">
            <h1>Testimonials </h1>
          </div>
        </div>
      </div>
    </div>
    <div class="testimonial-back ptb25">
        <div class="container">
      <div class="row">
        <div class="col-md-12 col-sm-12">
          <div class="about-optima-text">
          <div class="testimonial">
 <%-- <img src="https://www.w3schools.com/w3images/bandmember.jpg" alt="Avatar" style="width:90px">
  <p><span><a href="#">Relief from Diabetes, Gastric Ulcers and Cervical Spond. and Joints Pain</a></span></p>
  <p>I am having multiple problems. I have tried different medication, but could not get complete relief...One day I saw that my grand daughter was using a product - Hicofi QThai. She was so satisfied that I gave it a try. Within just 2 days, I was so relieved from chronic pain in bones and joints. I also tried other products from Hicofi like - Noni and Momordica (Diabetes) and my blood sugar level fell from 300 to 120 units. I took Golivia (Ulcers), Ei3 (Cervical Spond.) I am feeling so relieved and relaxed !!</p>
    <p><span>Hameeda (68/F), Azad Market, Delhi</span></p>--%>
 <asp:Literal ID="testdetail" runat="server"></asp:Literal>
</div>
                      	<br>
         	<div class="col-md-12 col-sm-12 mygallery">	<h2>Documents</h2>
          	<%--<div class="col-md-3"> 
            <div class="border-black">
            <div class="border-red">
            <a class="example-image-link" href="http://Hicofi/images/testimonial/data/10.jpg" data-lightbox="example-set" data-title="Doc1"> <img class="example-image" src="http://Hicofi/images/testimonial/data/10.jpg" alt=""/> </a> 
            <h1>Doc1</h1>
            <span>this is doc</span>
            </div>
            </div>
            </div>--%>
                 <asp:Literal ID="docview" runat="server"></asp:Literal>
          	</div>
          	<div class="col-md-12 col-sm-12">
          		<h2>Testimonial Video</h2>
          		<%--<div class="video-testi">
          			<iframe width="100%" height="400px" src="https://www.youtube.com/embed/1jbO9y_7uaE?rel=0&amp;showinfo=0" frameborder="0" allowfullscreen></iframe>
          			
          		</div>--%>

                  <asp:Literal ID="testvideo" runat="server"></asp:Literal>
          	</div>
          
          	
           	
          </div>
        </div>
        
      </div>
		</div>
   </div>
  </div>
</section>
   <script src="css-home/gallery/dist/js/lightbox-plus-jquery.min.js"></script> 

    </asp:Content>