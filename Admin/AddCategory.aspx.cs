using System;
using System.IO;
using System.Web.UI;

namespace woodvista.Admin
{
    public partial class AddCategory : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                lblStatus.Text = string.Empty;
                lblStatus.Visible = false;
            }
        }

        protected void btnAddCategory_Click(object sender, EventArgs e)
        {
            Page.Validate("Category");

            if (!Page.IsValid)
            {
                return;
            }

            string categoryName = txtCategoryName.Text.Trim();
            string description = txtDescription.Text.Trim();
            string savedFileName = string.Empty;

            if (string.IsNullOrWhiteSpace(description))
            {
                ShowStatus("Description is required.", false);
                return;
            }

            // Image Upload Handling
            if (fuCategoryImage.HasFile)
            {
                string extension = Path.GetExtension(fuCategoryImage.FileName).ToLower();
                string[] allowedExtensions = { ".jpg", ".jpeg", ".png", ".webp", ".gif", ".svg" };

                if (Array.IndexOf(allowedExtensions, extension) == -1)
                {
                    ShowStatus("Only SVG, PNG, JPG or GIF images are allowed.", false);
                    return;
                }

                if (fuCategoryImage.PostedFile.ContentLength > 5 * 1024 * 1024)
                {
                    ShowStatus("Uploaded image size must not exceed 5 MB.", false);
                    return;
                }

                try
                {
                    string targetFolder = Server.MapPath("~/Images/");
                    if (!Directory.Exists(targetFolder))
                    {
                        Directory.CreateDirectory(targetFolder);
                    }

                    string safeBaseName = Path.GetFileNameWithoutExtension(fuCategoryImage.FileName);
                    string uniqueSuffix = DateTime.Now.ToString("yyyyMMddHHmmssfff");
                    savedFileName = $"category_{safeBaseName}_{uniqueSuffix}{extension}";
                    string fullPath = Path.Combine(targetFolder, savedFileName);

                    fuCategoryImage.SaveAs(fullPath);
                }
                catch (Exception ex)
                {
                    ShowStatus("Failed to save category image: " + ex.Message, false);
                    return;
                }
            }

            try
            {
                string imgPath = !string.IsNullOrEmpty(savedFileName) ? "Images/" + savedFileName : "Images/plywood.jpg";
                string sql = "INSERT INTO Categories (Name, Description, ImageUrl, CreatedAt) VALUES (@Name, @Description, @ImageUrl, GETDATE())";
                DbHelper.ExecuteNonQuery(sql, new[] {
                    DbHelper.Param("@Name", categoryName),
                    DbHelper.Param("@Description", description),
                    DbHelper.Param("@ImageUrl", imgPath)
                });

                ShowStatus($"Category <strong>{Server.HtmlEncode(categoryName)}</strong> was added successfully! <a href=\"AdminCategories.aspx\" style=\"color:#246826; text-decoration:underline; font-weight:600; margin-left:8px;\">View Categories &rarr;</a>", true);

                // Reset inputs
                txtCategoryName.Text = string.Empty;
                txtDescription.Text = string.Empty;
            }
            catch (Exception ex)
            {
                ShowStatus("Database error: " + ex.Message, false);
            }
        }

        protected void btnCancel_Click(object sender, EventArgs e)
        {
            Response.Redirect("~/Admin/AdminCategories.aspx");
        }

        private void ShowStatus(string message, bool isSuccess)
        {
            lblStatus.Visible = true;
            string alertClass = isSuccess ? "ac-alert ac-alert-success" : "ac-alert ac-alert-danger";
            lblStatus.Text = $"<div class=\"{alertClass}\"><span>{message}</span></div>";
        }
    }
}
