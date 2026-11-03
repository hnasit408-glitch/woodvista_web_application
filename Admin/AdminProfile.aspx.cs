using System;
using System.Data;
using System.Web.UI;

namespace woodvista.Admin
{
    public partial class AdminProfile : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                if (Request.QueryString["updated"] == "1")
                {
                    pnlSuccess.Visible = true;
                }
                LoadProfile();
            }
        }

        private void LoadProfile()
        {
            int adminId = Session["AdminId"] != null ? Convert.ToInt32(Session["AdminId"]) : 1;
            string sql = "SELECT FullName, Email, Role, Phone, Department, ImageUrl FROM Admins WHERE AdminId = @Id";
            DataTable dt = DbHelper.ExecuteQuery(sql, new[] { DbHelper.Param("@Id", adminId) });

            if (dt.Rows.Count > 0)
            {
                DataRow row = dt.Rows[0];
                string name = Convert.ToString(row["FullName"]);
                string role = Convert.ToString(row["Role"]);
                string email = Convert.ToString(row["Email"]);
                string phone = row["Phone"] != DBNull.Value ? Convert.ToString(row["Phone"]) : "";
                string dept = row["Department"] != DBNull.Value ? Convert.ToString(row["Department"]) : "Operations & Inventory Management";
                string img = row["ImageUrl"] != DBNull.Value ? Convert.ToString(row["ImageUrl"]) : "Images/profile.png";

                if (string.IsNullOrWhiteSpace(img)) img = "Images/profile.png";

                litAdminName.Text = Server.HtmlEncode(name);
                litAdminRole.Text = Server.HtmlEncode(role);
                litAdminEmail.Text = Server.HtmlEncode(email);
                litAdminPhone.Text = Server.HtmlEncode(phone);
                litAdminDept.Text = Server.HtmlEncode(dept);
                imgProfile.ImageUrl = ResolveUrl("~/" + img.TrimStart('~', '/'));

                Session["AdminName"] = name;
                Session["AdminRole"] = role;
                Session["AdminEmail"] = email;
                Session["AdminImage"] = img;
            }
        }
    }
}
