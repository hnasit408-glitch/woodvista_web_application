Public Class Login
    Inherits System.Web.UI.Page

    Protected Sub Page_Load(ByVal sender As Object, ByVal e As System.EventArgs) Handles Me.Load
    End Sub

    ''' <summary>
    ''' Pure ASP.NET Server-side validation event for Password CustomValidator
    ''' </summary>
    Protected Sub cvPassword_ServerValidate(ByVal source As Object, ByVal args As ServerValidateEventArgs) Handles cvPassword.ServerValidate
        Dim password As String = args.Value

        ' Server-side validation: ensure password is at least 6 characters
        If String.IsNullOrEmpty(password) OrElse password.Length < 6 Then
            args.IsValid = False
        Else
            args.IsValid = True
        End If
    End Sub

    Protected Sub btnSignIn_Click(ByVal sender As Object, ByVal e As EventArgs) Handles btnSignIn.Click
        ' Trigger pure ASP.NET server-side validation (Zero JavaScript)
        Page.Validate("LoginGroup")

        If Not Page.IsValid Then
            Return
        End If

        ' Pure frontend flow: directly open Home Page
        Response.Redirect("~/Default.aspx")
    End Sub

End Class
