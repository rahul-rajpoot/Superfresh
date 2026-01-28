using System;
using System.Collections.Generic;
//using System.Linq;
using System.Web;

/// <summary>
/// Summary description for Enums
/// </summary>
public class Enums
{
	public Enums()
	{
		//
		// TODO: Add constructor logic here
		//
	}
    public enum SubCategory
    {
        UniversityEmployee = 11205,
        Defence = 11206,
        General = 11202,
    }
    public enum PaymentMode
    {
        Draft = 10701,
        Cash = 10702,
        MixMode = 10703,
        PayOrder = 10704,
    }
    public enum PaymentType
    {
        SemesterFee = 37,
        Examfee = 38,
    }
    public enum FeeType
    {
        SemesterFee = 11601,
        ExamFee = 11602,
        LateFine = 11603,
        ReAppear = 11604,
        InternalAssessment = 11605,
    }
    public enum ObjectType
    {
        Student = 10801,
        Employee = 10802,
        Institute = 10803,
        University = 10805,
    }

    public enum RoleType
    {
        SuperAdmin = 11001,
        InstituteAdmin = 11002,
        UniversityAdmin = 11003,
        UniversityExamination = 11004,
        DataEntryOperator = 11005,
    }

    public enum AddressType
    {
        Street = 9,
        Mailing = 10,
        Permanent = 42,
    }
    public enum CourseType
    {
        Semester = 1,
        Part = 1,
    }
    /********* Added By Deepak Shukla For Getting Category*************/
    public enum Category
    {
        General = 10201,
        BC = 10204,
        SC = 10202,
        ST = 10203,
        Minorities = 10205,
    }
    /******************End*********************************************/
    public enum LookupTypes
    {
        Session = -8,
        Board = -7,
        User = -6,
        ExamCenter = -5,
        Branch = -4,
        Course = -3,
        Institute = -1,
        MaritalStatusType = 1,
        CategoryType = 2,
        AddressType = 3,
        OccupationType = 4,
        Qualification = 6,
        PaymentMode = 7,
        PaymentType = 16,
        ObjectType = 8,
        ExaminationType = 9,
        UsersType = 10,
        DomiclieType = 11,
        SubCategoryType = 12,
        AreaType = 13,
        IncomeRangeType = 14,
        InFavourOfType = 15,
        FeeType = 16,
        RoleType = 17,
        State = 18,
        City = 19,
        Bank = 20
    }  

}