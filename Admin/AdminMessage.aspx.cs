using System;
using System.Data;
using System.Web.UI;

namespace woodvista.Admin
{
    public partial class AdminMessage : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            string action = Request.QueryString["action"];
            string idParam = Request.QueryString["id"];

            if (!string.IsNullOrEmpty(action) && !string.IsNullOrEmpty(idParam) && int.TryParse(idParam, out int msgId))
            {
                if (action.Equals("toggle", StringComparison.OrdinalIgnoreCase))
                {
                    DbHelper.ExecuteNonQuery("UPDATE ContactMessages SET IsRead = CASE WHEN IsRead = 1 THEN 0 ELSE 1 END WHERE MessageId = @Id", new[] {
                        DbHelper.Param("@Id", msgId)
                    });
                }
                else if (action.Equals("del", StringComparison.OrdinalIgnoreCase))
                {
                    DbHelper.ExecuteNonQuery("DELETE FROM ContactMessages WHERE MessageId = @Id", new[] {
                        DbHelper.Param("@Id", msgId)
                    });
                }
                Response.Redirect("~/Admin/AdminMessage.aspx", false);
                return;
            }

            if (!IsPostBack)
            {
                LoadMessages();
            }
        }

        private void LoadMessages()
        {
            string sql = "SELECT MessageId, FullName, Email, Message, SubmittedAt, IsRead FROM ContactMessages ORDER BY MessageId DESC";
            DataTable dt = DbHelper.ExecuteQuery(sql);

            if (dt.Rows.Count == 0)
            {
                // If empty, insert a welcome message
                DbHelper.ExecuteNonQuery("INSERT INTO ContactMessages (FullName, Email, Message, SubmittedAt, IsRead) " +
                                         "VALUES (N'Eleanor Vance', 'eleanor.v@example.com', N'Inquiry regarding bulk order of Oak Veneer for showroom project.', GETDATE(), 0)");
                dt = DbHelper.ExecuteQuery(sql);
            }

            rptMessages.DataSource = dt;
            rptMessages.DataBind();
        }
    }
}
