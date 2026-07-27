using SchoolManagementSystem.Models;
using System;
using System.Collections.Generic;
using System.Data;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace SchoolManagementSystem.AdminPanel
{
    public partial class EmployeeAttendance : System.Web.UI.Page
    {
        CommonFn.CommonFnx fnx = new CommonFn.CommonFnx();

        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["admin"] == null)
            {
                Response.Redirect("../Login.aspx");
            }
            else
            {
                if (!IsPostBack)
                {
                    GetTeachersList();
                }
            }
        }

        private void GetTeachersList()
        {
            DataTable dt = fnx.DataFetchinginTable(@"SELECT ROW_NUMBER() OVER (ORDER BY (SELECT 1)) AS [SR.NO], T.TEACHER_ID, T.TEACHER_NAME, T.TEACHER_MOBILE, T.TEACHER_EMAILID 
                                                    FROM ADD_TEACHERS_TABLE T LEFT JOIN ADD_TEACHERS_ATTENDANCE_TABLE TA ON (T.TEACHER_ID = TA.TEACHER_ID)
                                                    WHERE TA.TEACHER_ID IS NULL");
            gvTeacherAttendance.DataSource = dt;
            gvTeacherAttendance.DataBind();
        }

        protected void btnMarkAttendance_Click(object sender, EventArgs e)
        {
            try
            {
                if (gvTeacherAttendance.Rows.Count > 0)
                { 
                    int status = 0;

                    foreach (GridViewRow row in gvTeacherAttendance.Rows)
                    {
                        RadioButton rdbPresent = (RadioButton)row.FindControl("rbPresent");
                        RadioButton rdbAbsent = (RadioButton)row.FindControl("rbAbsent");

                        int teacherId = Convert.ToInt32(row.Cells[1].Text);

                        if (rdbPresent.Checked)
                        {
                            status = 1;
                        }
                        else if (rdbAbsent.Checked)
                        {
                            status = 0;
                        }

                        fnx.DataFetchingQuery("INSERT INTO ADD_TEACHERS_ATTENDANCE_TABLE VALUES ('" + teacherId + "', '" + status + "', '" + DateTime.Now.ToString("yyyy/MM/dd") + "')");
                        lblMsg.Text = "Attendance Marked Successfully!!!";
                        lblMsg.CssClass = "alert alert-success";
                    }

                    GetTeachersList();
                }
                else
                {
                    lblMsg.Text = "Attendance Already Marked Successfully for Today!!!";
                    lblMsg.CssClass = "alert alert-danger";
                }
            }
            catch (Exception ex)
            {
                Response.Write("<script> alert('" + ex.Message + "') </script>");
            }
        }

        protected void liveTimer_Tick(object sender, EventArgs e)
        {
            lblTimer.Text = DateTime.Now.ToString();
        }
    }
}