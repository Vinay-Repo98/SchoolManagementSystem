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
    public partial class MarkDetails : System.Web.UI.Page
    {
        //CommonFn.CommonFnx fnx = new CommonFn.CommonFnx();

        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["admin"] == null)
            {
                Response.Redirect("../Login.aspx");
            }
            else
            {
                //if (!IsPostBack)
                //{
                //    GetClassList();
                //    GetStudentMarks();
                //}
            }
        }

        //private void GetStudentMarks()
        //{
        //    DataTable dt = fnx.DataFetchinginTable(@"SELECT ROW_NUMBER() OVER (ORDER BY (SELECT 1)) AS [SR.NO], E.EXAM_ID, E.CLASS_ID, C.CLASS_NAME, E.SUBJECT_ID, S.SUBJECT_NAME, E.STU_ROLLNO, E.TOTAL_MARKS, E.OUT_OF_MARKS
        //                                            FROM ADD_EXAM_MARKS_TABLE E INNER JOIN ADD_CLASS_TABLE C ON (E.CLASS_ID = C.CLASS_ID) INNER JOIN ADD_SUBJECT_TABLE S ON (E.SUBJECT_ID = S.SUBJECT_ID)");
        //    gvStudentMarksDetails.DataSource = dt;
        //    gvStudentMarksDetails.DataBind();
        //}

        //private void GetClassList()
        //{
        //    ddlClassName.Items.Clear();
        //    ddlClassName.Items.Insert(0, "Please Select");
        //    DataTable dt = fnx.DataFetchinginTable("Select CLASS_ID, CLASS_NAME From ADD_CLASS_TABLE");
        //    ddlClassName.DataSource = dt;
        //    ddlClassName.DataTextField = "CLASS_NAME";
        //    ddlClassName.DataValueField = "CLASS_ID";
        //    ddlClassName.DataBind();
        //}

        //protected void btnShow_Click(object sender, EventArgs e)
        //{
        //    try
        //    {
        //        DataTable dt = fnx.DataFetchinginTable(@"SELECT ROW_NUMBER() OVER (ORDER BY (SELECT 1)) AS [SR.NO], E.EXAM_ID, E.CLASS_ID, C.CLASS_NAME, E.SUBJECT_ID, S.SUBJECT_NAME, E.STU_ROLLNO, E.TOTAL_MARKS, E.OUT_OF_MARKS
        //                                                FROM ADD_EXAM_MARKS_TABLE E INNER JOIN ADD_CLASS_TABLE C ON (E.CLASS_ID = C.CLASS_ID) INNER JOIN ADD_SUBJECT_TABLE S ON (E.SUBJECT_ID = S.SUBJECT_ID)
        //                                                WHERE E.CLASS_ID = '" + ddlClassName.SelectedValue + "' AND E.STU_ROLLNO = '" + txtRollNo.Text.Trim() + "'");

        //        if (dt != null && dt.Rows.Count > 0)
        //        {
        //            lblMsg.Text = "Student Marks Fetched Successfully for the Roll Number '<b>" + txtRollNo.Text.Trim() + "</b>'!!!";
        //            lblMsg.CssClass = "alert alert-success";
        //            gvStudentMarksDetails.DataSource = dt;
        //            gvStudentMarksDetails.DataBind();
        //            txtRollNo.Text = string.Empty;
        //        }
        //        else
        //        {
        //            lblMsg.Text = "No Records Found for the Roll Number '<b>" + txtRollNo.Text.Trim() + "</b>'!!!";
        //            lblMsg.CssClass = "alert alert-danger";
        //            gvStudentMarksDetails.DataSource = null;
        //            gvStudentMarksDetails.DataBind();
        //            txtRollNo.Text = string.Empty;
        //        }
        //    }
        //    catch (Exception ex)
        //    {
        //        Response.Write("<script> alert('" + ex.Message + "'); </script>");
        //    }
        //}

        //protected void gvStudentMarksDetails_PageIndexChanging(object sender, GridViewPageEventArgs e)
        //{
        //    gvStudentMarksDetails.PageIndex = e.NewPageIndex;
        //}
    }
}