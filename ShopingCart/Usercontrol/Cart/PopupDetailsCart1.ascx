<%@ Control Language="C#" AutoEventWireup="true" CodeFile="PopupDetailsCart1.ascx.cs" Inherits="ShopingCart_UserControl_Cart_PopupDetailsCart1" %>

                <div class="modal-header">
                  <button type="button" class="close" data-dismiss="modal" aria-hidden="true">×</button>
                  <h3>Customer Login</h3>
                </div>
                <div class="modal-body">
                  <form method="post" class="login">
                    <p class="form-row form-row-first">
                      <label for="username">Username or email <span class="required">*</span></label>
                      <input type="text" class="input-text" name="username" id="username" />
                    </p>
                    <p class="form-row form-row-last">
                      <label for="password">Password <span class="required">*</span></label>
                      <input class="input-text" type="password" name="password" id="password" />
                    </p>
                    <div class="clear"></div>
                    <p class="form-row">
                      <input type="submit" class="button" name="login" value="Login" />
                      <a class="lost_password" href="#">Forget Password?</a> </p>
                  </form>
                </div>
                <div class="modal-footer">
                  <button class="btn" data-dismiss="modal" aria-hidden="true">Close</button>
                </div>
   