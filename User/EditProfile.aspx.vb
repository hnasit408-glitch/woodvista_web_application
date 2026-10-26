Public Class EditProfile
    Inherits System.Web.UI.Page

    Protected Sub Page_Load(ByVal sender As Object, ByVal e As System.EventArgs) Handles Me.Load
        ' Fields remain blank on load so placeholders are displayed
    End Sub

    Protected Sub btnUpdateProfile_Click(ByVal sender As Object, ByVal e As EventArgs) Handles btnUpdateProfile.Click
        ' Pure ASP.NET Server-side validation
        Page.Validate("EditProfileGroup")

        If Not Page.IsValid Then
            Return
        End If

        ' On successful validation, redirect to Profile page
        Response.Redirect("Profile.aspx")
    End Sub

End Class
