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
    public partial class Subject : System.Web.UI.Page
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
                    GetSubjectsList();
                }
            }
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
            //ddlClassName.SelectedIndex = 0;
        }

        private void GetSubjectsList()
        {
            DataTable dt = fnx.DataFetchinginTable("Select ROW_NUMBER() OVER(ORDER BY (Select 1)) AS [SR.NO], S.SUBJECT_ID, S.CLASS_ID, C.CLASS_NAME, S.SUBJECT_NAME From ADD_SUBJECT_TABLE S INNER JOIN ADD_CLASS_TABLE C ON (S.CLASS_ID = C.CLASS_ID)");
            gvClassSubject.DataSource = dt;
            gvClassSubject.DataBind();
        }

        protected void ddlClassName_SelectedIndexChanged(object sender, EventArgs e)
        {
            if (ddlClassName.SelectedIndex == 0)
            {
                txtClassSubject.Text = string.Empty;
                btnClass.Enabled = false;
            }
            else
            {
                txtClassSubject.Text = string.Empty;
                btnClass.Enabled = true;
            }
        }

        protected void btnClass_Click(object sender, EventArgs e)
        {
            try
            {
                if (ddlClassName.SelectedIndex != 0)
                {
                    DataTable dt = fnx.DataFetchinginTable("Select * From ADD_SUBJECT_TABLE Where CLASS_ID = '" + ddlClassName.SelectedItem.Value + "' AND SUBJECT_NAME = '" + txtClassSubject.Text.Trim() + "'");

                    if (dt.Rows.Count == 0)
                    {
                        string query = "INSERT INTO ADD_SUBJECT_TABLE VALUES ('" + ddlClassName.SelectedItem.Value + "', '" + txtClassSubject.Text.Trim() + "')";
                        fnx.DataFetchingQuery(query);
                        lblMsg.Text = "Subject Successfully Added for <b>'" + ddlClassName.SelectedItem.Text + "'</b>!!!";
                        lblMsg.CssClass = "alert alert-success";
                        GetSubjectsList();
                    }
                    else
                    {
                        lblMsg.Text = "Entered Subject Name Already Existed for <b>'" + ddlClassName.SelectedItem.Text + "'</b>";
                        lblMsg.CssClass = "alert alert-danger";
                    }

                    //ddlClassName.SelectedIndex = 0;
                    txtClassSubject.Text = string.Empty;
                    //btnClass.Enabled = false;
                }
                else
                {
                    Response.Write("<script> alert(Please Select Class!!!) </script>");
                    lblMsg.Text = "Please Select Class!!!";
                    lblMsg.CssClass = "alert alert-danger";
                }
            }
            catch (Exception ex)
            {
                Response.Write("<script> alert('" + ex.Message + "'); </script>");
            }
        }

        protected void gvClassSubject_PageIndexChanging(object sender, GridViewPageEventArgs e)
        {
            gvClassSubject.PageIndex = e.NewPageIndex;
            GetSubjectsList();
        }

        protected void gvClassSubject_RowCancelingEdit(object sender, GridViewCancelEditEventArgs e)
        {
            gvClassSubject.EditIndex = -1;
            GetSubjectsList();
        }

        protected void gvClassSubject_RowEditing(object sender, GridViewEditEventArgs e)
        {
            gvClassSubject.EditIndex = e.NewEditIndex;
            GetSubjectsList();
        }

        protected void gvClassSubject_RowUpdating(object sender, GridViewUpdateEventArgs e)
        {
            try
            {
                GridViewRow row = gvClassSubject.Rows[e.RowIndex];
                int SubjectId = Convert.ToInt32(gvClassSubject.DataKeys[e.RowIndex].Values[0]);
                string ClassId = ((DropDownList)gvClassSubject.Rows[e.RowIndex].Cells[2].FindControl("ddlEditClassName")).SelectedValue;
                string ClassName = ((DropDownList)gvClassSubject.Rows[e.RowIndex].Cells[2].FindControl("ddlEditClassName")).SelectedItem.Text.Trim();
                string SubjectName = (row.FindControl("txtEditSubject") as TextBox).Text;
                fnx.DataFetchingQuery("Update ADD_SUBJECT_TABLE Set CLASS_ID = '" + ClassId + "', SUBJECT_NAME = '" + SubjectName + "' Where SUBJECT_ID = '" + SubjectId + "'");
                lblMsg.Text = "Subject Updated Successfully for <b>'" + ClassName + "'</b>!!!";
                lblMsg.CssClass = "alert alert-success";
                ClientScript.RegisterStartupScript(this.GetType(), "HideMessage", "setTimeout(function(){ document.getElementById('" + lblMsg.ClientID + "').style.display='none'; }, 5000);", true);
                gvClassSubject.EditIndex = -1;
                GetSubjectsList();
            }
            catch (Exception ex)
            {
                Response.Write("<script> alert('" + ex.Message + "'); </script>");
            }
        }
    }
}