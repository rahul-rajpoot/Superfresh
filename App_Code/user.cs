using System;
using System.Collections.Generic;
using System.Text;
[Serializable()]
    public class User
    {
        public int UserID { get; set; }
        public int AssociatedToID { get; set; }
        public int AssociationID { get; set; }
        public string UserName { get; set; }
        public string Password { get; set; }
        public int RoleID { get; set; }
        public bool IsActive { get; set; }
        public bool IsDeleted { get; set; }
        public int CreatedByID { get; set; }
        public DateTime CreatedOn { get; set; }
        public int ModByID { get; set; }
        public DateTime ModOn { get; set; }
        public int brid { get; set; }
        public int comid { get; set; }
        public List<Employee> Employees { get; set; }
        public string EID { get; set; }
    }

public class UserGroup
{
    public int ugid { get; set; }
    public String GroupName { get; set; }
    public Decimal discountPer { get; set; }
    public int isActive { get; set; }
}

public class UserGroupPackageDis
{
    public int ugid { get; set; }
    public String GroupName { get; set; }
    public Decimal ProDiscountPer { get; set; }
    public String kitCode { get; set; }
    public Decimal PackDiscount { get; set; }
    public int isActive { get; set; }
    public Int64 regNo { get; set; }
    public String LoginID { get; set; }
    public String Name { get; set; }
    public Int32 KUG { get; set; }
}
