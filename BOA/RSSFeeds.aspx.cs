using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Web.Services;
using System.Data.SqlClient;
using System.Data;
using System.Web.UI.HtmlControls;
using System.Configuration;
public partial class BOA_RSSFeeds : System.Web.UI.Page
{
    DataUtility objDUT = new DataUtility();
    SqlDataReader sdr;
    SqlConnection con = new SqlConnection(ConfigurationManager.AppSettings["ConnectionString"].ToString());
    SqlCommand com = new SqlCommand();
    int result1, result2, finalResult;
    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack)
        {
            bindrep();
            bindchannel();
        }
    }

    public void bindrep()
    {


        string str = "Select  Title,Description,Link,PublishedDate from feeds";
        DataTable dtt = objDUT.GetDataTable(str);
        if (dtt.Rows.Count > 0)
        {
            repeater1.DataSource = dtt;
            repeater1.DataBind();

        }




    }

    protected DateTime dateformat1(string str)
    {

        string[] str1;

        str1 = str.Split('/');

        return Convert.ToDateTime(str1[1] + "/" + str1[0] + "/" + str1[2]);

    }

    protected void btn1_Click(object sender, EventArgs e)
    {

        try
        {
            com = new SqlCommand();
            com.CommandText = "Insert INTO feeds(Title,Description,Link,PublishedDate,ChannelId) values(@Title,@Description,@Link,@PublishedDate,@channelid)";
     
            com.Parameters.AddWithValue("@Title", txttitles.Text.Trim());
            com.Parameters.AddWithValue("@Description", txtdescption.Text.Trim());
            com.Parameters.AddWithValue("@Link", txtlink.Text.Trim());
            com.Parameters.AddWithValue("@PublishedDate",DateTime.Now);
            com.Parameters.AddWithValue("@channelid", dropchannel.SelectedValue);
            com.Connection = con;
            con.Open();

            result1 = com.ExecuteNonQuery();
           
                if (result1 > 0)
                {

                    errorDiv.Style.Add("display", "");
                    lblErrorText.Text = "<Strong>* </strong>Insert Sucessfully.!!";

                }
                else
                {
                    errorDiv.Style.Add("display", "");
                    lblErrorText.Text = "<Strong>* Sorry </strong>Insert did not  Sucessfully.!!.!!";

                }

            
        }
        catch (Exception ex)
        {

        }
        finally
        {
            con.Close();
        }
        bindrep();
    }




    protected void btnchannel_Click(object sender, EventArgs e)
    {

        try
        {
            com = new SqlCommand();
            com.CommandText = "Insert INTO channel(Title,Description,Link,Copyright) values(@title,@description,@link,@Copyright)";
            //com.Parameters.AddWithValue("@id", 1);
            com.Parameters.AddWithValue("@title", txttitle.Text.Trim());
            com.Parameters.AddWithValue("@description", txtdesc.Text.Trim());
            com.Parameters.AddWithValue("@link", txtlink1.Text.Trim());
            com.Parameters.AddWithValue("@Copyright", txtpubishdate.Text.Trim());

            com.Connection = con;
            con.Open();

            result2 = com.ExecuteNonQuery();
            if (result2 > 0)
            {

                
                errorDiv.Style.Add("display", "");
                lblErrorText.Text = "<Strong>*</strong>Insert Sucessfully.!!";
            }
            else
            {
                errorDiv.Style.Add("display", "");
                lblErrorText.Text = "<Strong>* Sorry </strong>Insert did not  Sucessfully.!!.!!";

            }

        }


        catch (Exception ex)
        {
        }
        finally
        {
            con.Close();
        }
    }


    private void bindchannel()
    {
        DataTable dtCat = objDUT.GetDataTable("select Id,description from Channel");
        dropchannel.DataSource = dtCat;
        dropchannel.DataTextField = "description";
        dropchannel.DataValueField = "Id";
        dropchannel.DataBind();

        ListItem li = new ListItem("--Select Channel--", "0");
        dropchannel.Items.Insert(0, li);

    }
}
     




 
 