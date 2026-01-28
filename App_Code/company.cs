using System;
using System.Collections.Generic;
using System.Text;
[Serializable()]
public class Company
{
        public int comID { get; set; }
        public string comName { get; set; }
        public string comAddress { get; set; }
        public string comEmail { get; set; }
        public string comLogo { get; set; }
        public string comPhone { get; set; }
        public string comMobile { get; set; }
        public string comSenderEmail { get; set; }
        public string comSenderEmailPass { get; set; }
        public string comEmailHost { get; set; }
        public string invoicePrefix { get; set; }
        public bool IsActive { get; set; }
        public List<Employee> Employees { get; set; }
       
}
