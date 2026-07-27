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
    public partial class AddClass : System.Web.UI.Page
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
                }
            }
        }

        private void GetClassList()
        {
            DataTable dt = fnx.DataFetchinginTable("Select ROW_NUMBER() OVER(ORDER BY (Select 1)) AS [Sr. No], CLASS_ID, CLASS_NAME From ADD_CLASS_TABLE");
            gvClass.DataSource = dt;
            gvClass.DataBind();
        }

        protected void btnClass_Click(object sender, EventArgs e)
        {
            try
            {
                DataTable dt = fnx.DataFetchinginTable("Select * From ADD_CLASS_TABLE Where CLASS_NAME = '" + txtClass.Text.Trim() + "'");

                if (dt.Rows.Count == 0)
                {
                    string query = "INSERT INTO ADD_CLASS_TABLE VALUES('" + txtClass.Text.Trim() + "')";
                    fnx.DataFetchingQuery(query);
                    lblMsg.Text = "Class Added Successfully!!!";
                    lblMsg.CssClass = "alert alert-success";
                    txtClass.Text = string.Empty;
                    GetClassList();
                }
                else
                {
                    lblMsg.Text = "Entered Class Already Existed!!!";
                    lblMsg.CssClass = "alert alert-danger";
                }
            }
            catch (Exception ex)
            {
                Response.Write("<script> alert('" + ex.Message + "'); </script>");
            }
        }

        protected void gvClass_PageIndexChanging(object sender, GridViewPageEventArgs e)
        {
            gvClass.PageIndex = e.NewPageIndex;
            GetClassList();
        }

        protected void gvClass_RowCancelingEdit(object sender, GridViewCancelEditEventArgs e)
        {
            gvClass.EditIndex = -1;
            GetClassList();
        }

        protected void gvClass_RowEditing(object sender, GridViewEditEventArgs e)
        {
            gvClass.EditIndex = e.NewEditIndex;
        }

        protected void gvClass_RowUpdating(object sender, GridViewUpdateEventArgs e)
        {
            try
            {
                GridViewRow row = gvClass.Rows[e.RowIndex];
                int cId = Convert.ToInt32(gvClass.DataKeys[e.RowIndex].Values[0]);
                string className = (row.FindControl("txtEditClass") as TextBox).Text;
                fnx.DataFetchingQuery("Update ADD_CLASS_TABLE Set CLASS_NAME = '" + className + "' Where CLASS_ID = '" + cId + "'");
                lblMsg.Text = "Class Updated Successfully!!!";
                lblMsg.CssClass = "alert alert-success";
                gvClass.EditIndex = -1;
                GetClassList();
            }
            catch (Exception ex)
            {
                Response.Write("<script> alert('" + ex.Message + "'); </script>");
            }
        }
    }
}