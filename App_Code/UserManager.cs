using System;
using System.Data;
using System.Data.SqlClient;
using System.Collections.Generic;
using System.Text;
//using BusinessObjects.Entity;
//using BusinessObjects.Data;

    public class UserManager
    {
        public UserManager() { }

        public int SaveUserInformation(User objUser)
        {
            int returnValue = 0;
            try
            {
                
                UserAccess objUserAccess = new UserAccess();
                returnValue = objUserAccess.SaveUserInformation(objUser);
            }
            catch (Exception ex)
            {
                throw ex;
            }
            return returnValue;
        }

        public User GetUserDetails(string UserName, string Password)
        {
            try
            {
                DataTable dtUserDetails = new DataTable();
                UserAccess objUserAccess = new UserAccess();
                dtUserDetails = objUserAccess.AuthenticateUser(UserName, Password);
                User user = null;
                
                foreach (DataRow dr in dtUserDetails.Rows)
                {
                    user = new User();
                    user.UserID = Convert.ToInt32(dr["UserID"].ToString());
                    user.AssociatedToID = Convert.ToInt32(dr["AssociatedToID"].ToString());
                    user.AssociationID = Convert.ToInt32(dr["Eid"].ToString());
                    user.UserName = dr["UserName"].ToString();
                    user.RoleID = Convert.ToInt32(dr["RoleID"].ToString());
                    user.IsActive = Convert.ToBoolean(dr["IsActive"].ToString());
                    user.brid = Convert.ToInt32(dr["Brid"].ToString());
                    user.comid = Convert.ToInt32(dr["companyid"].ToString());

                }
                return user;
            }
            catch (Exception ex)
            {
                throw ex;
            }
        }
        public Company GetCompanyDetails(string comName, int comID)
        {
            try
            {
                DataTable dtUserDetails = new DataTable();
                UserAccess objUserAccess = new UserAccess();
                dtUserDetails = objUserAccess.getCompanyDetails(comName, comID);
                Company company = null;
                foreach (DataRow dr in dtUserDetails.Rows)
                {
                    company = new Company();
                    company.comID = Convert.ToInt32(dr["companyID"].ToString());
                    company.comName = dr["comName"].ToString();
                    company.comAddress = dr["comAddress"].ToString();
                    company.comEmail = dr["comEmail"].ToString();
                    company.comMobile = dr["comMobile"].ToString();
                    company.comPhone = dr["comPhone"].ToString();
                    company.comEmailHost = dr["comEmailHost"].ToString();
                    company.comEmailHost = dr["comEmailHost"].ToString();
                    company.comSenderEmail = dr["comSenderEmail"].ToString();
                    company.comSenderEmailPass = dr["comSenderEmailPass"].ToString();
                    company.IsActive =Convert.ToBoolean(dr["isActive"].ToString());
                }
                return company;
            }
            catch (Exception ex)
            {
                throw ex;
            }
        }
    }
