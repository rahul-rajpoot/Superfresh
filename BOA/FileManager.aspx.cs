using System;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Web.UI.HtmlControls;
using System.IO;
using System.Data;
using System.Data.OleDb;

namespace FileUpload
{
	/// <summary>
	/// Summary description for WebForm1.
	/// </summary>
	public class WebForm1 : System.Web.UI.Page
	{
        getdata gdata = new getdata();
        DataUtility objDUT = new DataUtility();
		protected HtmlInputFile filMyFile;
 
		protected System.Web.UI.WebControls.Button cmdSend;
        protected System.Web.UI.WebControls.TextBox txttitle;
         protected System.Web.UI.WebControls.TextBox txtname;
        protected System.Web.UI.WebControls.TextBox txtUrls;
        protected System.Web.UI.WebControls.PlaceHolder errorT;
        protected System.Web.UI.HtmlControls.HtmlInputCheckBox ch;


        override protected void OnInit(EventArgs e)
		{
			InitializeComponent();
			base.OnInit(e);
		}

		private void InitializeComponent()
		{    
			this.Load += new System.EventHandler(this.Page_Load);
			this.cmdSend.Click += new System.EventHandler(this.cmdSend_Click);
		}

		private void Page_Load(object sender, System.EventArgs e)
		{
		 
		}

		// Processes click on our cmdSend button
		private void cmdSend_Click(object sender, System.EventArgs e)
		{
            // Check to see if file was uploaded
            if (filMyFile.PostedFile != null)
            {
                // Get a reference to PostedFile object
                HttpPostedFile myFile = filMyFile.PostedFile;

                // Get size of uploaded file
                int nFileLen = myFile.ContentLength;

                // make sure the size of the file is > 0
                if (nFileLen > 0)
                {
                    // Allocate a buffer for reading of the file
                    byte[] myData = new byte[nFileLen];

                    // Read uploaded file from the Stream
                    myFile.InputStream.Read(myData, 0, nFileLen);

                    // Create a name for the file to store
                    string strFilename = Path.GetFileName(myFile.FileName);
                    // Write data into a file
                    WriteToFile(Server.MapPath("~/Uploads/"+ strFilename ), ref myData);
                    // Store it in database
                   WriteToDB(strFilename, myFile.ContentType, ref myData);
                   
 
 
                }
            }
		}

		// Writes file to current folder
		private void WriteToFile(string strPath, ref byte[] Buffer)
		{
			// Create a file
			FileStream newFile = new FileStream(strPath, FileMode.Create);

			// Write data to the file
			newFile.Write(Buffer, 0, Buffer.Length);

			// Close file
			newFile.Close();
            
		}
       

        private void WriteToDB(string strName, string strType, ref byte[] Buffer)
        {

            string url = strName;
            string name =  txtname.Text == "" ?   strName : txtname.Text;
            string title = txttitle.Text == "" ? strName : txttitle.Text;
            Boolean a = ch.Checked == true ? true:false;
            
            if (txtUrls.Text != "")
            {
                url = txtUrls.Text;
            }

            try
            {
                string query = "insert into [doc_Download] (docname,docsize,updatedon,doctitle,isdeleted,url, extURL) values ('" + name + "','" + Buffer.Length + "','" + DateTime.Now.ToShortDateString() + "','" + title + "',0,'" + url + "','"+ a +"')";
                int res = objDUT.ExecuteSql(query);
                if (res > 0)
                {
      
                }
            }

            catch (Exception ex)
            {
                throw;

            }
    

             
        }

 
 
	}
}
