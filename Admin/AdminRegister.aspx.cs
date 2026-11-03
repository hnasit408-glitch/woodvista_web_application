using System;
using System.Drawing;
using System.Web.UI;

namespace woodvista
{
    public partial class AdminRegister : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
        }

        protected void btnRegister_Click(object sender, EventArgs e)
        {
            Page.Validate("RegisterGroup");

            if (!Page.IsValid)
            {
                return;
            }

            string name = txtName.Text.Trim();
            string email = txtEmail.Text.Trim();
            string phone = txtPhone.Text.Trim();
            string password = txtPassword.Text.Trim();

            try
            {
                // Check if email already exists
                object existing = DbHelper.ExecuteScalar("SELECT COUNT(*) FROM Admins WHERE Email = @Email", new[] {
                    DbHelper.Param("@Email", email)
                });

                if (existing != null && Convert.ToInt32(existing) > 0)
                {
                    lblMessage.Text = "An admin with this email address already exists.";
                    lblMessage.ForeColor = Color.FromArgb(180, 35, 24);
                    return;
                }

                // Insert into Admins
                string insertSql = "INSERT INTO Admins (FullName, Email, Password, Role, Phone, Department, CreatedAt) " +
                                   "VALUES (@FullName, @Email, @Password, 'Showroom Manager', @Phone, 'Operations & Inventory Management', GETDATE())";
                DbHelper.ExecuteNonQuery(insertSql, new[] {
                    DbHelper.Param("@FullName", name),
                    DbHelper.Param("@Email", email),
                    DbHelper.Param("@Password", password),
                    DbHelper.Param("@Phone", phone)
                });

                lblMessage.Text = "Registration successful! You can now <a href=\"AdminLogin.aspx\" style=\"color:#26733a;font-weight:700;text-decoration:underline;\">Sign In here</a>.";
                lblMessage.ForeColor = Color.FromArgb(24, 106, 46);

                // Clear fields
                txtName.Text = string.Empty;
                txtEmail.Text = string.Empty;
                txtPhone.Text = string.Empty;
                txtPassword.Text = string.Empty;
                txtConfirmPassword.Text = string.Empty;
            }
            catch (Exception ex)
            {
                lblMessage.Text = "Registration failed: " + ex.Message;
                lblMessage.ForeColor = Color.FromArgb(180, 35, 24);
            }
        }
    }
}
