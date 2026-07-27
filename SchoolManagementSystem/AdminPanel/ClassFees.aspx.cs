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
    public partial class ClassFees : System.Web.UI.Page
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
                    GetClassFeesList();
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

        private void GetClassFeesList()
        {
            DataTable dt = fnx.DataFetchinginTable("Select ROW_NUMBER() OVER(ORDER BY (Select 1)) AS [SR.NO], F.CLASS_FEES_ID, F.CLASS_ID, C.CLASS_NAME AS [CLASS NAME], F.CLASS_FEES_AMOUNT AS [CLASS FEES AMOUNT] From ADD_CLASS_FEES_TABLE F INNER JOIN ADD_CLASS_TABLE C ON (F.CLASS_ID = C.CLASS_ID)");
            gvClassFees.DataSource = dt;
            gvClassFees.DataBind();
        }

        protected void ddlClassName_SelectedIndexChanged(object sender, EventArgs e)
        {
            if (ddlClassName.SelectedIndex == 0)
            {
                txtClassFees.Text = string.Empty;
                btnClass.Enabled = false;
            }
            else
            {
                txtClassFees.Text = string.Empty;
                btnClass.Enabled = true;
            }
        }

        protected void btnClass_Click(object sender, EventArgs e)
        {
            try
            {
                if (ddlClassName.SelectedIndex != 0)
                {
                    DataTable dt = fnx.DataFetchinginTable("Select * From ADD_CLASS_FEES_TABLE Where CLASS_ID = '" + ddlClassName.SelectedItem.Value + "'");

                    if (dt.Rows.Count == 0)
                    {
                        string query = "INSERT INTO ADD_CLASS_FEES_TABLE VALUES ('" + ddlClassName.SelectedItem.Value + "', '" + txtClassFees.Text.Trim() + "')";
                        fnx.DataFetchingQuery(query);
                        lblMsg.Text = "Annual Class Fees Successfully Added!!!";
                        lblMsg.CssClass = "alert alert-success";
                        GetClassFeesList();
                    }
                    else
                    {
                        lblMsg.Text = "Entered Class Fees Already Existed for <b>'" + ddlClassName.SelectedItem.Text + "'</b>";
                        lblMsg.CssClass = "alert alert-danger";
                    }

                    ddlClassName.SelectedIndex = 0;
                    txtClassFees.Text = string.Empty;
                    btnClass.Enabled = false;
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

        protected void gvClassFees_PageIndexChanging(object sender, GridViewPageEventArgs e)
        {
            gvClassFees.PageIndex = e.NewPageIndex;
            GetClassFeesList();
        }

        protected void gvClassFees_RowCancelingEdit(object sender, GridViewCancelEditEventArgs e)
        {
            gvClassFees.EditIndex = -1;
            GetClassFeesList();
        }

        protected void gvClassFees_RowDeleting(object sender, GridViewDeleteEventArgs e)
        {
            try
            {
                int cfId = Convert.ToInt32(gvClassFees.DataKeys[e.RowIndex].Values[0]);
                fnx.DataFetchingQuery("Delete From ADD_CLASS_FEES_TABLE Where CLASS_FEES_ID = '" + cfId + "'");
                lblMsg.Text = "Annual Class Fees Deleted Successfully!!!";
                lblMsg.CssClass = "alert alert-success";
                GetClassFeesList();
            }
            catch (Exception ex)
            {
                Response.Write("<script> alert('" + ex.Message + "'); </script>");
            }
        }

        protected void gvClassFees_RowEditing(object sender, GridViewEditEventArgs e)
        {
            gvClassFees.EditIndex = e.NewEditIndex;
            GetClassFeesList();
        }

        protected void gvClassFees_RowUpdating(object sender, GridViewUpdateEventArgs e)
        {
            try
            {
                GridViewRow row = gvClassFees.Rows[e.RowIndex];
                int cfId = Convert.ToInt32(gvClassFees.DataKeys[e.RowIndex].Values[0]);
                int cfAmt = Convert.ToInt32((row.FindControl("txtEditClassFees") as TextBox).Text);
                fnx.DataFetchingQuery("Update ADD_CLASS_FEES_TABLE Set CLASS_FEES_AMOUNT = '" + cfAmt + "' Where CLASS_FEES_ID = '" + cfId + "'");
                lblMsg.Text = "Annual Class Fees Updated Successfully!!!";
                lblMsg.CssClass = "alert alert-success";
                gvClassFees.EditIndex = -1;
                GetClassFeesList();
            }
            catch (Exception ex)
            {
                Response.Write("<script> alert('" + ex.Message + "'); </script>");
            }
        }
    }
}