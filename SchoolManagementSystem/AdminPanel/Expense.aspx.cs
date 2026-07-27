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
    public partial class Expense : System.Web.UI.Page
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
                    GetExpensesDetails();
                }
            }
        }

        private void GetExpensesDetails()
        {
            DataTable dt = fnx.DataFetchinginTable("SELECT ROW_NUMBER() OVER(ORDER BY (Select 1)) AS [SR.NO], E.CLASS_LECTURE_ID, E.CLASS_ID, C.CLASS_NAME, E.SUBJECT_ID, S.SUBJECT_NAME, E.CLASS_LECTURE_AMT FROM ADD_CLASS_LECTURE_FEES_TABLE E INNER JOIN ADD_CLASS_TABLE C ON (E.CLASS_ID = C.CLASS_ID) INNER JOIN ADD_SUBJECT_TABLE S ON (E.SUBJECT_ID = S.SUBJECT_ID)");
            gvLectureExpense.DataSource = dt;
            gvLectureExpense.DataBind();
        }

        private void GetClassList()
        {
            ddlClass.Items.Clear();
            ddlClass.Items.Insert(0, "Please Select");
            DataTable dt = fnx.DataFetchinginTable("SELECT CLASS_ID, CLASS_NAME FROM ADD_CLASS_TABLE");
            ddlClass.DataSource = dt;
            ddlClass.DataTextField = "CLASS_NAME";
            ddlClass.DataValueField = "CLASS_ID";
            ddlClass.DataBind();
        }

        protected void btnAdd_Click(object sender, EventArgs e)
        {
            try
            {
                DataTable dt = fnx.DataFetchinginTable("SELECT * FROM ADD_CLASS_LECTURE_FEES_TABLE WHERE CLASS_ID = '" + ddlClass.SelectedValue + "' AND SUBJECT_ID = '" + ddlSubject.SelectedValue + "' OR CLASS_LECTURE_AMT = '" + txtLectureExpense.Text.Trim() + "'");

                if (dt.Rows.Count == 0)
                {
                    fnx.DataFetchingQuery("INSERT INTO ADD_CLASS_LECTURE_FEES_TABLE VALUES ('" + ddlClass.SelectedValue + "', '" + ddlSubject.SelectedValue + "', '" + txtLectureExpense.Text.Trim() + "')");
                    lblMsg.Text = "Expense Record Added Successfully!!!";
                    lblMsg.CssClass = "alert alert-success";
                    ddlClass.SelectedIndex = 0;
                    ddlSubject.Items.Clear();
                    ddlSubject.Items.Insert(0, "Please Select");
                    ddlSubject.SelectedIndex = 0;
                    txtLectureExpense.Text = string.Empty;
                    GetExpensesDetails();
                }
                else
                {
                    lblMsg.Text = "Expense Record Already Existed";
                    lblMsg.CssClass = "alert alert-danger";
                }
            }
            catch (Exception ex)
            {
                Response.Write("<script> alert('" + ex.Message + "'); </script>");
            }
        }

        protected void gvLectureExpense_PageIndexChanging(object sender, GridViewPageEventArgs e)
        {
            gvLectureExpense.PageIndex = e.NewPageIndex;
            GetExpensesDetails();
        }

        protected void gvLectureExpense_RowCancelingEdit(object sender, GridViewCancelEditEventArgs e)
        {
            gvLectureExpense.EditIndex = -1;
            GetExpensesDetails();
        }

        protected void gvLectureExpense_RowEditing(object sender, GridViewEditEventArgs e)
        {
            gvLectureExpense.EditIndex = e.NewEditIndex;
            GetExpensesDetails();
        }

        protected void gvLectureExpense_RowDeleting(object sender, GridViewDeleteEventArgs e)
        {
            try
            {
                int classLectureId = Convert.ToInt32(gvLectureExpense.DataKeys[e.RowIndex].Values[0]);
                fnx.DataFetchingQuery("DELETE FROM ADD_CLASS_LECTURE_FEES_TABLE WHERE CLASS_LECTURE_ID = '" + classLectureId + "'");
                lblMsg.Text = "Expense Record Deleted Successfully!!!";
                lblMsg.CssClass = "alert alert-success";
                gvLectureExpense.EditIndex = -1;
                GetExpensesDetails();
            }
            catch (Exception ex)
            {
                Response.Write("<script> alert('" + ex.Message + "'); </script>");
            }
        }

        protected void gvLectureExpense_RowUpdating(object sender, GridViewUpdateEventArgs e)
        {
            try
            {
                GridViewRow row = gvLectureExpense.Rows[e.RowIndex];
                int classLectureId = Convert.ToInt32(gvLectureExpense.DataKeys[e.RowIndex].Values[0]);
                string classId = (row.FindControl("ddlEditClass") as DropDownList).SelectedValue;
                string subjectId = (row.FindControl("ddlEditSubject") as DropDownList).SelectedValue;
                string expenseAmt = (row.FindControl("txtEditLectureAmt") as TextBox).Text.Trim();
                fnx.DataFetchingQuery("UPDATE ADD_CLASS_LECTURE_FEES_TABLE SET CLASS_ID = '" + classId + "', SUBJECT_ID = '" + subjectId + "', CLASS_LECTURE_AMT = '" + expenseAmt + "' WHERE CLASS_LECTURE_ID = '" + classLectureId + "'");
                lblMsg.Text = "Expense Record Updated Successfully!!!";
                lblMsg.CssClass = "alert alert-success";
                gvLectureExpense.EditIndex = -1;
                GetExpensesDetails();
            }
            catch (Exception ex)
            {
                Response.Write("<script> alert('" + ex.Message + "'); </script>");
            }
        }

        protected void gvLectureExpense_RowDataBound(object sender, GridViewRowEventArgs e)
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
                        int classLectureId = Convert.ToInt32(gvLectureExpense.DataKeys[e.Row.RowIndex].Value.ToString());
                        DataTable dt2 = fnx.DataFetchinginTable("SELECT E.CLASS_LECTURE_ID, E.SUBJECT_ID, S.SUBJECT_NAME FROM ADD_CLASS_LECTURE_FEES_TABLE E INNER JOIN ADD_SUBJECT_TABLE S ON (E.SUBJECT_ID = S.SUBJECT_ID) WHERE CLASS_LECTURE_ID = '" + classLectureId + "'");
                        ddlEditSubject.SelectedValue = dt2.Rows[0]["SUBJECT_ID"].ToString();
                    }
                }
            }
            catch (Exception ex)
            {
                Response.Write("<script> alert('" + ex.Message + "'); </script>");
            }
        }

        protected void ddlEditClass_SelectedIndexChanged(object sender, EventArgs e)
        {
            DropDownList ddlClassSelected = (DropDownList)sender;
            GridViewRow row = (GridViewRow)gvLectureExpense.NamingContainer;

            if (row != null)
            {
                if ((row.RowState & DataControlRowState.Edit) > 0)
                {
                    DropDownList ddlEditSubject = row.FindControl("ddlEditSubject") as DropDownList;
                    DataTable dt = fnx.DataFetchinginTable("SELECT SUBJECT_ID, SUBJECT_NAME FROM ADD_SUBJECT_TABLE WHERE CLASS_ID = '" + ddlClassSelected.SelectedValue + "'");
                    ddlEditSubject.DataSource = dt;
                    ddlEditSubject.DataTextField = "SUBJECT_NAME";
                    ddlEditSubject.DataValueField = "SUBJECT_ID";
                    ddlEditSubject.DataBind();
                }
            }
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
    }
}