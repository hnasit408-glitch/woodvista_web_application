Imports System.Data
Imports System.Data.SqlClient

Public Class Login
    Inherits System.Web.UI.Page

    Protected Sub Page_Load(ByVal sender As Object, ByVal e As System.EventArgs) Handles Me.Load
        If Not IsPostBack Then
            lblError.Visible = False
        End If
    End Sub

    Protected Sub cvPassword_ServerValidate(ByVal source As Object, ByVal args As ServerValidateEventArgs) Handles cvPassword.ServerValidate
        Dim password As String = args.Value
        If String.IsNullOrEmpty(password) OrElse password.Length < 6 Then
            args.IsValid = False
        Else
            args.IsValid = True
        End If
    End Sub

    Protected Sub btnSignIn_Click(ByVal sender As Object, ByVal e As EventArgs) Handles btnSignIn.Click
        Page.Validate("LoginGroup")

        If Not Page.IsValid Then
            Return
        End If

        Dim email As String = txtEmail.Text.Trim().ToLower()
        Dim password As String = txtPassword.Text

        Try
            Dim sql As String = "SELECT UserId, FullName, Email, Password FROM Users WHERE LOWER(Email) = @Email"
            Dim dt As DataTable = DbHelper.ExecuteQuery(sql, {DbHelper.Param("@Email", email)})

            If dt.Rows.Count > 0 Then
                Dim row As DataRow = dt.Rows(0)
                Dim dbPassword As String = Convert.ToString(row("Password"))

                If dbPassword = password Then
                    ' Authentication successful
                    Session("UserId") = Convert.ToInt32(row("UserId"))
                    Session("UserName") = Convert.ToString(row("FullName"))
                    Session("UserEmail") = Convert.ToString(row("Email"))

                    ' Handle Remember Me cookie if needed
                    If chkRememberMe.Checked Then
                        Dim authCookie As New HttpCookie("WoodVistaUser", email)
                        authCookie.Expires = DateTime.Now.AddDays(14)
                        Response.Cookies.Add(authCookie)
                    End If

                    Response.Redirect("~/Default.aspx", False)
                Else
                    lblError.Text = "Invalid email or password."
                    lblError.Visible = True
                End If
            Else
                lblError.Text = "No account found with this email."
                lblError.Visible = True
            End If

        Catch ex As Exception
            lblError.Text = "Error: " & ex.Message
            lblError.Visible = True
        End Try
    End Sub

End Class
