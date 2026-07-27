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
    public partial class EmpAttendanceDetails : System.Web.UI.Page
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
            DataTable dt = fnx.DataFetchinginTable("SELECT TEACHER_ID, TEACHER_NAME FROM ADD_TEACHERS_TABLE");
            ddlTeacher.DataSource = dt;
            ddlTeacher.DataTextField = "TEACHER_NAME";
            ddlTeacher.DataValueField = "TEACHER_ID";
            ddlTeacher.DataBind();
        }

        protected void ddlTeacher_SelectedIndexChanged(object sender, EventArgs e)
        {
            btnShow.Enabled = true;
        }

        protected void btnShow_Click(object sender, EventArgs e)
        {
            try
            {
                if (txtMonth.Text == string.Empty)
                {
                    lblMsg.Text = "Please Select Month!!!";
                    lblMsg.CssClass = "alert alert-success";
                }
                else
                {
                    DataTable dt = fnx.DataFetchinginTable(@"SELECT ROW_NUMBER() OVER (ORDER BY (SELECT 1)) AS [SR.NO], TA.TEACHER_ID, T.TEACHER_NAME, TA.TEACH_ATTEND_STATUS, TA.TEACH_ATTEND_DATE
                                                        FROM ADD_TEACHERS_ATTENDANCE_TABLE TA INNER JOIN ADD_TEACHERS_TABLE T ON (TA.TEACHER_ID = T.TEACHER_ID)
                                                        WHERE DATEPART(YEAR, TEACH_ATTEND_DATE) = '" + Convert.ToDateTime(txtMonth.Text).Year + "' AND DATEPART(MONTH, TEACH_ATTEND_DATE) = '" + Convert.ToDateTime(txtMonth.Text).Month + "' AND TA.TEACHER_ID = '" + ddlTeacher.SelectedValue + "'");
                    gvTeacherAttendanceDetails.DataSource = dt;
                    gvTeacherAttendanceDetails.DataBind();
                }
            }
            catch (Exception ex)
            {
                Response.Write("<script> alert('" + ex.Message + "') </script>");
            }
        }
    }
}