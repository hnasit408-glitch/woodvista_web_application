using System;
using System.Collections.Generic;
using System.Linq;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace woodvista
{
    public partial class AdminRegister : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

        }
        protected void btnRegister_Click(object sender, EventArgs e)
        {
            Page.Validate("RegisterGroup");

            if (Page.IsValid)
            {
                lblMessage.Text =
                    "Validation successful! Your details are ready for registration.";
            }
            else
            {
                lblMessage.Text = "";
            }
        }
    }
}