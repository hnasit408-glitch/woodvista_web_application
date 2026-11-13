using System;
using System.Data;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace woodvista.Admin
{
    public partial class AdminOffers : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            string action = Request.QueryString["action"];
            string idParam = Request.QueryString["id"];

            if (!string.IsNullOrEmpty(action) && !string.IsNullOrEmpty(idParam) && int.TryParse(idParam, out int prodId))
            {
                if (action.Equals("clear", StringComparison.OrdinalIgnoreCase))
                {
                    DbHelper.ExecuteNonQuery("UPDATE Products SET DiscountPercent = 0 WHERE ProductId = @Id", new[] {
                        DbHelper.Param("@Id", prodId)
                    });
                }
                Response.Redirect("~/Admin/AdminOffers.aspx?cleared=1", false);
                return;
            }

            if (!IsPostBack)
            {
                if (Request.QueryString["cleared"] == "1")
                {
                    ShowStatus("Product offer removed successfully.", true);
                }
                LoadProductDropdown();
                LoadOffersTable();
            }
        }

        private void LoadProductDropdown()
        {
            ddlOfferProduct.Items.Clear();
            ddlOfferProduct.Items.Add(new ListItem("Select product...", ""));

            DataTable dt = DbHelper.ExecuteQuery("SELECT ProductId, Name, ISNULL(DiscountPercent, 0) AS DiscountPercent FROM Products ORDER BY Name ASC");
            foreach (DataRow row in dt.Rows)
            {
                int pct = Convert.ToInt32(row["DiscountPercent"]);
                string label = pct > 0 ? $"{row["Name"]} ({pct}% OFF)" : Convert.ToString(row["Name"]);
                ddlOfferProduct.Items.Add(new ListItem(label, Convert.ToString(row["ProductId"])));
            }
        }

        private void LoadOffersTable()
        {
            string sql = "SELECT p.ProductId, p.Name, p.ImageUrl, p.Price, ISNULL(p.DiscountPercent, 0) AS DiscountPercent, " +
                         "CAST(ROUND(p.Price * (100 - ISNULL(p.DiscountPercent, 0)) / 100.0, 2) AS DECIMAL(18,2)) AS OfferPrice, " +
                         "ISNULL(c.Name, 'General') AS CategoryName " +
                         "FROM Products p LEFT JOIN Categories c ON p.CategoryId = c.CategoryId " +
                         "ORDER BY CASE WHEN ISNULL(p.DiscountPercent, 0) > 0 THEN 0 ELSE 1 END, p.DiscountPercent DESC, p.ProductId DESC";

            DataTable dt = DbHelper.ExecuteQuery(sql);
            rptOffers.DataSource = dt;
            rptOffers.DataBind();
        }

        protected void btnSaveOffer_Click(object sender, EventArgs e)
        {
            Page.Validate("OfferGroup");
            if (!Page.IsValid)
            {
                return;
            }

            if (!int.TryParse(ddlOfferProduct.SelectedValue, out int prodId) ||
                !int.TryParse(txtDiscountPercent.Text.Trim(), out int pct) ||
                pct < 0 || pct > 90)
            {
                ShowStatus("Please enter a valid product and discount percentage (0-90).", false);
                return;
            }

            DbHelper.ExecuteNonQuery("UPDATE Products SET DiscountPercent = @Pct WHERE ProductId = @Id", new[] {
                DbHelper.Param("@Pct", pct),
                DbHelper.Param("@Id", prodId)
            });

            ShowStatus(pct > 0 ? $"Applied {pct}% OFF offer successfully." : "Offer cleared from product.", true);
            txtDiscountPercent.Text = string.Empty;
            LoadProductDropdown();
            LoadOffersTable();
        }

        private void ShowStatus(string message, bool isSuccess)
        {
            lblOfferStatus.Visible = true;
            string cls = isSuccess ? "offer-alert offer-alert-ok" : "offer-alert offer-alert-err";
            lblOfferStatus.Text = $"<div class=\"{cls}\">{Server.HtmlEncode(message)}</div>";
        }
    }
}
