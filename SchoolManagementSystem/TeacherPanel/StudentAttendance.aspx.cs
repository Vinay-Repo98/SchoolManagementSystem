using SchoolManagementSystem.Models;
using System;
using System.Collections.Generic;
using System.Data;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace SchoolManagementSystem.TeacherPanel
{
    public partial class StudentAttendance : System.Web.UI.Page
    {
        CommonFn.CommonFnx fnx = new CommonFn.CommonFnx();

        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["teacher"] == null)
            {
                Response.Redirect("../Login.aspx");
            }
            else
            {
                if (!IsPostBack)
                {
                    GetClassList();
                }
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

        protected void btnShow_Click(object sender, EventArgs e)
        {
            if ((ddlClass.SelectedIndex == 0 && ddlSubject.SelectedIndex == 0) || (ddlClass.SelectedIndex != 0 && ddlSubject.SelectedIndex == 0))
            {
                lblMsg.Text = "Please Select Class & Subject From the List!!!";
                lblMsg.CssClass = "alert alert-danger";
            }
            else
            {
                GetStudentsDetails();
            }
        }

        private void GetStudentsDetails()
        {
            DataTable dt = fnx.DataFetchinginTable(@"SELECT S.STUDENT_ID, S.STUDENT_ROLLNO, S.STUDENT_NAME, S.STUDENT_MOBILE 
                                                        FROM ADD_STUDENTS_TABLE S LEFT JOIN ADD_STUDENTS_ATTENDANCE_TABLE SA ON (S.STUDENT_ROLLNO = SA.STU_ROLLNO AND SA.STU_ATTEND_DATE >= CAST(GETDATE() AS DATE) AND SA.STU_ATTEND_DATE < DATEADD(DAY, 1, CAST(GETDATE() AS DATE)))
                                                        WHERE S.CLASS_ID = '" + ddlClass.SelectedValue + "' AND SA.STUDENT_ATTEND_ID IS NULL");

            if (dt.Rows.Count == 0)
            {
                btnMarkAttendance.Visible = false;
                gvStudentAttendance.DataSource = null;
                gvStudentAttendance.DataBind();
            }
            else
            {
                btnMarkAttendance.Visible = true;
                gvStudentAttendance.DataSource = dt;
                gvStudentAttendance.DataBind();
            }
        }

        protected void btnMarkAttendance_Click(object sender, EventArgs e)
        {
            try
            {
                int status = 0;

                foreach (GridViewRow row in gvStudentAttendance.Rows)
                {
                    RadioButton rdbPresent = (RadioButton)row.FindControl("rdbPresent");
                    RadioButton rdbAbsent = (RadioButton)row.FindControl("rdbAbsent");

                    string stuRollNo = row.Cells[2].Text.Trim();

                    if (rdbPresent.Checked)
                    {
                        status = 1;
                    }
                    else if (rdbAbsent.Checked)
                    {
                        status = 0;
                    }

                    fnx.DataFetchingQuery("INSERT INTO ADD_STUDENTS_ATTENDANCE_TABLE VALUES ('" + ddlClass.SelectedValue + "', '" + ddlSubject.SelectedValue + "', '" + stuRollNo + "', '"+ status + "', '" + DateTime.Now.ToString("yyyy/MM/dd") + "')");
                }

                lblMsg.Text = "Students Attendance Marked Successfully for Today!!!";
                lblMsg.CssClass = "alert alert-success";
                ddlClass.SelectedIndex = 0;
                ddlSubject.SelectedIndex = 0;
                GetStudentsDetails();
            }
            catch (Exception ex)
            {
                Response.Write("<script> alert('" + ex.Message + "'); </script>");
            }
        }

        protected void liveTimer_Tick(object sender, EventArgs e)
        {
            lblLiveTimer.Text = DateTime.Now.ToString();
        }
    }
}