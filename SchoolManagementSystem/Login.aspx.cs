using SchoolManagementSystem.Models;
using System;
using System.Collections.Generic;
using System.Data;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace SchoolManagementSystem
{
    public partial class Login : System.Web.UI.Page
    {
        CommonFn.CommonFnx fnx = new CommonFn.CommonFnx();

        protected void Page_Load(object sender, EventArgs e)
        {

        }

        protected void btnLogin_Click(object sender, EventArgs e)
        {
            string emailId = inputEmail.Value.Trim();
            string password = inputPassword.Value.Trim();

            DataTable dt = fnx.DataFetchinginTable("SELECT TEACHER_EMAILID, TEACHER_LOGIN_PASSWORD FROM ADD_TEACHERS_TABLE WHERE TEACHER_EMAILID = '" + emailId + "' AND TEACHER_LOGIN_PASSWORD = '" + password + "' ");

            if (emailId == "Admin" && password == "8520")
            {
                Session["admin"] = emailId;
                Response.Redirect("AdminPanel/AdminHome.aspx");
            }
            else if (dt.Rows.Count > 0)
            {
                Session["teacher"] = emailId;
                Response.Redirect("TeacherPanel/TeacherHome.aspx");
            }
            else
            {
                lblMsg.Text = "Login Failed!!!";
                lblMsg.ForeColor = System.Drawing.Color.Red;
            }
        }
    }
}