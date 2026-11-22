Imports System.Data.SqlClient

Public Class Register
    Inherits System.Web.UI.Page

    Protected Sub Page_Load(ByVal sender As Object, ByVal e As System.EventArgs) Handles Me.Load
        If Not IsPostBack Then
            lblError.Visible = False
        End If
    End Sub

    Protected Sub btnRegister_Click(ByVal sender As Object, ByVal e As EventArgs) Handles btnRegister.Click
        Page.Validate("RegisterGroup")

        If Not Page.IsValid Then
            Return
        End If

        Dim fullName As String = txtFullName.Text.Trim()
        Dim email As String = txtEmail.Text.Trim().ToLower()
        Dim password As String = txtPassword.Text

        Try
            ' Check if email already exists
            Dim checkSql As String = "SELECT COUNT(*) FROM Users WHERE LOWER(Email) = @Email"
            Dim count As Integer = Convert.ToInt32(DbHelper.ExecuteScalar(checkSql, {DbHelper.Param("@Email", email)}))

            If count > 0 Then
                lblError.Text = "An account with this email address already exists."
                lblError.Visible = True
                Return
            End If

            ' Insert new user
            Dim insertSql As String = "INSERT INTO Users (FullName, Email, Password, CreatedAt) VALUES (@FullName, @Email, @Password, GETDATE()); SELECT SCOPE_IDENTITY();"
            Dim newId As Object = DbHelper.ExecuteScalar(insertSql, {
                DbHelper.Param("@FullName", fullName),
                DbHelper.Param("@Email", email),
                DbHelper.Param("@Password", password)
            })

            If newId IsNot Nothing AndAlso Not IsDBNull(newId) Then
                Session("UserId") = Convert.ToInt32(newId)
                Session("UserName") = fullName
                Session("UserEmail") = email

                Response.Redirect("~/Default.aspx", False)
            Else
                lblError.Text = "Failed to create account. Please try again."
                lblError.Visible = True
            End If

        Catch ex As Exception
            lblError.Text = "Error: " & ex.Message
            lblError.Visible = True
        End Try
    End Sub

End Class
