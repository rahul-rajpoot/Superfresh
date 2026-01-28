using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

public partial class BOA_CompanyMailformat : System.Web.UI.Page
{
    DataUtility objDUT = new DataUtility();
    Utility objUT = new Utility();
    string comsid, headermessage;
    protected void Page_Load(object sender, EventArgs e)
    {
        IndianTime ObjIndia=new IndianTime();

        datee.Text = IndianTime.GetIndianTime().ToString();
        if (!IsPostBack)
        {
            comsid = Request.QueryString["id"];
           
               switch (comsid) {
                case "1":
                       ltrljoining.Visible = true;
                       
                       joining();
                    break;
                case "2":
                    ltrlforgate_pass.Visible = true;
                   
                    forgetpass();
                    break;
                case "3":
                    ltrlPurchage.Visible = true;
                  
                    purchage();
                    break;
                case "4":
                    ltrlconfirmationorder.Visible = true;
                   
                    confirmation();
                    break;
                case "5":
                    ltrlEnquary.Visible = true;
                   
                    enquary();
                    break;
                    // add case here               
            }
               lbltitle.Text = objDUT.GetScalar("select caption from Company_Mail_Settings where comsid='" + comsid + "'").ToString();
               txtbodymessage.Text = objDUT.GetScalar("select Body_Message from Company_Mail_Settings where comsid='" + comsid + "'").ToString();
            lblsubject.Text=objDUT.GetScalar("select subject from Company_Mail_Settings where comsid='"+comsid+"'").ToString();
            ltrlheadermessage.Text = objDUT.GetScalar("select Header_message from Company_Mail_Settings where comsid='" + comsid + "'").ToString();
        }   
    }
    public void joining()
    {
       
        ltrljoining.Text = @"<table bgcolor='white' width='30%' border='0' font='' face='verdana'>                                                   
                                                      
                                                              <tr><td ><br /></td></tr>
                                                        <tr>
                                                            <td width='40%'><b>User Name</b></td>
                                                           <td width='2%'>:</td>
                                                            <td width='78%'><asp:Label ID='lblname' runat='server'>XXX</asp:Label></td>
                                                        </tr>
                                                        <tr>
                                                            <td width='40%'><b>Password</b></td>
                                                            <td width='2%'>:</td>
                                                            <td width='78%'><asp:Label ID='lbllname' runat='server'>XXXXX</asp:Label></td>
                                                        </tr>
                                                        <tr>
                                                            <td width='40%'><b>Security Pin</b></td>
                                                            <td width='2%'>:</td>
                                                            <td width='78%'><span phonenumber='1234354656' class='ClickablePhoneNumber'><asp:Label ID='lblnumber' runat='server'>XXXX</asp:Label></span></td>
                                                        </tr>
                                                                                                    
                                                </table>";

    }
    public void forgetpass()
    {
        
        ltrlforgate_pass.Text = @" <table bgcolor='white' width='30%' border='0' font='' face='verdana'>
                                                   
                                                       
                                                        <tr>
                                                            <td>
                                                                <br />
                                                            </td>
                                                        </tr>
                                                        <tr>
                                                            <td width='40%'><b>User Name</b></td>
                                                            <td width='2%'>:</td>
                                                            <td width='78%'>
                                                                <asp:Label ID='Label2' runat='server'>XXXX</asp:Label></td>
                                                        </tr>
                                                        <tr>
                                                            <td width='40%'><b>Password</b></td>
                                                            <td width='2%'>:</td>
                                                            <td width='78%'>
                                                                <asp:Label ID='Label3' runat='server'>XXXX</asp:Label></td>
                                                        </tr>                                                       
                                                      
                                                  
                                                </table>";
    }
    public void purchage()
    {
       
        ltrlPurchage.Text = @" <table class='table table-bordered table-hover' id='Table1'>
                                    <thead>
                                        <tr style='background-color: #F0F0F0'>
                                            <td colspan='2'>
                                               Order Detail's
                                            </td>
                                        </tr>
                                        <tr style='background-color: #F0F0F0'>
                                            <th>
                                                #
                                            </th>
                                           
                                            <th class='hidden-phone'>
                                                Item
                                            </th>
                                            <th class='hidden-phone'>
                                                MRP
                                            </th>
                                            <th class='hidden-phone'>
                                                Product Qty.
                                            </th>
                                            <th class='hidden-phone'>
                                                Total Amount
                                            </th>
                                            <th class='hidden-phone'>
                                                BV
                                            </th>
                                        </tr>
                                    </thead>
                                    <tbody id='Tbody1'>
                                        <tr>
                                            <td></td>                                                                             
                                            <td>XXX</td>                                       
                                            <td>XXX</td>                                     
                                            <td>XXX</td>                                       
                                            <td>XXX</td>                                        
                                            <td>XXX</td>                                  
                                        </tr>
                                        <tr>
                                            <td></td>                                                                             
                                            <td>XXX</td>                                       
                                            <td>XXX</td>                                     
                                            <td>XXX</td>                                       
                                            <td>XXX</td>                                        
                                            <td>XXX</td>                                  
                                        </tr>
                                    </tbody>                                      
                                                    <tr>
                                                   <td colspan='3' style='font-size:large;font-style:italic;color:black;'>Total</td>
                                                        <td style='font-style:italic;color:black'>XXX</td>
                                                        <td style='font-style:italic;color:black'>XXX</td>
                                                        <td style='font-style:italic;color:black'>XXX</td>
                                                     </tr> 
                                </table>";
    }
    public void confirmation()
    {
       
        ltrlconfirmationorder.Text = @"  <table class='table table-bordered table-hover' id='Table3'>
                                    <thead>
                                        <tr style='background-color: #F0F0F0'>
                                            <td colspan='3'>
                                              Confirmation Order Detail's
                                            </td>
                                        </tr>
                                        <tr style='background-color: #F0F0F0'>
                                            <th>
                                                #
                                            </th>
                                           
                                            <th class='hidden-phone'>
                                                Item
                                            </th>
                                            <th class='hidden-phone'>
                                                MRP
                                            </th>
                                            <th class='hidden-phone'>
                                                Product Qty.
                                            </th>
                                            <th class='hidden-phone'>
                                                Total Amount
                                            </th>
                                            <th class='hidden-phone'>
                                                BV
                                            </th>
                                        </tr>
                                    </thead>
                                    <tbody id='Tbody3'>
                                        <tr>
                                            <td></td>                                                                             
                                            <td>XXX</td>                                       
                                            <td>XXX</td>                                     
                                            <td>XXX</td>                                       
                                            <td>XXX</td>                                        
                                            <td>XXX</td>                                  
                                        </tr>
                                        <tr>
                                            <td></td>                                                                             
                                            <td>XXX</td>                                       
                                            <td>XXX</td>                                     
                                            <td>XXX</td>                                       
                                            <td>XXX</td>                                        
                                            <td>XXX</td>                                  
                                        </tr>
                                    </tbody>
                                       
                                                    <tr>
                                                   <td colspan='3' style='font-size:large;font-style:italic;color:black;'>Total</td>
                                                        <td style='font-style:italic;color:black'>XXX</td>
                                                        <td style='font-style:italic;color:black'>XXX</td>
                                                        <td style='font-style:italic;color:black'>XXX</td>
                                                     </tr> 

                                </table>";

    }
    public void enquary()
    {
       
        ltrlEnquary.Text = @" <table bgcolor='white' width='30%' border='0' font='' face='verdana'>
                                                    <tbody>
                                                        
                                                        <tr>
                                                            <td>
                                                                <br />
                                                            </td>
                                                        </tr>
                                                        <tr>
                                                            <td width='40%'><b>First Name</b></td>
                                                            <td width='2%'>:</td>
                                                            <td width='78%'>
                                                                <asp:Label ID='Label23' runat='server'>XXX</asp:Label></td>
                                                        </tr>
                                                        <tr>
                                                            <td width='40%'><b>Last Name</b></td>
                                                            <td width='2%'>:</td>
                                                            <td width='78%'>
                                                                <asp:Label ID='Label24' runat='server'>XXXXX</asp:Label></td>
                                                        </tr>
                                                        <tr>
                                                            <td width='40%'><b>Phone Number</b></td>
                                                            <td width='2%'>:</td>
                                                            <td width='78%'><span phonenumber='1234354656' class='ClickablePhoneNumber'>
                                                                <asp:Label ID='Label25' runat='server'>XXXX</asp:Label></span></td>
                                                        </tr>
                                                        <tr>
                                                            <td width='40%'><b>E-Mail ID</b></td>
                                                            <td width='2%'>:</td>
                                                            <td width='78%'><span email='sushil@gmail.com' class='clickable ClickableEmail inactive'>
                                                                <asp:Label ID='Label26' runat='server'>XXXXX</asp:Label></span></td>
                                                        </tr>
                                                        <tr>
                                                            <td width='40%'><b>Message</b></td>
                                                            <td width='2%'>:</td>
                                                            <td width='78%'>
                                                                <asp:Label ID='Label27' runat='server'>XXXXX</asp:Label></td>
                                                        </tr>
                                                    </tbody>
                                                </table>";
    }
}