<%@ Page Title="" Language="C#" MasterPageFile="~/Visitor.master" AutoEventWireup="true"
    CodeFile="business_plan.aspx.cs" Inherits="business_plan" %>

    <asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
    </asp:Content>
    <asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">
        <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@4.6.2/dist/css/bootstrap.min.css">
        <script src="https://cdn.jsdelivr.net/npm/jquery@3.7.1/dist/jquery.slim.min.js"></script>
        <script src="https://cdn.jsdelivr.net/npm/popper.js@1.16.1/dist/umd/popper.min.js"></script>
        <script src="https://cdn.jsdelivr.net/npm/bootstrap@4.6.2/dist/js/bootstrap.bundle.min.js"></script>
        <style>
            .stl {
                padding: 10px 25px;
                background: #d10859;
                color: #fff;
                font-weight: 700;
                font-size: 25px;
                border-radius: 15px;
            }

            .refe {
                font-size: 20px;
            }

            @media(max-width: 768px) {
                .refe {
                    font-size: 20px;
                    margin-top: 25px;
                }
                .offcanvas__menu_li a{
                    color: #000;
                }
                .offcanvas__header--menu__open a{
                    color: #000;
                }
                .offcanvas__account--items a{
                    color: #000;
                }
            }

            .pin-col {
                color: #d10859;
            }

            .table th {
                font-size: 15px;
                font-weight: 700;
                color: #09dc51;
                width: 175px;

            }

            .table td {
                font-size: 13px;
                font-weight: 700;
            }

            .header__info .header__info--list .header__info--text {
                font-size: 1.5rem !important;
            }

            .footer__contact--info__text a {
                line-height: 3rem;
                font-size: 1.5rem;
                color: #fff !important;
                font-family: var(--open-sans);
            }
            
        </style>
        <!-- Start of Main -->
        <main class="main__content_wrapper">

            <!-- Start breadcrumb section -->
            <section class="breadcrumb__section breadcrumb__bg">
                <div class="container">
                    <div class="row row-cols-1">
                        <div class="col">
                            <div class="breadcrumb__content">
                                <h1 class="breadcrumb__content--title text-white mb-10">Business Plan</h1>
                                <ul class="breadcrumb__content--menu d-flex">
                                    <li class="breadcrumb__content--menu__items"><a class="text-white"
                                            href="index.html">Home</a></li>
                                    <li class="breadcrumb__content--menu__items"><span class="text-white">Business
                                            Plan</span>
                                    </li>
                                </ul>
                            </div>
                        </div>
                    </div>
                </div>
            </section>
            <!-- End breadcrumb section -->

            <!-- Start contact section -->
            <section class="contact__section section--padding">
                <div class="container">
                    <div class="section__heading mb-40">
                        <h2 class="section__heading--maintitle contact__section--hrading mb-10">Business Plan</h2>
                        <!-- <p class="contact__section--hrading__desc">Lorem ipsum dolor sit amet consectetur adipisicing elit.
                    Facere voluptatibus delectus blanditiis rerum, explicabo <br> aspernatur magni nihil distinctio
                    voluptatum quo sit quidem minima repellat sapiente.</p> -->
                    </div>
                    <div class="row">
                        <div class="col-md-12 mb-40">
                            <h2 class="text-center"><span class="stl">Registration R3500</span></h2>

                        </div>
                    </div>
                    <div class="main__contact--area">
                        <div class="row align-items-center row-md-reverse">

                            <div class="col-md-6">
                                <P class="text-center pr-3 refe"><b>Below is a table by considering, every person
                                        refering 3 person,
                                        Every member can refer any number so he can open his 3,4 or5 legs.</b>
                                <h2 class="text-center pin-col">Product BV &nbsp;&nbsp;&nbsp;&nbsp; 1000</h2>
                                </P>
                            </div>
                            <div class="col-md-6">
                                <img src="assets-home/img/banner/plan.png">
                            </div>
                        </div>
                        <div class="row mt-5 section--padding">
                            <div class="col-md-12">
                                <div class="text-center">
                                    <img src="assets-home/img/012.jpg">
                                    <!-- <table class="table table-responsive table-dark table-hover">
                                        <thead>
                                            <tr>
                                                <th></th>
                                                <th>Member
                                                </th>
                                                <th>Level
                                                </th>
                                                <th>Distribution(%)
                                                </th>
                                                <th>Amount(Rand)
                                                </th>
                                                <th>Payout(Rand)
                                                </th>
                                            </tr>
                                        </thead>
                                        <tbody>
                                            <tr>
                                                <td></td>
                                                <td>3</td>
                                                <td>1</td>
                                                <td>30</td>
                                                <td>300</td>
                                                <td>900</td>
                                            </tr>
                                            <tr>
                                                <td></td>
                                                <td>9</td>
                                                <td>2</td>
                                                <td>20</td>
                                                <td>200</td>
                                                <td>1800</td>
                                            </tr>
                                            <tr>
                                                <td></td>
                                                <td>27</td>
                                                <td>3</td>
                                                <td>10</td>
                                                <td>100</td>
                                                <td>2700</td>
                                            </tr>
                                            <tr>
                                                <td></td>
                                                <td>81</td>
                                                <td>4</td>
                                                <td>10</td>
                                                <td>100</td>
                                                <td>8100</td>
                                            </tr>
                                            <tr>
                                                <td></td>
                                                <td>243</td>
                                                <td>5</td>
                                                <td>10</td>
                                                <td>100</td>
                                                <td>24300</td>
                                            </tr>
                                            <tr>
                                                <td></td>
                                                <td>729</td>
                                                <td>6</td>
                                                <td>10</td>
                                                <td>100</td>
                                                <td>72900</td>
                                            </tr>
                                            <tr>
                                                <td></td>
                                                <td>2187</td>
                                                <td>7</td>
                                                <td>5</td>
                                                <td>50</td>
                                                <td>109350</td>
                                            </tr>
                                            <tr>
                                                <td></td>
                                                <td>6561</td>
                                                <td>8</td>
                                                <td>5</td>
                                                <td>50</td>
                                                <td>328050</td>
                                            </tr>
                                            <tr>
                                                <th>TOTAL</th>
                                                <th>9840</th>
                                                <th></th>
                                                <th>100</th>
                                                <th>1000</th>
                                                <th>548100</th>
                                            </tr>
                                        </tbody>
                                    </table> -->

                                </div>
                            </div>
                        </div>
                    </div>
                </div>
            </section>
            <!-- End contact section -->




        </main>
        <!-- End of Main -->
    </asp:Content>