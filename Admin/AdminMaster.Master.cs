using System;

namespace woodvista.Admin
{
    public partial class AdminMaster : System.Web.UI.MasterPage
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["AdminId"] == null)
            {
                Response.Redirect("~/Admin/AdminLogin.aspx", false);
                return;
            }
        }

        public string GetNavClass(params string[] targetPages)
        {
            try
            {
                string currentPage = System.IO.Path.GetFileName(Request.Url.AbsolutePath);
                if (string.IsNullOrEmpty(currentPage)) return "nav-link";

                foreach (string page in targetPages)
                {
                    if (string.Equals(currentPage, page, StringComparison.OrdinalIgnoreCase))
                    {
                        return "nav-link active";
                    }
                }
            }
            catch
            {
                // Fallback
            }
            return "nav-link";
        }
    }
}
