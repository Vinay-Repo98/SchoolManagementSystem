using SchoolManagementSystem.Models;
using System;
using System.Collections.Generic;
using System.Data;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace SchoolManagementSystem.UserControls
{
    public partial class StudentAttendanceDetails : System.Web.UI.UserControl
    {
        CommonFn.CommonFnx fnx = new CommonFn.CommonFnx();

        protected void Page_Load(object sender, EventArgs e)
        {
            //if (Session["admin"] == null)
            //{
            //    Response.Redirect("../Login.aspx");
            //}
            
            if (!IsPostBack)
            {
                GetClassList();
            }
        }

        private void GetClassList()
        {
            DataTable dt = fnx.DataFetchinginTable("SELECT CLASS_ID, CLASS_NAME FROM ADD_CLASS_TABLE");
            ddlClass.DataSource = dt;
            ddlClass.DataTextField = "CLASS_NAME";
            ddlClass.DataValueField = "CLASS_ID";
            ddlClass.DataBind();
        }

        protected void ddlClass_SelectedIndexChanged(object sender, EventArgs e)
        {
            DataTable dt = fnx.DataFetchinginTable("SELECT SUBJECT_ID, SUBJECT_NAME FROM ADD_SUBJECT_TABLE WHERE CLASS_ID = '" + ddlClass.SelectedValue + "'");
            ddlSubject.DataSource = dt;
            ddlSubject.DataTextField = "SUBJECT_NAME";
            ddlSubject.DataValueField = "SUBJECT_ID";
            ddlSubject.DataBind();
        }

        protected void btnShowAttendance_Click(object sender, EventArgs e)
        {
            try
            {
                if (ddlClass.SelectedIndex != 0)
                {
                    DataTable dt = new DataTable();

                    if (ddlSubject.SelectedIndex == 0)
                    {
                        dt = fnx.DataFetchinginTable(@"SELECT ROW_NUMBER() OVER (ORDER BY (SELECT 1)) AS [SR.NO], S.STUDENT_NAME, SA.STU_ROLLNO, SA.STU_ATTEND_STATUS, SA.STU_ATTEND_DATE 
                                                    FROM ADD_STUDENTS_ATTENDANCE_TABLE SA INNER JOIN ADD_STUDENTS_TABLE S ON (SA.STU_ROLLNO = S.STUDENT_ROLLNO)
                                                    WHERE SA.CLASS_ID = '" + ddlClass.SelectedValue + "' AND SA.STU_ROLLNO = '" + txtRollNo.Text.Trim() + "' " +
                                                    " AND DATEPART(YEAR, SA.STU_ATTEND_DATE) = '" + Convert.ToDateTime(txtMonth.Text).Year + "' AND DATEPART(MONTH, SA.STU_ATTEND_DATE) = '" + Convert.ToDateTime(txtMonth.Text).Month + "'");
                    }
                    else
                    {
                        dt = fnx.DataFetchinginTable(@"SELECT ROW_NUMBER() OVER (ORDER BY (SELECT 1)) AS [SR.NO], S.STUDENT_NAME, SA.STU_ROLLNO, SA.STU_ATTEND_STATUS, SA.STU_ATTEND_DATE 
                                                    FROM ADD_STUDENTS_ATTENDANCE_TABLE SA INNER JOIN ADD_STUDENTS_TABLE S ON (SA.STU_ROLLNO = S.STUDENT_ROLLNO)
                                                    WHERE SA.CLASS_ID = '" + ddlClass.SelectedValue + "' AND SA.SUBJECT_ID = '" + ddlSubject.SelectedValue + "' AND SA.STU_ROLLNO = '" + txtRollNo.Text.Trim() + "' " +
                                                    " AND DATEPART(YEAR, SA.STU_ATTEND_DATE) = '" + Convert.ToDateTime(txtMonth.Text).Year + "' AND DATEPART(MONTH, SA.STU_ATTEND_DATE) = '" + Convert.ToDateTime(txtMonth.Text).Month + "'");
                    }

                    if (dt.Rows.Count > 0)
                    {
                        gvStudentAttendanceDetails.DataSource = dt;
                        gvStudentAttendanceDetails.DataBind();
                        lblMsg.Text = "Attendance Details Fetched Successfully!!!";
                        lblMsg.CssClass = "alert alert-success";
                    }
                    else
                    {
                        gvStudentAttendanceDetails.DataSource = null;
                        gvStudentAttendanceDetails.DataBind();
                        lblMsg.Text = "No Records Found!!!";
                        lblMsg.CssClass = "alert alert-danger";
                    }
                    
                }
                else
                {
                    lblMsg.Text = "Please Select Class!!!";
                    lblMsg.CssClass = "alert alert-danger";
                }
            }
            catch (Exception ex)
            {
                Response.Write("<script> alert('" + ex.Message + "'); </script>");
            }
        }
    }
}