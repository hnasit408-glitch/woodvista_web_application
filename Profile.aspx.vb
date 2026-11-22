Imports System.Data

Public Class Profile
    Inherits System.Web.UI.Page

    Protected Sub Page_Load(ByVal sender As Object, ByVal e As System.EventArgs) Handles Me.Load
        If Session("UserId") Is Nothing Then
            Response.Redirect("~/Login.aspx", False)
            Return
        End If

        If Not IsPostBack Then
            If Request.QueryString("updated") = "1" Then
                pnlSuccess.Visible = True
            Else
                pnlSuccess.Visible = False
            End If

            LoadUserProfile()
        End If
    End Sub

    Private Sub LoadUserProfile()
        Dim userId As Integer = Convert.ToInt32(Session("UserId"))
        Dim sql As String = "SELECT FullName, Email, Phone, Address, CreatedAt, ImageUrl FROM Users WHERE UserId = @UserId"
        Dim dt As DataTable = DbHelper.ExecuteQuery(sql, {DbHelper.Param("@UserId", userId)})

        If dt.Rows.Count > 0 Then
            Dim row As DataRow = dt.Rows(0)
            Dim name As String = Convert.ToString(row("FullName"))
            Dim email As String = Convert.ToString(row("Email"))
            Dim phone As String = If(IsDBNull(row("Phone")), "", Convert.ToString(row("Phone")))
            Dim address As String = If(IsDBNull(row("Address")), "", Convert.ToString(row("Address")))
            Dim createdAt As DateTime = If(IsDBNull(row("CreatedAt")), DateTime.Now, Convert.ToDateTime(row("CreatedAt")))
            Dim img As String = If(IsDBNull(row("ImageUrl")), "Images/avatar-alex.jpg", Convert.ToString(row("ImageUrl")))
            If String.IsNullOrWhiteSpace(img) Then img = "Images/avatar-alex.jpg"

            imgProfileAvatar.ImageUrl = ResolveUrl("~/" & img.TrimStart("~"c, "/"c))
            litSidebarName.Text = Server.HtmlEncode(name)
            litFullName.Text = Server.HtmlEncode(name)
            litEmail.Text = Server.HtmlEncode(email)
            litPhone.Text = If(String.IsNullOrWhiteSpace(phone), "Not provided", Server.HtmlEncode(phone))
            litAddress.Text = If(String.IsNullOrWhiteSpace(address), "Not provided", Server.HtmlEncode(address))
            litMemberSince.Text = createdAt.ToString("MMMM yyyy")
        End If
    End Sub

    Protected Sub btnSignOut_Click(ByVal sender As Object, ByVal e As EventArgs)
        Session.Clear()
        Session.Abandon()

        If Request.Cookies("WoodVistaUser") IsNot Nothing Then
            Dim c As New HttpCookie("WoodVistaUser")
            c.Expires = DateTime.Now.AddDays(-1)
            Response.Cookies.Add(c)
        End If

        Response.Redirect("~/Login.aspx", False)
    End Sub

End Class
