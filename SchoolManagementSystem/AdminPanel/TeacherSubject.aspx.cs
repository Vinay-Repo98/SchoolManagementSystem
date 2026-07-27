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
    public partial class TeacherSubject : System.Web.UI.Page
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
                    GetClassList();
                    GetTeacherList();
                    GetTeacherSubjectList();
                }
            }
        }

        private void GetTeacherSubjectList()
        {
            DataTable dt = fnx.DataFetchinginTable(@"SELECT ROW_NUMBER() OVER(ORDER BY (Select 1)) AS [SR.NO], TS.TEACHERS_SUBJECT_ID, TS.CLASS_ID, C.CLASS_NAME, TS.SUBJECT_ID, S.SUBJECT_NAME, TS.TEACHER_ID, T.TEACHER_NAME " +
                " FROM ADD_TEACHERS_SUBJECT_TABLE TS INNER JOIN ADD_CLASS_TABLE C ON (TS.CLASS_ID = C.CLASS_ID) INNER JOIN ADD_SUBJECT_TABLE S ON (TS.SUBJECT_ID = S.SUBJECT_ID) INNER JOIN ADD_TEACHERS_TABLE T ON (TS.TEACHER_ID = T.TEACHER_ID)");
            gvTeacherSubject.DataSource = dt;
            gvTeacherSubject.DataBind();
        }

        private void GetTeacherList()
        {
            DataTable dt = fnx.DataFetchinginTable("SELECT TEACHER_ID, TEACHER_NAME FROM ADD_TEACHERS_TABLE");
            ddlTeacher.DataSource = dt;
            ddlTeacher.DataTextField = "TEACHER_NAME";
            ddlTeacher.DataValueField = "TEACHER_ID";
            ddlTeacher.DataBind();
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
            ddlSubject.Items.Clear();
            ddlSubject.Items.Insert(0, "Please Select");
            DataTable dt = fnx.DataFetchinginTable("SELECT SUBJECT_ID, SUBJECT_NAME FROM ADD_SUBJECT_TABLE WHERE CLASS_ID = '" + ddlClass.SelectedValue + "'");
            ddlSubject.DataSource = dt;
            ddlSubject.DataTextField = "SUBJECT_NAME";
            ddlSubject.DataValueField = "SUBJECT_ID";
            ddlSubject.DataBind();
        }

        protected void btnAdd_Click(object sender, EventArgs e)
        {
            try
            {
                DataTable dt = fnx.DataFetchinginTable("SELECT * FROM ADD_TEACHERS_SUBJECT_TABLE WHERE CLASS_ID = '" + ddlClass.SelectedValue + "' AND SUBJECT_ID = '" + ddlSubject.SelectedValue + "'");
                //  OR TEACHER_ID = '" + ddlTeacher.SelectedValue + "'

                if (dt.Rows.Count == 0)
                {
                    string query = "INSERT INTO ADD_TEACHERS_SUBJECT_TABLE VALUES ('" + ddlClass.SelectedValue + "', '" + ddlSubject.SelectedValue + "', '" + ddlTeacher.SelectedValue + "')";
                    fnx.DataFetchingQuery(query);
                    lblMsg.Text = "Subject is Assigned to the Teacher '" + ddlTeacher.SelectedItem.Text.Trim() + "' for Class '" + ddlClass.SelectedItem.Text.Trim() + "' Successfully!!!";
                    lblMsg.CssClass = "alert alert-success";
                    ddlClass.SelectedIndex = 0;
                    ddlSubject.SelectedIndex = 0;
                    ddlTeacher.SelectedIndex = 0;
                    GetTeacherSubjectList();
                }
                else
                {
                    lblMsg.Text = "Selected Subject is Already Assigned to the Teacher '" + ddlTeacher.SelectedItem.Text.Trim() + "' for Class '" + ddlClass.SelectedItem.Text.Trim() + "'!!!";
                    lblMsg.CssClass = "alert alert-danger";
                }
            }
            catch (Exception ex)
            {
                Response.Write("<script> alert('" + ex.Message + "'); </script>");
            }
        }

        protected void gvTeacherSubject_RowDataBound(object sender, GridViewRowEventArgs e)
        {
            try
            {
                if (e.Row.RowType == DataControlRowType.DataRow)
                {
                    if ((e.Row.RowState & DataControlRowState.Edit) > 0)
                    {
                        DropDownList ddlEditClass = (DropDownList)e.Row.FindControl("ddlEditClass");
                        DropDownList ddlEditSubject = (DropDownList)e.Row.FindControl("ddlEditSubject");
                        DataTable dt = fnx.DataFetchinginTable("SELECT SUBJECT_ID, SUBJECT_NAME FROM ADD_SUBJECT_TABLE WHERE CLASS_ID = '" + ddlEditClass.SelectedValue + "'");
                        ddlEditSubject.DataSource = dt;
                        ddlEditSubject.DataTextField = "SUBJECT_NAME";
                        ddlEditSubject.DataValueField = "SUBJECT_ID";
                        ddlEditSubject.DataBind();
                        //ddlEditSubject.Items.Insert(0, "Please Select");
                        int teacherSubjectId = Convert.ToInt32(gvTeacherSubject.DataKeys[e.Row.RowIndex].Value.ToString());
                        DataTable dt1 = fnx.DataFetchinginTable("SELECT TS.CLASS_ID, TS.SUBJECT_ID, S.SUBJECT_NAME FROM ADD_TEACHERS_SUBJECT_TABLE TS INNER JOIN ADD_SUBJECT_TABLE S ON (TS.SUBJECT_ID = S.SUBJECT_ID) WHERE TEACHERS_SUBJECT_ID = '" + teacherSubjectId + "'");
                        ddlEditSubject.SelectedValue = dt1.Rows[0]["SUBJECT_ID"].ToString();
                    }
                }
            }
            catch (Exception ex)
            {
                Response.Write("<script> alert('" + ex.Message + "'); </script>");
            }
        }

        protected void gvTeacherSubject_PageIndexChanging(object sender, GridViewPageEventArgs e)
        {
            gvTeacherSubject.PageIndex = e.NewPageIndex;
            GetTeacherSubjectList();
        }

        protected void gvTeacherSubject_RowCancelingEdit(object sender, GridViewCancelEditEventArgs e)
        {
            gvTeacherSubject.EditIndex = -1;
            GetTeacherSubjectList();
        }

        protected void gvTeacherSubject_RowDeleting(object sender, GridViewDeleteEventArgs e)
        {
            try
            {
                int teacherSubjectId = Convert.ToInt32(gvTeacherSubject.DataKeys[e.RowIndex].Values[0]);
                fnx.DataFetchingQuery("DELETE FROM ADD_TEACHERS_SUBJECT_TABLE WHERE TEACHERS_SUBJECT_ID = '" + teacherSubjectId + "'");
                lblMsg.Text = "Record Deleted Successfully!!!";
                lblMsg.CssClass = "alert alert-success";
                gvTeacherSubject.EditIndex = -1;
                GetTeacherSubjectList();
            }
            catch (Exception ex)
            {
                Response.Write("<script> alert('" + ex.Message + "'); </script>");
            }
        }

        protected void gvTeacherSubject_RowEditing(object sender, GridViewEditEventArgs e)
        {
            gvTeacherSubject.EditIndex = e.NewEditIndex;
            GetTeacherSubjectList();
        }

        protected void gvTeacherSubject_RowUpdating(object sender, GridViewUpdateEventArgs e)
        {
            try
            {
                GridViewRow row = gvTeacherSubject.Rows[e.RowIndex];
                int teacherSubjectId = Convert.ToInt32(gvTeacherSubject.DataKeys[e.RowIndex].Values[0]);
                string classId = ((DropDownList)row.FindControl("ddlEditClass")).SelectedValue;
                string subjectId = ((DropDownList)row.FindControl("ddlEditSubject")).SelectedValue;
                string teacherId = ((DropDownList)row.FindControl("ddlEditTeacher")).SelectedValue;
                string className = ((DropDownList)row.FindControl("ddlEditTeacher")).SelectedItem.Text;
                fnx.DataFetchingQuery("UPDATE ADD_TEACHERS_SUBJECT_TABLE SET CLASS_ID = '" + classId + "', SUBJECT_ID = '" + subjectId + "', TEACHER_ID = '" + teacherId + "' WHERE TEACHERS_SUBJECT_ID = '" + teacherSubjectId + "'");
                lblMsg.Text = "Teacher Subject Record Updated Successfully for '" + className + "'!!!";
                lblMsg.CssClass = "alert alert-success";
                gvTeacherSubject.EditIndex = -1;
                GetTeacherSubjectList();
            }
            catch (Exception ex)
            {
                Response.Write("<script> alert('" + ex.Message + "'); </script>");
            }
        }

        protected void ddlEditClass_SelectedIndexChanged(object sender, EventArgs e)
        {
            try
            {
                DropDownList ddlClassSelected = (DropDownList)sender;
                GridViewRow row = (GridViewRow)ddlClassSelected.NamingContainer;

                if (row != null)
                {
                    if ((row.RowState & DataControlRowState.Edit) > 0)
                    {
                        DropDownList ddlEditSubject = (DropDownList)row.FindControl("ddlEditSubject");
                        DataTable dt = fnx.DataFetchinginTable("SELECT SUBJECT_ID, SUBJECT_NAME FROM ADD_SUBJECT_TABLE WHERE CLASS_ID = '" + ddlClassSelected.SelectedValue + "'");
                        ddlEditSubject.DataSource = dt;
                        ddlEditSubject.DataTextField = "SUBJECT_NAME";
                        ddlEditSubject.DataValueField = "SUBJECT_ID";
                        ddlEditSubject.DataBind();
                    }
                }
            }
            catch (Exception ex)
            {
                Response.Write("<script> alert('" + ex.Message + "'); </script>");
            }
        }
    }
}