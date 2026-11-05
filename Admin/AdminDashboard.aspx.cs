using System;
using System.Data;
using System.Web.UI;

namespace woodvista.Admin
{
    public partial class AdminDashboard : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                LoadStats();
                LoadRecentOffers();
                LoadRecentReviews();
                LoadAdmins();
            }
        }

        private void LoadStats()
        {
            try
            {
                object prodCount = DbHelper.ExecuteScalar("SELECT COUNT(*) FROM Products");
                object userCount = DbHelper.ExecuteScalar("SELECT COUNT(*) FROM Users");
                object orderCount = DbHelper.ExecuteScalar("SELECT COUNT(*) FROM Orders");
                object msgCount = DbHelper.ExecuteScalar("SELECT COUNT(*) FROM ContactMessages");
                object offerCount = DbHelper.ExecuteScalar("SELECT COUNT(*) FROM Products WHERE ISNULL(DiscountPercent, 0) > 0");
                object reviewCount = DbHelper.ExecuteScalar("SELECT COUNT(*) FROM Reviews");
                object avgObj = DbHelper.ExecuteScalar("SELECT AVG(CAST(Rating AS FLOAT)) FROM Reviews");

                litProdCount.Text = prodCount != null ? prodCount.ToString() : "0";
                litUserCount.Text = userCount != null ? userCount.ToString() : "0";
                litOrderCount.Text = orderCount != null ? orderCount.ToString() : "0";
                litMsgCount.Text = msgCount != null ? msgCount.ToString() : "0";
                litOfferCount.Text = offerCount != null ? offerCount.ToString() : "0";
                litReviewCount.Text = reviewCount != null ? reviewCount.ToString() : "0";

                double avg = (avgObj != null && avgObj != DBNull.Value) ? Math.Round(Convert.ToDouble(avgObj), 1) : 0.0;
                litAvgRating.Text = avg.ToString("0.0") + " &#9733;";
            }
            catch
            {
                litProdCount.Text = "0";
                litUserCount.Text = "0";
                litOrderCount.Text = "0";
                litMsgCount.Text = "0";
                litOfferCount.Text = "0";
                litReviewCount.Text = "0";
                litAvgRating.Text = "0.0 &#9733;";
            }
        }

        private void LoadRecentOffers()
        {
            try
            {
                string sql = "SELECT TOP 5 Name, ISNULL(DiscountPercent, 0) AS DiscountPercent, " +
                             "CAST(ROUND(Price * (100 - ISNULL(DiscountPercent, 0)) / 100.0, 2) AS DECIMAL(18,2)) AS OfferPrice " +
                             "FROM Products WHERE ISNULL(DiscountPercent, 0) > 0 ORDER BY DiscountPercent DESC, ProductId ASC";
                rptDashboardOffers.DataSource = DbHelper.ExecuteQuery(sql);
                rptDashboardOffers.DataBind();
            }
            catch { }
        }

        private void LoadRecentReviews()
        {
            try
            {
                string sql = "SELECT TOP 5 r.Rating, r.Comment, ISNULL(p.Name, 'Product') AS ProductName " +
                             "FROM Reviews r LEFT JOIN Products p ON r.ProductId = p.ProductId ORDER BY r.ReviewId DESC";
                rptDashboardReviews.DataSource = DbHelper.ExecuteQuery(sql);
                rptDashboardReviews.DataBind();
            }
            catch { }
        }

        protected string RenderStars(int rating)
        {
            int filled = Math.Max(0, Math.Min(5, rating));
            return new string('★', filled) + new string('☆', 5 - filled);
        }

        private void LoadAdmins()
        {
            try
            {
                string sql = "SELECT AdminId, FullName, Email, Role, CreatedAt FROM Admins ORDER BY AdminId ASC";
                DataTable dt = DbHelper.ExecuteQuery(sql);

                if (dt.Rows.Count == 0)
                {
                    DbHelper.ExecuteNonQuery("INSERT INTO Admins (FullName, Email, Password, Role, Phone, CreatedAt) " +
                                             "VALUES (N'Eleanor Vance', 'admin@woodvista.com', 'admin123', 'Showroom Manager', '+91 9876543210', GETDATE())");
                    dt = DbHelper.ExecuteQuery(sql);
                }

                rptDashboardAdmins.DataSource = dt;
                rptDashboardAdmins.DataBind();
            }
            catch
            {
            }
        }
    }
}
