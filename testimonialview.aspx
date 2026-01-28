<%@ Page Language="C#" AutoEventWireup="true" CodeFile="testimonialview.aspx.cs" MasterPageFile="~/index.master" Inherits="testimonial" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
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
          <%--<div class="about-optima-text">
           <div class="testimonial">
  <img src="https://www.w3schools.com/w3images/bandmember.jpg" alt="Avatar" style="width:90px">
  <p><span><a href="#">Relief from Diabetes, Gastric Ulcers and Cervical Spond. and Joints Pain</a></span></p>
  <p>I am having multiple problems. I have tried different medication, but could not get complete relief...One day I saw that my grand daughter was using a product - Hicofi QThai. She was so satisfied that I gave it a try. Within just 2 days, I was so relieved from chronic pain in bones and joints. I also tried other products from Hicofi like - Noni and Momordica (Diabetes) and my blood sugar level fell from 300 to 120 units. I took Golivia (Ulcers), Ei3 (Cervical Spond.) I am feeling so relieved and relaxed !!</p>
    <p><span>Hameeda (68/F), Azad Market, Delhi</span></p>
</div>
</div>--%>
              <asp:Literal ID="cmpltestimonial" runat="server"></asp:Literal>
           
          
        </div>
        
      </div>
		</div>
   </div>
  </div>
</section>
    </asp:Content>