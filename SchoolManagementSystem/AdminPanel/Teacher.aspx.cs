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
    public partial class Teacher : System.Web.UI.Page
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
            DataTable dt = fnx.DataFetchinginTable(@"Select ROW_NUMBER() OVER(ORDER BY (Select 1)) AS [Sr.No], TEACHER_ID, TEACHER_NAME, TEACHER_EMAILID, TEACHER_DOB, 
                TEACHER_ADDRESS, TEACHER_LOGIN_PASSWORD, TEACHER_GENDER, TEACHER_MOBILE From ADD_TEACHERS_TABLE");
            gvTeacher.DataSource = dt;
            gvTeacher.DataBind();
        }

        protected void btnAddTeacher_Click(object sender, EventArgs e)
        {
            try
            {
                if (ddlGender.SelectedIndex != 0)
                {
                    string email = txtEmail.Text.Trim();
                    DataTable dt = fnx.DataFetchinginTable("Select * From ADD_TEACHERS_TABLE Where TEACHER_EMAILID = '" + email + "'");

                    if (dt.Rows.Count == 0)
                    {
                        string query = "INSERT INTO ADD_TEACHERS_TABLE VALUES ('" + txtTeacherName.Text.Trim() + "', '" + txtDOB.Text + "', '" + ddlGender.SelectedValue + "', " +
                            "'" + txtMobileNo.Text.Trim() + "', '" + txtEmail.Text.Trim() + "', '" + txtAddress.Text.Trim() + "', '" + txtPassword.Text.Trim() + "')";
                        fnx.DataFetchingQuery(query);
                        lblMsg.Text = "Teacher Added Successfully!!!";
                        lblMsg.CssClass = "alert alert-success";
                        ddlGender.SelectedIndex = 0;
                        txtTeacherName.Text = string.Empty;
                        txtDOB.Text = string.Empty;
                        txtMobileNo.Text = string.Empty;
                        txtEmail.Text = string.Empty;
                        txtPassword.Text = string.Empty;
                        txtAddress.Text = string.Empty;
                        GetTeachersList();
                    }
                    else
                    {
                        lblMsg.Text = "Entered Teacher Name Already Exists for <b>'" + email + "'</>";
                        lblMsg.CssClass = "alert alert-danger";
                    }
                }
                else
                {
                    lblMsg.Text = "Please Select Gender";
                    lblMsg.CssClass = "alert alert-danger";
                }
            }
            catch (Exception ex)
            {
                Response.Write("<script> alert('" + ex.Message + "'); </script>");
            }
        }

        protected void gvTeacher_PageIndexChanging(object sender, GridViewPageEventArgs e)
        {
            gvTeacher.PageIndex = e.NewPageIndex;
            GetTeachersList();
        }

        protected void gvTeacher_RowCancelingEdit(object sender, GridViewCancelEditEventArgs e)
        {
            gvTeacher.EditIndex = -1;
            GetTeachersList();
        }

        protected void gvTeacher_RowDeleting(object sender, GridViewDeleteEventArgs e)
        {
            try
            {
                int teacherId = Convert.ToInt32(gvTeacher.DataKeys[e.RowIndex].Values[0]);

                fnx.DataFetchingQuery("DELETE FROM ADD_TEACHERS_TABLE WHERE TEACHER_ID = '" + teacherId + "'");
                lblMsg.Text = "Teacher Deleted Successfully!!!";
                lblMsg.CssClass = "alert alert-success";
                GetTeachersList();
            }
            catch (Exception ex)
            {
                Response.Write("<script> alert('" + ex.Message + "'); </script>");
            }
        }

        protected void gvTeacher_RowEditing(object sender, GridViewEditEventArgs e)
        {
            gvTeacher.EditIndex = e.NewEditIndex;
            GetTeachersList();
        }

        protected void gvTeacher_RowUpdating(object sender, GridViewUpdateEventArgs e)
        {
            try
            {
                GridViewRow row = gvTeacher.Rows[e.RowIndex];
                int teacherId = Convert.ToInt32(gvTeacher.DataKeys[e.RowIndex].Values[0]);
                string tName = ((TextBox)row.FindControl("txtEditTeacherName")).Text.Trim();
                string tMobile = ((TextBox)row.FindControl("txtEditMobNo")).Text.Trim();
                string tPassword = ((TextBox)row.FindControl("txtEditPass")).Text.Trim();
                string tAddress = ((TextBox)row.FindControl("txtEditAddress")).Text.Trim();
                fnx.DataFetchingQuery("UPDATE ADD_TEACHERS_TABLE SET TEACHER_NAME = '" + tName + "', TEACHER_MOBILE = '" + tMobile + "', TEACHER_LOGIN_PASSWORD = '" + tPassword + "', TEACHER_ADDRESS = '" + tAddress + "' WHERE TEACHER_ID = '" + teacherId + "'");
                lblMsg.Text = "Teacher Updated Successfully!!!";
                lblMsg.CssClass = "alert alert-success";
                gvTeacher.EditIndex = -1;
                GetTeachersList();
            }
            catch (Exception ex)
            {
                Response.Write("<script> alert('" + ex.Message + "'); </script>");
            }
        }
    }
}