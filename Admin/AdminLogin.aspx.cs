using System;
using System.Data;
using System.Drawing;
using System.Web.UI;

namespace woodvista
{
    public partial class AdminLogin : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                if (Request.QueryString["logout"] == "1")
                {
                    Session.Clear();
                    Session.Abandon();
                    lblMessage.Text = "You have been logged out successfully.";
                    lblMessage.ForeColor = Color.FromArgb(24, 106, 46);
                }
            }
        }

        protected void btnSignIn_Click(object sender, EventArgs e)
        {
            Page.Validate("LoginGroup");

            if (!Page.IsValid)
            {
                return;
            }

            string email = txtEmail.Text.Trim();
            string password = txtPassword.Text.Trim();

            try
            {
                string sql = "SELECT AdminId, FullName, Email, Role, Phone, Department, ImageUrl FROM Admins WHERE Email = @Email AND Password = @Password";
                DataTable dt = DbHelper.ExecuteQuery(sql, new[] {
                    DbHelper.Param("@Email", email),
                    DbHelper.Param("@Password", password)
                });

                if (dt.Rows.Count > 0)
                {
                    DataRow row = dt.Rows[0];
                    Session["AdminId"] = Convert.ToInt32(row["AdminId"]);
                    Session["AdminName"] = Convert.ToString(row["FullName"]);
                    Session["AdminEmail"] = Convert.ToString(row["Email"]);
                    Session["AdminRole"] = Convert.ToString(row["Role"]);
                    string img = row["ImageUrl"] != DBNull.Value ? Convert.ToString(row["ImageUrl"]) : "Images/profile.png";
                    Session["AdminImage"] = string.IsNullOrWhiteSpace(img) ? "Images/profile.png" : img;

                    Response.Redirect("~/Admin/AdminDashboard.aspx", false);
                }
                else
                {
                    lblMessage.Text = "Invalid email or password. Please try again.";
                    lblMessage.ForeColor = Color.FromArgb(180, 35, 24);
                }
            }
            catch (Exception ex)
            {
                lblMessage.Text = "Database connection error: " + ex.Message;
                lblMessage.ForeColor = Color.FromArgb(180, 35, 24);
            }
        }
    }
}
