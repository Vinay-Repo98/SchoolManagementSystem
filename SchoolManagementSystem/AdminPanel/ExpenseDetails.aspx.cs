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
    public partial class ExpenseDetails : System.Web.UI.Page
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
                    GetExpensesDetails();
                }
            }
        }

        private void GetExpensesDetails()
        {
            DataTable dt = fnx.DataFetchinginTable("SELECT ROW_NUMBER() OVER(ORDER BY (Select 1)) AS [SR.NO], E.CLASS_LECTURE_ID, E.CLASS_ID, C.CLASS_NAME, E.SUBJECT_ID, S.SUBJECT_NAME, E.CLASS_LECTURE_AMT FROM ADD_CLASS_LECTURE_FEES_TABLE E INNER JOIN ADD_CLASS_TABLE C ON (E.CLASS_ID = C.CLASS_ID) INNER JOIN ADD_SUBJECT_TABLE S ON (E.SUBJECT_ID = S.SUBJECT_ID)");
            gvExpenseDetails.DataSource = dt;
            gvExpenseDetails.DataBind();
        }
    }
}