<%@ Control Language="C#" AutoEventWireup="true" CodeFile="ComboFilter.ascx.cs" Inherits="UserControls_ComboFilter" %>
 <div class="w_sidebar">
                <section class="sky-form" style="display:none">
                    <h4>
                        categories</h4>
                    <div class="row1 scroll-pane">
                        <div class="col col-4">
                            <div class="catsub">
                                
                                <div class="panel-group" id="accordion">
                                    <div class="panel panel-default">

                                    <asp:Repeater runat="server" ID="categoryrepeater">
                                    
                                    
                                    <ItemTemplate>
                                        <div class="panel-heading">
                                            <h4 class="panel-title">
                                                <span class="showcontent glyphicon glyphicon-plus"></span><a data-toggle="collapse"
                                                    data-parent="#accordion" href="#<%#Eval("categoryid") %>" class="subcatcontshow"><%#Eval("categoryname") %>
                                                   
                                                    </a>
                                            </h4>
                                        </div>

                                        
                                        <div id="<%#Eval("categoryid") %>" class="panel-collapse collapse ">
                                            <div class="panel-body">
                                                <ul class="list-unstyled subcatcontul">
                                                <asp:Repeater runat="server" ID="subcatrepeater">

                                                <ItemTemplate>
                                                
                                                    <li><%#Eval("categoryname") %> </li>
                                                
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
              
		<section  class="sky-form" style="display:none">

       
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

        <section class="sky-form margin" style="display:none">
			<asp:Button  runat="server" ID="findbrandbut" Text="Find" ValidationGroup="none" 
                    CssClass="btn btn-info btn-block" onclick="findbrandbut_Click"/>
            </section>

		<section class="sky-form" style="display:none">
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



        <section class="sky-form" >
                    <h4>
                        Combo</h4> 
                        
                                      <div class="row1 scroll-pane">
                        <div class="col col-4">

                         <asp:Repeater runat="server" ID="combonamerepeater">
                                    
                                    
                                    <ItemTemplate>

                                   
                            <label class="radio text-capitalise">

                            <a href="<%#Eval("url")%>">
                                <input type="radio" name="radio"><i></i><%#Eval("name")%></a></label>

                                </ItemTemplate>
                                </asp:Repeater>
                          
                        </div>
                        
                    </div>
                </section>
         

                <section class="sky-form">
                    <h4>
                        Price 
                        </h4>
                        
                        
                          <div class="row1 scroll-pane">
                        <div class="col col-4">
                           <asp:Repeater runat="server" ID="combomrprepeater">
                                    
                                    
                                    <ItemTemplate>
                            <label class="radio text-capitalise">
                                <input type="radio" name="radio"><i></i><%#Eval("mrp")%></label>

                                </ItemTemplate>
                                </asp:Repeater>
                        </div>
                        
                    </div>
                </section>

             
            </div>