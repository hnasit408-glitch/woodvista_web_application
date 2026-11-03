using System;
using System.Collections.Generic;
using System.Data;
using System.Data.SqlClient;
using System.Drawing;
using System.IO;
using System.Web.UI;

namespace woodvista.Admin
{
    public partial class AdminEditProfile : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                LoadAdminData();
            }
        }

        private void LoadAdminData()
        {
            int adminId = Session["AdminId"] != null ? Convert.ToInt32(Session["AdminId"]) : 1;
            string sql = "SELECT FullName, Email, Phone, Role, Department, ImageUrl FROM Admins WHERE AdminId = @Id";
            DataTable dt = DbHelper.ExecuteQuery(sql, new[] { DbHelper.Param("@Id", adminId) });

            if (dt.Rows.Count > 0)
            {
                DataRow row = dt.Rows[0];
                string fullName = Convert.ToString(row["FullName"]);
                string role = IfNull(row["Role"], "Showroom Manager");
                string img = IfNull(row["ImageUrl"], "Images/profile.png");
                if (string.IsNullOrWhiteSpace(img)) img = "Images/profile.png";

                litHeaderName.Text = Server.HtmlEncode(fullName);
                litHeaderRole.Text = Server.HtmlEncode(role);
                txtFullName.Text = fullName;
                txtEmail.Text = Convert.ToString(row["Email"]);
                txtPhone.Text = IfNull(row["Phone"], "");
                txtDepartment.Text = IfNull(row["Department"], "Operations & Inventory Management");
                imgProfile.ImageUrl = ResolveUrl("~/" + img.TrimStart('~', '/'));
            }
        }

        protected void btnUpdateProfile_Click(object sender, EventArgs e)
        {
            Page.Validate("EditProfileGroup");
            if (!Page.IsValid)
            {
                return;
            }

            int adminId = Session["AdminId"] != null ? Convert.ToInt32(Session["AdminId"]) : 1;
            string name = txtFullName.Text.Trim();
            string email = txtEmail.Text.Trim();
            string phone = txtPhone.Text.Trim();
            string dept = txtDepartment.Text.Trim();
            string newPassword = txtPassword.Text.Trim();
            string newImagePath = null;

            if (string.IsNullOrWhiteSpace(dept))
            {
                dept = "Operations & Inventory Management";
            }

            // Handle optional profile photo upload
            if (fuProfilePhoto.HasFile)
            {
                string extension = Path.GetExtension(fuProfilePhoto.FileName).ToLower();
                string[] allowedExtensions = { ".jpg", ".jpeg", ".png", ".webp", ".gif" };

                if (Array.IndexOf(allowedExtensions, extension) == -1)
                {
                    ShowError("Only JPG, JPEG, PNG, WEBP or GIF images are allowed.");
                    return;
                }

                if (fuProfilePhoto.PostedFile.ContentLength > 5 * 1024 * 1024)
                {
                    ShowError("Profile photo size must not exceed 5 MB.");
                    return;
                }

                try
                {
                    string targetFolder = Server.MapPath("~/Images/");
                    if (!Directory.Exists(targetFolder))
                    {
                        Directory.CreateDirectory(targetFolder);
                    }

                    string fileName = $"admin_{adminId}_{DateTime.Now:yyyyMMddHHmmssfff}{extension}";
                    string fullPath = Path.Combine(targetFolder, fileName);
                    fuProfilePhoto.SaveAs(fullPath);

                    newImagePath = "Images/" + fileName;
                }
                catch (Exception ex)
                {
                    ShowError("Failed to upload profile photo: " + ex.Message);
                    return;
                }
            }

            try
            {
                var setClauses = new List<string>
                {
                    "FullName = @FullName",
                    "Email = @Email",
                    "Phone = @Phone",
                    "Department = @Department",
                    "UpdatedAt = GETDATE()"
                };

                var parameters = new List<SqlParameter>
                {
                    DbHelper.Param("@FullName", name),
                    DbHelper.Param("@Email", email),
                    DbHelper.Param("@Phone", phone),
                    DbHelper.Param("@Department", dept),
                    DbHelper.Param("@Id", adminId)
                };

                if (!string.IsNullOrEmpty(newPassword))
                {
                    setClauses.Add("Password = @Password");
                    parameters.Add(DbHelper.Param("@Password", newPassword));
                }

                if (newImagePath != null)
                {
                    setClauses.Add("ImageUrl = @ImageUrl");
                    parameters.Add(DbHelper.Param("@ImageUrl", newImagePath));
                }

                string sql = $"UPDATE Admins SET {string.Join(", ", setClauses)} WHERE AdminId = @Id";
                DbHelper.ExecuteNonQuery(sql, parameters.ToArray());

                Session["AdminName"] = name;
                Session["AdminEmail"] = email;
                if (newImagePath != null)
                {
                    Session["AdminImage"] = newImagePath;
                }

                Response.Redirect("~/Admin/AdminProfile.aspx?updated=1", false);
            }
            catch (Exception ex)
            {
                ShowError("Failed to update profile: " + ex.Message);
            }
        }

        protected void btnCancel_Click(object sender, EventArgs e)
        {
            Response.Redirect("~/Admin/AdminProfile.aspx", false);
        }

        private void ShowError(string message)
        {
            lblStatus.Text = message;
            lblStatus.BackColor = Color.FromArgb(254, 228, 226);
            lblStatus.ForeColor = Color.FromArgb(180, 35, 24);
            lblStatus.Visible = true;
        }

        private static string IfNull(object val, string fallback)
        {
            if (val == null || val == DBNull.Value) return fallback;
            return Convert.ToString(val);
        }
    }
}
