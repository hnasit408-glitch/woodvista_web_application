Public Class Register
    Inherits System.Web.UI.Page

    Protected Sub Page_Load(ByVal sender As Object, ByVal e As System.EventArgs) Handles Me.Load
    End Sub

    Protected Sub btnRegister_Click(ByVal sender As Object, ByVal e As EventArgs) Handles btnRegister.Click
        ' Trigger pure ASP.NET server-side validation (Zero JavaScript)
        Page.Validate("RegisterGroup")

        If Not Page.IsValid Then
            Return
        End If

        ' Pure frontend flow: directly open Home Page
        Response.Redirect("~/Default.aspx")
    End Sub

End Class
