using System;
using System.IO;
using System.Web.UI;

namespace woodvista.Admin
{
    public partial class UpdateCategory : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                lblStatus.Text = string.Empty;
                lblStatus.Visible = false;

                string id = Request.QueryString["id"];
                LoadCategoryData(id);
            }
        }

        private void LoadCategoryData(string id)
        {
            if (id == "1")
            {
                txtCategoryName.Text = "Plywood";
                txtDescription.Text = "Premium structural plywood suitable for furniture, cabinetry, and construction.";
                ucPreviewImg.Src = "../Images/plywood.jpg";
            }
            else if (id == "3")
            {
                txtCategoryName.Text = "Flush Doors";
                txtDescription.Text = "Solid core flush doors suitable for residential and commercial use.";
                ucPreviewImg.Src = "../Images/walnut.JPG";
            }
            else
            {
                // Default category (Matches the screenshot: Laminates)
                txtCategoryName.Text = "Laminates";
                txtDescription.Text = "High-quality laminates suitable for various interior applications. Available in multiple textures and finishes.";
                ucPreviewImg.Src = "../Images/laminate.jpg";
            }
        }

        protected void btnUpdateCategory_Click(object sender, EventArgs e)
        {
            Page.Validate("Category");

            if (!Page.IsValid)
            {
                return;
            }

            string categoryName = txtCategoryName.Text.Trim();
            string description = txtDescription.Text.Trim();

            if (string.IsNullOrWhiteSpace(description))
            {
                ShowStatus("Description is required.", false);
                return;
            }

            // Image Upload Handling (if new image is selected)
            if (fuCategoryImage.HasFile)
            {
                string extension = Path.GetExtension(fuCategoryImage.FileName).ToLower();
                string[] allowedExtensions = { ".jpg", ".jpeg", ".png", ".webp", ".gif", ".svg" };

                if (Array.IndexOf(allowedExtensions, extension) == -1)
                {
                    ShowStatus("Only PNG, JPG or GIF images are allowed.", false);
                    return;
                }

                if (fuCategoryImage.PostedFile.ContentLength > 10 * 1024 * 1024)
                {
                    ShowStatus("Uploaded image size must not exceed 10 MB.", false);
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
                    string savedFileName = $"cat_{safeBaseName}_{uniqueSuffix}{extension}";
                    string fullPath = Path.Combine(targetFolder, savedFileName);

                    fuCategoryImage.SaveAs(fullPath);
                    ucPreviewImg.Src = "../Images/" + savedFileName;
                }
                catch (Exception ex)
                {
                    ShowStatus("Failed to save category image: " + ex.Message, false);
                    return;
                }
            }

            // Success feedback
            ShowStatus($"Category <strong>{Server.HtmlEncode(categoryName)}</strong> was updated successfully! <a href=\"AdminCategories.aspx\" style=\"color:#246826; text-decoration:underline; font-weight:600; margin-left:8px;\">View Categories &rarr;</a>", true);
        }

        protected void btnCancel_Click(object sender, EventArgs e)
        {
            Response.Redirect("~/Admin/AdminCategories.aspx");
        }

        private void ShowStatus(string message, bool isSuccess)
        {
            lblStatus.Visible = true;
            string alertClass = isSuccess ? "uc-alert uc-alert-success" : "uc-alert uc-alert-danger";
            lblStatus.Text = $"<div class=\"{alertClass}\"><span>{message}</span></div>";
        }
    }
}
