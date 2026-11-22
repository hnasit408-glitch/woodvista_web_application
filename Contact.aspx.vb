Public Class Contact
    Inherits System.Web.UI.Page

    Protected Sub Page_Load(ByVal sender As Object, ByVal e As System.EventArgs) Handles Me.Load
        If Not IsPostBack Then
            lblStatus.Visible = False

            If Session("UserName") IsNot Nothing AndAlso String.IsNullOrEmpty(txtFullName.Text) Then
                txtFullName.Text = Convert.ToString(Session("UserName"))
            End If
            If Session("UserEmail") IsNot Nothing AndAlso String.IsNullOrEmpty(txtEmail.Text) Then
                txtEmail.Text = Convert.ToString(Session("UserEmail"))
            End If
        End If
    End Sub

    Protected Sub btnSendMessage_Click(ByVal sender As Object, ByVal e As EventArgs) Handles btnSendMessage.Click
        Page.Validate("ContactGroup")
        If Not Page.IsValid Then
            Return
        End If

        Dim name As String = txtFullName.Text.Trim()
        Dim email As String = txtEmail.Text.Trim()
        Dim message As String = txtMessage.Text.Trim()

        Try
            Dim sql As String = "INSERT INTO ContactMessages (FullName, Email, Message, SubmittedAt, IsRead) " &
                                "VALUES (@FullName, @Email, @Message, GETDATE(), 0)"

            DbHelper.ExecuteNonQuery(sql, {
                DbHelper.Param("@FullName", name),
                DbHelper.Param("@Email", email),
                DbHelper.Param("@Message", message)
            })

            lblStatus.Text = "Thank you! Your message has been sent to our showroom team."
            lblStatus.ForeColor = System.Drawing.Color.FromArgb(36, 104, 38)
            lblStatus.BackColor = System.Drawing.Color.FromArgb(223, 243, 224)
            lblStatus.Visible = True

            txtMessage.Text = ""
        Catch ex As Exception
            lblStatus.Text = "Failed to send message: " & ex.Message
            lblStatus.ForeColor = System.Drawing.Color.FromArgb(180, 35, 24)
            lblStatus.BackColor = System.Drawing.Color.FromArgb(254, 228, 226)
            lblStatus.Visible = True
        End Try
    End Sub

End Class
