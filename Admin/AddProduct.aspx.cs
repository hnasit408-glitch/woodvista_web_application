using System;
using System.Data;
using System.IO;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace woodvista.Admin
{
    public partial class AddProduct : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                lblStatus.Text = string.Empty;
                lblStatus.Visible = false;
                LoadCategories();
            }
        }

        private void LoadCategories()
        {
            ddlCategory.Items.Clear();
            ddlCategory.Items.Add(new ListItem("Select category", ""));

            DataTable dt = DbHelper.ExecuteQuery("SELECT CategoryId, Name FROM Categories ORDER BY Name ASC");
            foreach (DataRow row in dt.Rows)
            {
                ddlCategory.Items.Add(new ListItem(Convert.ToString(row["Name"]), Convert.ToString(row["CategoryId"])));
            }
        }

        protected void btnAddProduct_Click(object sender, EventArgs e)
        {
            Page.Validate("Product");

            if (!Page.IsValid)
            {
                return;
            }

            string productName = txtProductName.Text.Trim();
            string category = ddlCategory.SelectedValue;
            string rawPrice = txtPrice.Text.Trim().Replace("₹", "").Replace("$", "").Trim();
            string rawStock = txtStock.Text.Trim();
            string description = txtDescription.Text.Trim();
            string savedFileName = string.Empty;

            if (string.IsNullOrWhiteSpace(description))
            {
                ShowStatus("Description is required.", false);
                return;
            }

            if (!fuProductImage.HasFile)
            {
                ShowStatus("Product image is required.", false);
                return;
            }

            string extension = Path.GetExtension(fuProductImage.FileName).ToLower();
            string[] allowedExtensions = { ".jpg", ".jpeg", ".png", ".webp", ".gif", ".svg" };

            if (Array.IndexOf(allowedExtensions, extension) == -1)
            {
                ShowStatus("Only SVG, PNG, JPG or GIF images are allowed.", false);
                return;
            }

            if (fuProductImage.PostedFile.ContentLength > 5 * 1024 * 1024)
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

                string safeBaseName = Path.GetFileNameWithoutExtension(fuProductImage.FileName);
                string uniqueSuffix = DateTime.Now.ToString("yyyyMMddHHmmssfff");
                savedFileName = $"{safeBaseName}_{uniqueSuffix}{extension}";
                string fullPath = Path.Combine(targetFolder, savedFileName);

                fuProductImage.SaveAs(fullPath);

                // Sync to root WebApp\Images so client side displays it too
                string rootImages = @"C:\Users\Dhruvi\source\repos\WebApp\Images";
                if (Directory.Exists(rootImages))
                {
                    File.Copy(fullPath, Path.Combine(rootImages, savedFileName), true);
                }

                decimal.TryParse(rawPrice, out decimal price);
                int.TryParse(rawStock, out int stock);
                int.TryParse(txtDiscount.Text.Trim(), out int discountPercent);
                if (discountPercent < 0 || discountPercent > 90) discountPercent = 0;

                int categoryId = 1;
                if (!int.TryParse(category, out categoryId))
                {
                    categoryId = 1;
                }

                string imageRelativePath = "Images/" + savedFileName;

                string insertSql = "INSERT INTO Products (CategoryId, Name, Description, Specification, Price, DiscountPercent, ImageUrl, Stock, CreatedAt) " +
                                   "VALUES (@CatId, @Name, @Desc, @Spec, @Price, @Disc, @Img, @Stock, GETDATE())";

                DbHelper.ExecuteNonQuery(insertSql, new[] {
                    DbHelper.Param("@CatId", categoryId),
                    DbHelper.Param("@Name", productName),
                    DbHelper.Param("@Desc", description),
                    DbHelper.Param("@Spec", productName),
                    DbHelper.Param("@Price", price),
                    DbHelper.Param("@Disc", discountPercent),
                    DbHelper.Param("@Img", imageRelativePath),
                    DbHelper.Param("@Stock", stock)
                });
            }
            catch (Exception ex)
            {
                ShowStatus("Failed to save product: " + ex.Message, false);
                return;
            }

            ShowStatus($"Product <strong>{Server.HtmlEncode(productName)}</strong> was added successfully! <a href=\"AdminProducts.aspx\" style=\"color:#246826; text-decoration:underline; font-weight:600; margin-left:8px;\">View Products &rarr;</a>", true);

            txtProductName.Text = string.Empty;
            ddlCategory.SelectedIndex = 0;
            txtPrice.Text = string.Empty;
            txtStock.Text = string.Empty;
            txtDiscount.Text = "0";
            txtDescription.Text = string.Empty;
        }

        protected void btnCancel_Click(object sender, EventArgs e)
        {
            Response.Redirect("~/Admin/AdminProducts.aspx");
        }

        private void ShowStatus(string message, bool isSuccess)
        {
            lblStatus.Visible = true;
            string alertClass = isSuccess ? "ap-alert ap-alert-success" : "ap-alert ap-alert-danger";
            lblStatus.Text = $"<div class=\"{alertClass}\"><span>{message}</span></div>";
        }
    }
}
