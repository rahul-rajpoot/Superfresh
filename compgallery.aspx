<%@ Page Language="C#" AutoEventWireup="true" CodeFile="compgallery.aspx.cs" MasterPageFile="~/visitor.master" Inherits="compgallery" %>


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
                <li class="home"> <a href="index.aspx">Home</a> <span> <i class="fa fa-angle-right"></i> </span> </li>
                <li class="category3"> <strong>Gallery</strong> </li>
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
            <h1>Gallery</h1>
          </div>
        </div>
      </div>
    </div>
    <div class="texture2 ptb25">
      <div class="container">
        <div class="row">
          <div class="col-md-12 col-sm-12 mygallery">

              <asp:Literal ID="galimg" runat="server"></asp:Literal>           
            <%--<div class="col-md-3"> 
            <div class="border-black">
            <div class="border-red">
            <a class="example-image-link" href="img/Gallery/1.jpg" data-lightbox="example-set" data-title="Hicofi Health and Beauty Awareness Event"> <img class="example-image" src="img/Gallery/1.jpg" alt=""/> </a> 
            <h1>Hicofi Health and Beauty Awareness Event</h1>
            <span>Tranings Pictures</span>
            </div>
            </div>
            </div>--%>
            
            <%--<div class="col-md-3">
            <div class="border-black">
             <div class="border-red">
              <a class="example-image-link" href="img/Gallery/2.jpg" data-lightbox="example-set" data-title="Inaugurating the Program by Lighting the Lamp !"> <img class="example-image" src="img/Gallery/2.jpg" alt="" /> </a>
            <h1>Inaugurating the Program by Lighting the Lamp !</h1>
            <span>Tranings Pictures</span>
            </div> </div></div>--%>
            
            <%--<div class="col-md-3"> 
            <div class="border-black">
            <div class="border-red">
            <a class="example-image-link" href="img/Gallery/1.jpg" data-lightbox="example-set" data-title="Hicofi Health and Beauty Awareness Event"> <img class="example-image" src="img/Gallery/1.jpg" alt=""/> </a> 
            <h1>Hicofi Health and Beauty Awareness Event</h1>
            <span>Tranings Pictures</span>
            </div>
            </div>
            </div>--%>
            
            <%--<div class="col-md-3">
            <div class="border-black">
             <div class="border-red">
              <a class="example-image-link" href="img/Gallery/2.jpg" data-lightbox="example-set" data-title="Inaugurating the Program by Lighting the Lamp !"> <img class="example-image" src="img/Gallery/2.jpg" alt="" /> </a>
            <h1>Inaugurating the Program by Lighting the Lamp !</h1>
            <span>Tranings Pictures</span>
            </div> </div></div>--%>
          
            
          </div>
        </div>
       
      </div>
    </div>
  </div>
  
<script src="css-home/gallery/dist/js/lightbox-plus-jquery.min.js"></script>

</section></asp:Content>


