<%@ Page Language="C#" AutoEventWireup="true" CodeFile="comvideo.aspx.cs" MasterPageFile="~/visitor.master" Inherits="comvideo" %>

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
                <li class=""> <a href="index.html">Gallery</a> <span> <i class="fa fa-angle-right"></i> </span> </li>
                <li class="category3"> <strong>Video</strong> </li>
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
            <h1>Videos</h1>
          </div>
        </div>
      </div>
    </div>
    <div class="texture2 ptb25">
      <div class="container">
        <div class="row">
          <div class="col-md-12 col-sm-12 mygallery">
           
           <%-- <div class="col-md-3"> 
            <div class="border-black">
            <div class="border-red">
            <iframe src="https://www.youtube.com/embed/3r8NQCiqS6Y?rel=0&amp;showinfo=0"  allowfullscreen></iframe> 
            <h1>QThai Testimonial</h1>
            <span>Our Videos</span>
            </div>
            </div>
            </div>--%>
              <asp:Literal ID="urllink" runat="server"></asp:Literal>
            
          </div>
        </div>
        
      </div>
    </div>
  </div>
</section></asp:Content>


