Imports System.Data
Imports System.Data.SqlClient
Imports System.IO

Public Class EditProfile
    Inherits System.Web.UI.Page

    Protected Sub Page_Load(ByVal sender As Object, ByVal e As System.EventArgs) Handles Me.Load
        If Session("UserId") Is Nothing Then
            Response.Redirect("~/Login.aspx", False)
            Return
        End If

        If Not IsPostBack Then
            lblMsg.Visible = False
            LoadUserData()
        End If
    End Sub

    Private Sub LoadUserData()
        Dim userId As Integer = Convert.ToInt32(Session("UserId"))
        Dim sql As String = "SELECT FullName, Email, Phone, Address, ImageUrl FROM Users WHERE UserId = @UserId"
        Dim dt As DataTable = DbHelper.ExecuteQuery(sql, {DbHelper.Param("@UserId", userId)})

        If dt.Rows.Count > 0 Then
            Dim row As DataRow = dt.Rows(0)
            txtProfileName.Text = Convert.ToString(row("FullName"))
            txtEmail.Text = Convert.ToString(row("Email"))
            txtPhone.Text = If(IsDBNull(row("Phone")), "", Convert.ToString(row("Phone")))
            txtAddress.Text = If(IsDBNull(row("Address")), "", Convert.ToString(row("Address")))

            Dim img As String = If(IsDBNull(row("ImageUrl")), "Images/avatar-alex.jpg", Convert.ToString(row("ImageUrl")))
            If String.IsNullOrWhiteSpace(img) Then img = "Images/avatar-alex.jpg"
            imgProfilePreview.ImageUrl = ResolveUrl("~/" & img.TrimStart("~"c, "/"c))
        End If
    End Sub

    Protected Sub btnUpdateProfile_Click(ByVal sender As Object, ByVal e As EventArgs) Handles btnUpdateProfile.Click
        Page.Validate("EditProfileGroup")

        If Not Page.IsValid Then
            Return
        End If

        Dim userId As Integer = Convert.ToInt32(Session("UserId"))
        Dim name As String = txtProfileName.Text.Trim()
        Dim email As String = txtEmail.Text.Trim()
        Dim phone As String = txtPhone.Text.Trim()
        Dim address As String = txtAddress.Text.Trim()
        Dim newImagePath As String = Nothing

        If fuProfilePhoto.HasFile Then
            Dim extension As String = Path.GetExtension(fuProfilePhoto.FileName).ToLower()
            Dim allowedExtensions As String() = {".jpg", ".jpeg", ".png", ".webp", ".gif"}

            If Array.IndexOf(allowedExtensions, extension) = -1 Then
                ShowError("Only JPG, JPEG, PNG, WEBP or GIF images are allowed.")
                Return
            End If

            If fuProfilePhoto.PostedFile.ContentLength > 5 * 1024 * 1024 Then
                ShowError("Profile photo size must not exceed 5 MB.")
                Return
            End If

            Try
                Dim targetFolder As String = Server.MapPath("~/Images/")
                If Not Directory.Exists(targetFolder) Then
                    Directory.CreateDirectory(targetFolder)
                End If

                Dim fileName As String = $"user_{userId}_{DateTime.Now:yyyyMMddHHmmssfff}{extension}"
                Dim fullPath As String = Path.Combine(targetFolder, fileName)
                fuProfilePhoto.SaveAs(fullPath)
                newImagePath = "Images/" & fileName
            Catch ex As Exception
                ShowError("Failed to upload profile photo: " & ex.Message)
                Return
            End Try
        End If

        Try
            Dim sql As String
            Dim paramsList As New List(Of SqlParameter) From {
                DbHelper.Param("@FullName", name),
                DbHelper.Param("@Email", email),
                DbHelper.Param("@Phone", phone),
                DbHelper.Param("@Address", address),
                DbHelper.Param("@UserId", userId)
            }

            If newImagePath IsNot Nothing Then
                sql = "UPDATE Users SET FullName = @FullName, Email = @Email, Phone = @Phone, Address = @Address, ImageUrl = @ImageUrl, UpdatedAt = GETDATE() WHERE UserId = @UserId"
                paramsList.Add(DbHelper.Param("@ImageUrl", newImagePath))
            Else
                sql = "UPDATE Users SET FullName = @FullName, Email = @Email, Phone = @Phone, Address = @Address, UpdatedAt = GETDATE() WHERE UserId = @UserId"
            End If

            DbHelper.ExecuteNonQuery(sql, paramsList.ToArray())

            Session("UserName") = name
            Session("UserEmail") = email
            If newImagePath IsNot Nothing Then
                Session("UserImage") = newImagePath
            End If

            Response.Redirect("~/Profile.aspx?updated=1", False)
        Catch ex As Exception
            ShowError("Failed to update profile: " & ex.Message)
        End Try
    End Sub

    Private Sub ShowError(ByVal message As String)
        lblMsg.Text = message
        lblMsg.ForeColor = System.Drawing.Color.FromArgb(180, 35, 24)
        lblMsg.BackColor = System.Drawing.Color.FromArgb(254, 228, 226)
        lblMsg.Visible = True
    End Sub

End Class
