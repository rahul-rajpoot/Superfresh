<%@ Control Language="C#" AutoEventWireup="true" CodeFile="HeaderTop.ascx.cs" Inherits="UserControl_HeaderTop" %>
<div class="top_bg">
    <div class="container">
        <div class="header_top">
            <div class="top_left col-lg-6 col-md-6 col-lg-sm col-xs-12 ">

            <div class="logo" style="height:10px;margin-top: -5px;">
            <a href="https://kavirrretails.com/Default.aspx">
            <img src="https://kavirrretails.com/kavirrretailcssandjs/images/kvirlogonew.png" alt="" class="img-responsive"  height="70px"  />
            </a>
            </div>
        
            <div class="col-lg-8 col-md-8 col-xs-8 col-xs-12 col-lg-offset-4 col-md-offset-4 col-sm-offset-4 col-xs-offset-4 pull-right">
            <h2>
                    <a href="#">50%off</a>on Kavir Product
                </h2></div>
        
       
   
                <div class="clearfix"></div>
            </div>

            <div class="top_right col-lg-6 col-md-6 col-sm-6 col-xs-12">
            

                <ul>
                    <li class="col-lg-6 col-md-6 col-sm-6 col-xs-6">
                        <!-- start header_right -->
                        <div class="search" style="width: 100%">
                            <div>
                                <%--<input type="text" value="" placeholder="search..."  />--%>
                                <asp:TextBox runat="server" ID="seacchtxt" ValidationGroup="search" placeholder="Search..."></asp:TextBox>

                                <%--<input type="submit" value="" />--%>
                                <asp:Button  runat="server" ValidationGroup="search" />
                               

                            </div>
                        </div>
                     
                       
                        <!-- start header menu -->
                    </li>
                    <li>
                        <div style="width: 100%">
                            <ul class="icon1 sub-icon1 profile_img" style="width: 100%">
                                <li><a class="active-icon c11" href="#">
                                    <div class="pull-left font-20 color-maroon margin-right">
                                        <span class="glyphicon glyphicon-shopping-cart"></span>
                                    </div>
                                    <div class="pull-right">
                                        <span>My Cart</span>
                                    </div>
                                </a>
                                    <ul class="sub-icon1 list">
                                        <li>
                                            <h3>
                                                Cart
                                                <asp:Label runat="server" ID="cartnolbl" Text="(0)"></asp:Label>
                                            </h3>
                                            <a href=""></a></li>
                                        <li>
                                            <p>
                                                Your Have No Item in the Cart</p>
                                        </li>
                                    </ul>
                                </li>
                            </ul>
                            <div class="clearfix
                                ">
                            </div>
                        </div>
                    </li>
                    <li>
                        <div style="width: 100%">
                            <ul class="icon1 sub-icon1 profile_img" style="width: 100%">
                                <li><a class="active-icon c11" href="#">
                                    <div class="pull-left font-20 color-green margin-right">
                                        <span class="glyphicon glyphicon-log-in"></span>
                                    </div>
                                    <div class="pull-right">
                                        <span>Login</span>
                                    </div>
                                </a>
                                    <ul class="sub-icon1 list">
                                        <li>
                                            <h3>
                                                Login</h3>
                                            <a href=""></a></li>
                                        <li>
                                            <div class="Loggin-form color-maroon padding">

                                             <div class="form-group">
                                                    <label for="inputEmail">
                                                        Customer Source</label>
                                                   <asp:DropDownList runat="server" ID="ddlcustomersrc" CssClass="form-control"  >
                                                   <asp:ListItem>--Select--</asp:ListItem>
                                                    <asp:ListItem>Kavirr Retails</asp:ListItem>
                                                     <asp:ListItem>Grahak Power</asp:ListItem>
                                                   </asp:DropDownList>
                                                </div>
                                                <div class="form-group">
                                                    <label for="inputEmail" id="customersrcinputlbl">
                                                        Email</label>
                                                    <%--<input type="email" class="form-control" id="inputEmail" placeholder="Id"  />--%>

                                                    <asp:TextBox runat="server" ID="inputEmail" CssClass="form-control" placeholder="id" ValidationGroup="login" TextMode="SingleLine" ></asp:TextBox>
                                                </div>
                                                <div class="form-group">
                                                    <label for="inputPassword">
                                                        Password</label>
                                                   <%-- <input type="password" class="form-control" id="inputPassword" placeholder="Password" va />--%>

                                                   <asp:TextBox runat="server" ID="inputPassword" CssClass="form-control" placeholder="Password" ValidationGroup="login" TextMode="Password" ></asp:TextBox>
                                                </div>
                                                <div class="checkbox">
                                                    <label>
                                                        <input type="checkbox" />
                                                        Remember me</label>
                                                </div>
                                                <div>
                                                    <label>
                                                        <asp:LinkButton runat="server" ID="forgetpass" CssClass="text-left color-maroon" Text="Forget Password"></asp:LinkButton></label>
                                                </div>
                                               <%-- <button type="submit" class="btn btn-primary">
                                                    Login</button>--%>
                                                     <asp:Button  runat="server" ID="login" CssClass="btn btn-info" Text="Login" ValidationGroup="login"/>
                                                     <%--<button type="submit" class="btn btn-info" >
                                                    SignUp</button>--%>
                                                    <asp:Button  runat="server" ID="signup" CssClass="btn btn-info" Text="SignUp" ValidationGroup="login"/>
                                                     
                                                <div class="clearfix">
                                                </div>
                                            </div>
                                        </li>
                                    </ul>
                                </li>
                            </ul>
                            <div class="clearfix">
                            </div>
                        </div>
                    </li>
                    <%-- <li class="login">
                                <div id="loginContainer">
                                    <a href="#" id="loginButton"><span>Login</span></a>
                                    <div id="loginBox">
                                        <div id="loginForm">
                                        <div id="body">
                                            <div>
                                                <label for="email">
                                                    Email Address</label>
                                                <input type="text" name="email" id="email2"/>
                                            </div>
                                            <div>
                                                <label for="password">
                                                    Password</label>
                                                <input type="password" name="password" id="password"/>
                                            </div>
                                            <input type="submit" id="login" value="Sign in"/>
                                            <label for="checkbox">
                                                <input type="checkbox" id="checkbox"/>
                                                <i>Remember me</i></label>
                                        </div>
                                        <span><a href="#">Forgot your password?</a></span>
                                        </div>
                                    </div>
                                </div>
                                
                            </li>--%>
                </ul>
            </div>

            <div class="clearfix">
            </div>
        </div>
    </div>
</div>
