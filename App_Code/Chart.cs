using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.IO;
using System.Data;
using System.Data.SqlClient;
using System.Xml;

/// <summary>
/// Summary description for Chart
/// </summary>
public   class Chart
{
    static DataUtility objDUT = new DataUtility();
	public Chart()
	{
		//
		// TODO: Add constructor logic here
		//
	}
    public static void JoiningChart()
    {

        /*
         * //string StrQuery = @"Select top 10  Convert(varchar, Datepart(dd,regdate))+' '+ left ( Convert(varchar ,datename(mm,regdate)),3) + ' '+ Convert(varchar,year(regdate)) as 'Date' , Count(regno) as 'Member'  from member_master where year(regdate) = year(getdate())  group by Datepart(dd,regdate) , datename(mm,regdate) , year(regdate) order by    datename(mm,regdate) desc";
         * Which Date Join member Display only Date other Date Not Display
         * */

        string StrQuery = @"
  
 Select Convert(varchar, Datepart(dd, td.date)) date1,   Convert(varchar ,month(td.date),3) as montha   , Convert(varchar, Datepart(dd, td.date))+' '+ left ( Convert(varchar ,datename(mm,td.date)),3) + ' '+ Convert(varchar,year(td.date)) as 'Date' ,
 Count(mm.regno) as 'Member'  from temjoinDate td left outer join Member_master mm on Convert(date ,td.Date , 111) = Convert(Date, mm.regdate , 111)
 where td.date  between convert(date , getdate()-12, 111) and  convert(date , getdate(), 111)  
 Group by Convert(Date , mm.regdate , 111) , Datepart(dd,td.Date) , datename(mm,td.date) , month(td.date) , year(td.date) order by month(td.date), Datepart(dd,td.Date)   asc ";
 
        DataTable recorddt = objDUT.GetDataTable(StrQuery);
        // Create a new file in Data Folder
        string path = HttpContext.Current.Server.MapPath(@"~\Data\");
        XmlTextWriter textWriter = new XmlTextWriter(path + "Memberdata.xml", null);
        // Opens the document => Start
        textWriter.WriteStartDocument();
        // Write comments
        textWriter.WriteWhitespace("\n");
        textWriter.WriteComment("Categories Element View on X Axis");
        textWriter.WriteWhitespace("\n");
        textWriter.WriteStartElement("Chart");   // Chart Start
        textWriter.WriteWhitespace("\n");
        textWriter.WriteStartElement("categories");   // Categories Start
        textWriter.WriteWhitespace("\n");
        for (int i = 0; i < recorddt.Rows.Count; i++)
        {
            // Write next element
            textWriter.WriteStartElement("item", "");
            textWriter.WriteString(recorddt.Rows[i]["Date"].ToString());
            textWriter.WriteEndElement();
            textWriter.WriteWhitespace("\n");
        }
        textWriter.WriteEndElement();  // Categories End
        textWriter.WriteWhitespace("\n");
        textWriter.WriteStartElement("series");   // Series Start
        textWriter.WriteWhitespace("\n");
        textWriter.WriteComment("Name Elemnet use for Title");
        textWriter.WriteWhitespace("\n");
        textWriter.WriteStartElement("name", ""); // Name start 
        textWriter.WriteString("Join Member");
        textWriter.WriteEndElement();  // Name End
        textWriter.WriteWhitespace("\n");
        textWriter.WriteComment("Data Element View on Y Axis No of Member");
        textWriter.WriteWhitespace("\n");
        textWriter.WriteStartElement("data");   // Series Start
        textWriter.WriteWhitespace("\n");
        for (int i = 0; i < recorddt.Rows.Count; i++)
        {
            // Write next element
            textWriter.WriteStartElement("point", "");
            textWriter.WriteString(recorddt.Rows[i]["member"].ToString());
            textWriter.WriteEndElement();
            textWriter.WriteWhitespace("\n");
        }
        textWriter.WriteEndElement();  // Series End
        textWriter.WriteEndElement();  // Series End
        textWriter.WriteWhitespace("\n");
        textWriter.WriteEndDocument(); // Chart End
        // close writer
        textWriter.Close();
    }
}

 