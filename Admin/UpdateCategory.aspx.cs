using System;
using System.Data;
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
            if (int.TryParse(id, out int catId))
            {
                DataTable dt = DbHelper.ExecuteQuery("SELECT Name, Description, ImageUrl FROM Categories WHERE CategoryId = @Id", new[] {
                    DbHelper.Param("@Id", catId)
                });

                if (dt.Rows.Count > 0)
                {
                    DataRow row = dt.Rows[0];
                    txtCategoryName.Text = Convert.ToString(row["Name"]);
                    txtDescription.Text = Convert.ToString(row["Description"]);
                    string img = Convert.ToString(row["ImageUrl"]);
                    if (!string.IsNullOrEmpty(img))
                    {
                        ucPreviewImg.Src = ResolveUrl("~/" + img);
                    }
                    return;
                }
            }

            txtCategoryName.Text = "Laminates";
            txtDescription.Text = "High-quality laminates suitable for various interior applications.";
            ucPreviewImg.Src = "../Images/laminate.jpg";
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
            string savedFileName = string.Empty;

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
                    savedFileName = $"cat_{safeBaseName}_{uniqueSuffix}{extension}";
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

            try
            {
                string id = Request.QueryString["id"];
                if (int.TryParse(id, out int catId))
                {
                    if (!string.IsNullOrEmpty(savedFileName))
                    {
                        DbHelper.ExecuteNonQuery("UPDATE Categories SET Name = @Name, Description = @Description, ImageUrl = @ImageUrl WHERE CategoryId = @Id", new[] {
                            DbHelper.Param("@Name", categoryName),
                            DbHelper.Param("@Description", description),
                            DbHelper.Param("@ImageUrl", "Images/" + savedFileName),
                            DbHelper.Param("@Id", catId)
                        });
                    }
                    else
                    {
                        DbHelper.ExecuteNonQuery("UPDATE Categories SET Name = @Name, Description = @Description WHERE CategoryId = @Id", new[] {
                            DbHelper.Param("@Name", categoryName),
                            DbHelper.Param("@Description", description),
                            DbHelper.Param("@Id", catId)
                        });
                    }

                    ShowStatus($"Category <strong>{Server.HtmlEncode(categoryName)}</strong> was updated successfully! <a href=\"AdminCategories.aspx\" style=\"color:#246826; text-decoration:underline; font-weight:600; margin-left:8px;\">View Categories &rarr;</a>", true);
                }
                else
                {
                    ShowStatus("Invalid category ID.", false);
                }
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
