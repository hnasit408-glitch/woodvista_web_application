using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace woodvista
{
    public partial class AdminLogin : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

        }
        protected void btnSignIn_Click(object sender, EventArgs e)
        {
            Page.Validate("LoginGroup");

            if (Page.IsValid)
            {
                lblMessage.Text =
                    "Validation successful. This is a frontend-only login page.";
            }
            else
            {
                lblMessage.Text = "";
            }
        }
    }
}