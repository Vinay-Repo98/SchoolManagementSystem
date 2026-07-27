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
    public partial class Marks : System.Web.UI.Page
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
                    GetStudentMarks();
                }
            }
        }

        private void GetStudentMarks()
        {
            DataTable dt = fnx.DataFetchinginTable(@"SELECT ROW_NUMBER() OVER (ORDER BY (SELECT 1)) AS [SR.NO], E.EXAM_ID, E.CLASS_ID, C.CLASS_NAME, E.SUBJECT_ID, S.SUBJECT_NAME, E.STU_ROLLNO, E.TOTAL_MARKS, E.OUT_OF_MARKS
                                                    FROM ADD_EXAM_MARKS_TABLE E INNER JOIN ADD_CLASS_TABLE C ON (E.CLASS_ID = C.CLASS_ID) INNER JOIN ADD_SUBJECT_TABLE S ON (E.SUBJECT_ID = S.SUBJECT_ID)");
            gvStudentMarks.DataSource = dt;
            gvStudentMarks.DataBind();
        }

        private void GetClassList()
        {
            ddlClassName.Items.Clear();
            ddlClassName.Items.Insert(0, "Please Select");
            DataTable dt = fnx.DataFetchinginTable("Select * From ADD_CLASS_TABLE");
            ddlClassName.DataSource = dt;
            ddlClassName.DataTextField = "CLASS_NAME";
            ddlClassName.DataValueField = "CLASS_ID";
            ddlClassName.DataBind();
        }

        protected void ddlClassName_SelectedIndexChanged(object sender, EventArgs e)
        {
            DataTable dt = fnx.DataFetchinginTable("SELECT SUBJECT_ID, SUBJECT_NAME FROM ADD_SUBJECT_TABLE WHERE CLASS_ID = '" + ddlClassName.SelectedValue + "'");
            ddlSubject.DataSource = dt;
            ddlSubject.DataTextField = "SUBJECT_NAME";
            ddlSubject.DataValueField = "SUBJECT_ID";
            ddlSubject.DataBind();
        }

        protected void btnAdd_Click(object sender, EventArgs e)
        {
            try
            {
                DataTable dt = fnx.DataFetchinginTable("SELECT * FROM ADD_STUDENTS_TABLE WHERE CLASS_ID = '" + ddlClassName.SelectedValue + "' AND STUDENT_ROLLNO = '" + txtRollNo.Text.Trim() + "'");

                if (dt.Rows.Count > 0)
                {
                    DataTable dt1 = fnx.DataFetchinginTable("SELECT * FROM ADD_EXAM_MARKS_TABLE WHERE CLASS_ID = '" + ddlClassName.SelectedValue + "' AND SUBJECT_ID = '" + ddlSubject.SelectedValue + "' AND STU_ROLLNO = '" + txtRollNo.Text.Trim() + "'");

                    if (dt1.Rows.Count == 0)
                    {
                        fnx.DataFetchingQuery("INSERT INTO ADD_EXAM_MARKS_TABLE VALUES ('" + ddlClassName.SelectedValue + "', '" + ddlSubject.SelectedValue + "', '" + txtRollNo.Text.Trim() + "', '" + txtTotalMarks.Text.Trim() + "', '" + txtOutOfMarks.Text.Trim() + "')");
                        lblMsg.Text = "Student Marks Added Successfully!!!";
                        lblMsg.CssClass = "alert alert-success";
                        ddlClassName.SelectedIndex = 0;
                        ddlSubject.SelectedIndex = 0;
                        txtRollNo.Text = string.Empty;
                        txtTotalMarks.Text = string.Empty;
                        txtOutOfMarks.Text = string.Empty;
                        GetStudentMarks();
                    }
                    else
                    {
                        lblMsg.Text = "Student Marks Already Exists for the Selected Class '<b>" + ddlClassName.SelectedItem.Text + "</b>'";
                        lblMsg.CssClass = "alert alert-danger";
                    }
                }
                else
                {
                    lblMsg.Text = "Student Roll Number Does Not Exists for the Selected Class '<b>" + ddlClassName.SelectedItem.Text + "</b>'";
                    lblMsg.CssClass = "alert alert-danger";
                }
            }
            catch (Exception ex)
            {
                Response.Write("<script> alert('" + ex.Message + "'); </script>");
            }
        }

        protected void gvStudentMarks_PageIndexChanging(object sender, GridViewPageEventArgs e)
        {
            gvStudentMarks.PageIndex = e.NewPageIndex;
            GetStudentMarks();
        }

        protected void gvStudentMarks_RowCancelingEdit(object sender, GridViewCancelEditEventArgs e)
        {
            gvStudentMarks.EditIndex = -1;
            GetStudentMarks();
        }

        protected void gvStudentMarks_RowEditing(object sender, GridViewEditEventArgs e)
        {
            gvStudentMarks.EditIndex = e.NewEditIndex;
            GetStudentMarks();
        }

        protected void gvStudentMarks_RowUpdating(object sender, GridViewUpdateEventArgs e)
        {
            try
            {
                GridViewRow row = gvStudentMarks.Rows[e.RowIndex];
                int examId = Convert.ToInt32(gvStudentMarks.DataKeys[e.RowIndex].Values[0]);
                string classId = ((DropDownList)row.FindControl("ddlEditClass")).SelectedValue;
                string subjectId = ((DropDownList)row.FindControl("ddlEditSubject")).SelectedValue;
                string rollNo = ((TextBox)row.FindControl("txtEditRollNo")).Text.Trim();
                string totalMarks = ((TextBox)row.FindControl("txtEditTotalMarks")).Text.Trim();
                string outOfMarks = ((TextBox)row.FindControl("txtEditOutOfMarks")).Text.Trim();
                DataTable dt = fnx.DataFetchinginTable("UPDATE ADD_EXAM_MARKS_TABLE SET CLASS_ID = '" + classId + "', SUBJECT_ID = '" + subjectId + "', STU_ROLLNO = '" + rollNo + "', " +
                    " TOTAL_MARKS = '" + totalMarks + "', OUT_OF_MARKS = '" + outOfMarks + "' WHERE EXAM_ID = '" + examId + "'");
                lblMsg.Text = "Student Marks Updated Successfully!!!";
                lblMsg.CssClass = "alert alert-success";
                gvStudentMarks.EditIndex = -1;
                GetStudentMarks();
                
            }
            catch (Exception ex)
            {
                Response.Write("<script> alert('" + ex.Message + "'); </script>");
            }
        }

        protected void ddlEditClass_SelectedIndexChanged(object sender, EventArgs e)
        {
            DropDownList ddlEditClassSelected = (DropDownList)sender;
            GridViewRow row = (GridViewRow)ddlEditClassSelected.NamingContainer;

            if (row != null)
            {
                if ((row.RowState & DataControlRowState.Edit) > 0)
                {
                    DropDownList ddlEditSubject = (DropDownList)row.FindControl("ddlEditSubject");
                    DataTable dt = fnx.DataFetchinginTable("SELECT SUBJECT_ID, SUBJECT_NAME FROM ADD_SUBJECT_TABLE");
                    ddlEditSubject.DataSource = dt;
                    ddlEditSubject.DataTextField = "SUBJECT_NAME";
                    ddlEditSubject.DataValueField = "SUBJECT_ID";
                    ddlEditSubject.DataBind();
                }
            }
        }

        protected void gvStudentMarks_RowDataBound(object sender, GridViewRowEventArgs e)
        {
            if (e.Row.RowType == DataControlRowType.DataRow && gvStudentMarks.EditIndex == e.Row.RowIndex)
            {
                DropDownList ddlEditClass = (DropDownList)e.Row.FindControl("ddlEditClass");
                DropDownList ddlEditSubject = (DropDownList)e.Row.FindControl("ddlEditSubject");
                DataTable dt = fnx.DataFetchinginTable("SELECT SUBJECT_ID, SUBJECT_NAME FROM ADD_SUBJECT_TABLE");
                ddlEditSubject.DataSource = dt;
                ddlEditSubject.DataTextField = "SUBJECT_NAME";
                ddlEditSubject.DataValueField = "SUBJECT_ID";
                ddlEditSubject.DataBind();
                string selectedSubject = DataBinder.Eval(e.Row.DataItem, "SUBJECT_NAME").ToString();
                ddlEditSubject.Items.FindByText(selectedSubject).Selected = true;
            }
        }
    }
}