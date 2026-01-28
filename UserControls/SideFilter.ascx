<%@ Control Language="C#" AutoEventWireup="true" CodeFile="SideFilter.ascx.cs" Inherits="UserControl_SideFilter" %>

	 <div class="w_sidebar">
                <section class="sky-form">
                    <h4>
                        Categories</h4>
                    <div class="row1 scroll-pane">
                        <div class="col col-4">
                            <div class="catsub">
                                
                                <div class="panel-group" id="accordion">
                                    <div class="panel panel-default">

                                    <asp:Repeater runat="server" ID="grouprepeater">
                                    
                                    
                                    <ItemTemplate>
                                        <div class="panel-heading">
                                            <h4 class="panel-title">
                                                <span class="showcontent glyphicon glyphicon-plus"></span><a data-toggle="collapse"
                                                    data-parent="#accordion" href="#<%#Eval("groupid") %>" class="subcatcontshow"><%#Eval("groupname")%>
                                                   
                                                    </a>
                                            </h4>
                                        </div>

                                        
                                        <div id="<%#Eval("groupid") %>" class="panel-collapse collapse ">
                                            <div class="panel-body">
                                                <ul class="list-unstyled subcatcontul">
                                                <asp:Repeater runat="server" ID="subcatrepeater">

                                                <ItemTemplate>
                                                
                                                    <li>
                                                    <a href="<%#Eval("url")%>">
                                                    <%#Eval("subcategory")%> </a></li>
                                                
                                                    </ItemTemplate>
                                                    </asp:Repeater>
                                                </ul>
                                            </div>
                                        </div>

                                        </ItemTemplate></asp:Repeater>
                                    </div>
                                 
                                </div>

                                
                            </div>
                        </div>
                    </div>
                </section>
              
		<section  class="sky-form">

       
					<h4>
                   
                    brand
                   
                    </h4>
                  
						<div class="row1 scroll-pane2">
							
							<div class="col col-4" style="max-height:250px">

                                <asp:Repeater runat="server" ID="brandrepeater" OnItemCommand="brandrepeater_ItemCommand">
                                    <ItemTemplate>

                                     <label class="checkbox"><input type="checkbox" name="checkbox"><i></i><asp:Label runat="server" ID="brandbut" Text='<%#Eval("brandname") %>'></asp:Label>
                                      <asp:Label runat="server" ID="brandbutid" Text='<%#Eval("brandid") %>' Visible="false"></asp:Label></label>

                                        <%--  <label class="filbutton">
                                        
                                            
                                                  <asp:panel runat="server" ID="i2" CssClass="i2"></asp:panel>

                                             <asp:Button runat="server" ID="catbut" Text='<%#Eval("brandname") %>' CommandArgument='<%#Eval("brandid") %>'   UseSubmitBehavior="false" ValidationGroup="none" />

                                         </label>--%>
                                    </ItemTemplate>
                                </asp:Repeater>

                               

                                																							
							</div>
						</div>
		</section>
        <section class="sky-form margin">
			<asp:Button  runat="server" ID="findbrandbut" Text="Find" ValidationGroup="none" 
                    CssClass="btn btn-info btn-block" onclick="findbrandbut_Click"/>
            </section>

		<section class="sky-form">
			<h4>colour</h4>
            
			<ul class="w_nav2">

                <asp:Repeater runat="server" ID="colorrepeater" OnItemCommand="colorrepeater_ItemCommand">


                    <ItemTemplate>

                    <li> <label class="checkbox"><input type="checkbox" name="checkbox"><i></i><a class="co" href="#" style="background-color:<%# Eval("color")%>" title="<%# Eval("color")%>"></a>
                    
                    </label>
                    &nbsp;</li>
                     

                    </ItemTemplate>
                </asp:Repeater>

                     


               
			


             


			</ul>


		</section>

         <section class="sky-form margin">
			<asp:Button  runat="server" ID="findcolorbut" Text="Find" ValidationGroup="none" 
                    CssClass="btn btn-info btn-block" onclick="findcolorbut_Click"/>
            </section>

                <section class="sky-form" style="display:none">
                    <h4>
                        discount                <div class="row1 scroll-pane">
                        <div class="col col-4">
                            <label class="radio">
                                <input type="radio" name="radio" checked=""><i></i>60 % and above</label>
                            <label class="radio">
                                <input type="radio" name="radio"><i></i>50 % and above</label>
                            <label class="radio">
                                <input type="radio" name="radio"><i></i>40 % and above</label>
                        </div>
                        <div class="col col-4">
                            <label class="radio">
                                <input type="radio" name="radio"><i></i>30 % and above</label>
                            <label class="radio">
                                <input type="radio" name="radio"><i></i>20 % and above</label>
                            <label class="radio">
                                <input type="radio" name="radio"><i></i>10 % and above</label>
                        </div>
                    </div>
                </section>
            </div>
