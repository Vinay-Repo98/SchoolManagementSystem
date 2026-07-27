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
    public partial class AdminHome : System.Web.UI.Page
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
                    GetStudentsCount();
                    GetTeachersCount();
                    GetSubjectsCount();
                    GetClassesCount();
                }
            }
        }

        private void GetClassesCount()
        {
            DataTable dt = fnx.DataFetchinginTable("SELECT COUNT(*) FROM ADD_CLASS_TABLE");
            Session["classes"] = dt.Rows.Count;
        }

        private void GetSubjectsCount()
        {
            DataTable dt = fnx.DataFetchinginTable("SELECT COUNT(*) FROM ADD_SUBJECT_TABLE");
            Session["subjects"] = dt.Rows.Count;
        }

        private void GetTeachersCount()
        {
            DataTable dt = fnx.DataFetchinginTable("SELECT COUNT(*) FROM ADD_TEACHERS_TABLE");
            Session["teachers"] = dt.Rows.Count;
        }

        private void GetStudentsCount()
        {
            DataTable dt = fnx.DataFetchinginTable("SELECT COUNT(*) FROM ADD_STUDENTS_TABLE");
            Session["students"] = dt.Rows.Count;
        }
    }
}