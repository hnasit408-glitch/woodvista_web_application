Imports System.Data

Public Class Search
    Inherits System.Web.UI.Page

    Protected Sub Page_Load(ByVal sender As Object, ByVal e As EventArgs) Handles Me.Load
        If Not IsPostBack Then
            Dim query As String = Request.QueryString("q")
            If Not String.IsNullOrEmpty(query) Then
                txtSearchInput.Text = query
                PerformSearch(query.Trim())
            Else
                PerformSearch("")
            End If
        End If
    End Sub

    Protected Sub btnSearch_Click(ByVal sender As Object, ByVal e As EventArgs)
        Dim query As String = txtSearchInput.Text.Trim()
        If String.IsNullOrEmpty(query) Then
            Response.Redirect("~/Search.aspx", False)
        Else
            Response.Redirect("~/Search.aspx?q=" & Server.UrlEncode(query), False)
        End If
    End Sub

    Private Sub PerformSearch(keyword As String)
        Dim sql As String
        Dim dt As DataTable

        If String.IsNullOrWhiteSpace(keyword) Then
            sql = "SELECT p.ProductId, p.Name, p.Specification, p.Price, ISNULL(p.DiscountPercent, 0) AS DiscountPercent, p.ImageUrl, p.Description, ISNULL(c.Name, '') AS CategoryName " &
                  "FROM Products p LEFT JOIN Categories c ON p.CategoryId = c.CategoryId ORDER BY p.ProductId DESC"
            dt = DbHelper.ExecuteQuery(sql)
            litSearchSub.Text = "Showing all products in our catalog"
        Else
            sql = "SELECT p.ProductId, p.Name, p.Specification, p.Price, ISNULL(p.DiscountPercent, 0) AS DiscountPercent, p.ImageUrl, p.Description, ISNULL(c.Name, '') AS CategoryName " &
                  "FROM Products p LEFT JOIN Categories c ON p.CategoryId = c.CategoryId " &
                  "WHERE p.Name LIKE @Q OR p.Description LIKE @Q OR p.Specification LIKE @Q OR c.Name LIKE @Q " &
                  "ORDER BY p.ProductId DESC"
            dt = DbHelper.ExecuteQuery(sql, {DbHelper.Param("@Q", "%" & keyword & "%")})
            litSearchSub.Text = $"Showing results for: ""{Server.HtmlEncode(keyword)}"""
        End If

        If dt IsNot Nothing AndAlso dt.Rows.Count > 0 Then
            pnlNoResults.Visible = False
            rptSearchResults.Visible = True
            rptSearchResults.DataSource = dt
            rptSearchResults.DataBind()
            litResultCount.Text = $"Found {dt.Rows.Count} product(s)"
        Else
            pnlNoResults.Visible = True
            rptSearchResults.Visible = False
            litResultCount.Text = "Found 0 products"
        End If
    End Sub

End Class
