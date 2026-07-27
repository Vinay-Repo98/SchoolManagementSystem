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
    public partial class Student : System.Web.UI.Page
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
                    GetStudentDetails();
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
            //ddlClass.Items.Insert(0, "Please Select");
        }

        private void GetStudentDetails()
        {
            DataTable dt = fnx.DataFetchinginTable("SELECT ROW_NUMBER() OVER(ORDER BY (Select 1)) AS [SR.NO], S.STUDENT_ID, S.CLASS_ID, C.CLASS_NAME, S.STUDENT_NAME, S.STUDENT_DOB, S.STUDENT_GENDER, S.STUDENT_MOBILE, S.STUDENT_ROLLNO, S.STUDENT_ADDRESS FROM ADD_STUDENTS_TABLE S INNER JOIN ADD_CLASS_TABLE C ON (S.CLASS_ID = C.CLASS_ID)");
            gvStudent.DataSource = dt;
            gvStudent.DataBind();
        }

        protected void btnAddStudent_Click(object sender, EventArgs e)
        {
            try
            {
                if (ddlClass.SelectedIndex != 0 && ddlGender.SelectedIndex != 0)
                {
                    DataTable dt = fnx.DataFetchinginTable("SELECT * FROM ADD_STUDENTS_TABLE WHERE CLASS_ID = '" + ddlClass.SelectedValue + "' AND STUDENT_ROLLNO = '" + txtRollNo.Text.Trim() + "'");
                    
                    if (dt.Rows.Count == 0)
                    {
                        fnx.DataFetchingQuery("INSERT INTO ADD_STUDENTS_TABLE VALUES ('" + txtStudentName.Text.Trim() + "', '" + txtDOB.Text.Trim() + "', " +
                            "'" + ddlGender.SelectedItem.Text.Trim() + "', '" + txtMobileNo.Text.Trim() + "', '" + txtRollNo.Text.Trim() + "', '" + txtAddress.Text.Trim() + "', '" + ddlClass.SelectedValue + "')");
                        lblMsg.Text = "Student Record Added Successfully!!!";
                        lblMsg.CssClass = "alert alert-success";
                        txtStudentName.Text = string.Empty;
                        txtDOB.Text = string.Empty;
                        txtMobileNo.Text = string.Empty;
                        txtRollNo.Text = string.Empty;
                        txtAddress.Text = string.Empty;
                        ddlClass.SelectedIndex = 0;
                        ddlGender.SelectedIndex = 0;
                        GetStudentDetails();
                    }
                    else
                    {
                        lblMsg.Text = "Entered Roll Number '" + txtRollNo.Text.Trim() + "' Already Exists for the Class '" + ddlClass.SelectedItem.Text.Trim() + "'!!!";
                        lblMsg.CssClass = "alert alert-danger";
                    }
                }
                else
                {
                    lblMsg.Text = "Please Select Class & Gender";
                    lblMsg.CssClass = "alert alert-danger";
                }
            }
            catch (Exception ex)
            {
                Response.Write("<script> alert('" + ex.Message + "'); </script>");
            }
        }

        protected void gvStudent_PageIndexChanging(object sender, GridViewPageEventArgs e)
        {
            gvStudent.PageIndex = e.NewPageIndex;
            GetStudentDetails();
        }

        protected void gvStudent_RowCancelingEdit(object sender, GridViewCancelEditEventArgs e)
        {
            gvStudent.EditIndex = -1;
            GetStudentDetails();
        }

        protected void gvStudent_RowEditing(object sender, GridViewEditEventArgs e)
        {
            gvStudent.EditIndex = e.NewEditIndex;
            GetStudentDetails();
        }

        protected void gvStudent_RowUpdating(object sender, GridViewUpdateEventArgs e)
        {
            try
            {
                GridViewRow row = gvStudent.Rows[e.RowIndex];
                int studentId = Convert.ToInt32(gvStudent.DataKeys[e.RowIndex].Values[0]);
                string txtEditStudentName = ((TextBox)row.FindControl("txtEditStudentName")).Text.Trim();
                string txtEditMobNo = ((TextBox)row.FindControl("txtEditMobNo")).Text.Trim();
                string txtEditRollNo = ((TextBox)row.FindControl("txtEditRollNo")).Text.Trim();
                string txtEditAddress = ((TextBox)row.FindControl("txtEditAddress")).Text.Trim();
                string ddlEditClassId = ((DropDownList)row.FindControl("ddlEditClass")).SelectedValue;
                fnx.DataFetchingQuery(@"UPDATE ADD_STUDENTS_TABLE SET STUDENT_NAME = '" + txtEditStudentName + "', STUDENT_MOBILE = '" + txtEditMobNo + "', " +
                    " STUDENT_ROLLNO = '" + txtEditRollNo + "', STUDENT_ADDRESS = '" + txtEditAddress + "', CLASS_ID = '" + ddlEditClassId + "' WHERE STUDENT_ID = '" + studentId + "'");
                lblMsg.Text = "Student Record Updated Successfully!!!";
                lblMsg.CssClass = "alert alert-success";
                gvStudent.EditIndex = -1;
                GetStudentDetails();
            }
            catch (Exception ex)
            {
                Response.Write("<script> alert('" + ex.Message + "'); </script>");
            }
        }

        protected void gvStudent_RowDataBound(object sender, GridViewRowEventArgs e)
        {
            try
            {
                if (e.Row.RowType == DataControlRowType.DataRow && gvStudent.EditIndex == e.Row.RowIndex)
                {
                    DropDownList ddlEditClass = (DropDownList)e.Row.FindControl("ddlEditClass");
                    DataTable dt = fnx.DataFetchinginTable("SELECT CLASS_ID, CLASS_NAME FROM ADD_CLASS_TABLE");
                    ddlEditClass.DataSource = dt;
                    ddlEditClass.DataTextField = "CLASS_NAME";
                    ddlEditClass.DataValueField = "CLASS_ID";
                    ddlEditClass.DataBind();
                    string selectedClass = DataBinder.Eval(e.Row.DataItem, "CLASS_NAME").ToString();
                    ddlEditClass.Items.FindByText(selectedClass).Selected = true;
                }
            }
            catch (Exception ex)
            {
                Response.Write("<script> alert('" + ex.Message + "'); </script>");
            }
        }
    }
}