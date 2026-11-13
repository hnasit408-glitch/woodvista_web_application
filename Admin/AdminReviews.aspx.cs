using System;
using System.Data;
using System.Web.UI;

namespace woodvista.Admin
{
    public partial class AdminReviews : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            string action = Request.QueryString["action"];
            string idParam = Request.QueryString["id"];

            if (!string.IsNullOrEmpty(action) && !string.IsNullOrEmpty(idParam) && int.TryParse(idParam, out int reviewId))
            {
                if (action.Equals("del", StringComparison.OrdinalIgnoreCase))
                {
                    DbHelper.ExecuteNonQuery("DELETE FROM Reviews WHERE ReviewId = @Id", new[] {
                        DbHelper.Param("@Id", reviewId)
                    });
                }
                Response.Redirect("~/Admin/AdminReviews.aspx", false);
                return;
            }

            if (!IsPostBack)
            {
                LoadReviews();
            }
        }

        private void LoadReviews()
        {
            string sql = "SELECT r.ReviewId, r.ProductId, r.ReviewerName, r.Rating, r.Comment, r.CreatedAt, " +
                         "ISNULL(p.Name, 'Product') AS ProductName " +
                         "FROM Reviews r LEFT JOIN Products p ON r.ProductId = p.ProductId " +
                         "ORDER BY r.ReviewId DESC";

            DataTable dt = DbHelper.ExecuteQuery(sql);
            rptReviews.DataSource = dt;
            rptReviews.DataBind();

            int total = dt.Rows.Count;
            int sum = 0;
            int fiveStars = 0;
            foreach (DataRow row in dt.Rows)
            {
                int r = Convert.ToInt32(row["Rating"]);
                sum += r;
                if (r == 5) fiveStars++;
            }

            double avg = total > 0 ? Math.Round(sum / (double)total, 1) : 0.0;
            litTotalReviews.Text = total.ToString();
            litAvgRating.Text = avg.ToString("0.0") + " &#9733;";
            litFiveStarCount.Text = fiveStars.ToString();
        }

        protected string RenderStars(int rating)
        {
            int filled = Math.Max(0, Math.Min(5, rating));
            return new string('★', filled) + new string('☆', 5 - filled);
        }
    }
}
