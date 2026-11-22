Imports System.Data

Public Class ProductDetails
    Inherits System.Web.UI.Page

    Private Function GetProductId() As Integer
        Dim idParam As String = Request.QueryString("id")
        If Not String.IsNullOrEmpty(idParam) AndAlso IsNumeric(idParam) Then
            Return Convert.ToInt32(idParam)
        End If
        Return 1
    End Function

    Protected Sub Page_Load(ByVal sender As Object, ByVal e As System.EventArgs) Handles Me.Load
        If Not IsPostBack Then
            If Request.QueryString("reviewed") = "1" Then
                pnlReviewSuccess.Visible = True
            End If

            Dim productId As Integer = GetProductId()
            LoadProduct(productId)
            LoadReviews(productId)
            SetupReviewVisibility()
        End If
    End Sub

    Private Sub SetupReviewVisibility()
        If Session("UserId") IsNot Nothing Then
            pnlReviewForm.Visible = True
            pnlLoginToReview.Visible = False
        Else
            pnlReviewForm.Visible = False
            pnlLoginToReview.Visible = True
            lnkLoginReview.NavigateUrl = "~/Login.aspx?returnUrl=" & Server.UrlEncode(Request.RawUrl)
        End If
    End Sub

    Private Sub LoadProduct(productId As Integer)
        Dim sql As String = "SELECT p.ProductId, p.Name, p.Description, p.Specification, p.Price, ISNULL(p.DiscountPercent, 0) AS DiscountPercent, p.ImageUrl, p.Stock, c.Name as CategoryName " &
                            "FROM Products p LEFT JOIN Categories c ON p.CategoryId = c.CategoryId " &
                            "WHERE p.ProductId = @Id"

        Dim dt As DataTable = DbHelper.ExecuteQuery(sql, {DbHelper.Param("@Id", productId)})

        If dt.Rows.Count > 0 Then
            Dim row As DataRow = dt.Rows(0)
            Dim name As String = Convert.ToString(row("Name"))
            Dim price As Decimal = Convert.ToDecimal(row("Price"))
            Dim discountPct As Integer = DbHelper.ToDiscountPercent(row("DiscountPercent"))
            Dim desc As String = If(IsDBNull(row("Description")), "", Convert.ToString(row("Description")))
            Dim spec As String = If(IsDBNull(row("Specification")), "", Convert.ToString(row("Specification")))
            Dim imgUrl As String = If(IsDBNull(row("ImageUrl")), "Images/woodvista.JPG", Convert.ToString(row("ImageUrl")))
            Dim stock As Integer = Convert.ToInt32(row("Stock"))
            Dim catName As String = If(IsDBNull(row("CategoryName")), "General", Convert.ToString(row("CategoryName")))

            litBreadcrumbName.Text = Server.HtmlEncode(name)
            litTitle.Text = Server.HtmlEncode(name)
            litPrice.Text = DbHelper.FormatPriceHtml(price, discountPct, True)
            litDescription.Text = Server.HtmlEncode(desc)
            litSpec.Text = Server.HtmlEncode(spec)
            litCategory.Text = Server.HtmlEncode(catName)
            imgProduct.ImageUrl = "~/" & imgUrl.TrimStart("~"c, "/"c)

            If stock > 0 Then
                litStock.Text = $"In Stock ({stock} units available)"
            Else
                litStock.Text = "Out of Stock"
            End If

            lnkAddToCart.NavigateUrl = $"~/Cart.aspx?add={productId}"
            lnkWishlist.NavigateUrl = $"~/Wishlist.aspx?add={productId}"
        Else
            Response.Redirect("~/Products.aspx", False)
        End If
    End Sub

    Private Sub LoadReviews(productId As Integer)
        Dim dt As DataTable = DbHelper.ExecuteQuery("SELECT ReviewId, ReviewerName, Rating, Comment, CreatedAt FROM Reviews WHERE ProductId = @Id ORDER BY ReviewId DESC", {
            DbHelper.Param("@Id", productId)
        })

        Dim count As Integer = dt.Rows.Count
        If count > 0 Then
            Dim sum As Integer = 0
            For Each r As DataRow In dt.Rows
                sum += Convert.ToInt32(r("Rating"))
            Next
            Dim avg As Double = Math.Round(sum / CDbl(count), 1)

            litAvgStars.Text = RenderStars(CInt(Math.Round(avg)))
            litAvgRatingText.Text = $"{avg:0.0} ({count} Review{If(count = 1, "", "s")})"
            litSummaryScore.Text = $"{avg:0.0} / 5"
            litSummaryCount.Text = count.ToString()

            pnlNoReviews.Visible = False
            rptReviews.Visible = True
            rptReviews.DataSource = dt
            rptReviews.DataBind()
        Else
            litAvgStars.Text = "&#9734;&#9734;&#9734;&#9734;&#9734;"
            litAvgRatingText.Text = "No reviews yet"
            litSummaryScore.Text = "0.0 / 5"
            litSummaryCount.Text = "0"

            pnlNoReviews.Visible = True
            rptReviews.Visible = False
        End If
    End Sub

    Protected Sub btnSubmitReview_Click(ByVal sender As Object, ByVal e As EventArgs)
        If Session("UserId") Is Nothing Then
            Response.Redirect("~/Login.aspx?returnUrl=" & Server.UrlEncode(Request.RawUrl), False)
            Return
        End If

        Page.Validate("ReviewGroup")
        If Not Page.IsValid Then
            Return
        End If

        Dim productId As Integer = GetProductId()
        Dim userId As Integer = Convert.ToInt32(Session("UserId"))
        Dim reviewerName As String = Convert.ToString(Session("UserName"))
        If String.IsNullOrWhiteSpace(reviewerName) Then reviewerName = "Verified Customer"

        Dim rating As Integer = 5
        Integer.TryParse(ddlRating.SelectedValue, rating)
        If rating < 1 OrElse rating > 5 Then rating = 5

        Dim comment As String = txtReviewComment.Text.Trim()

        DbHelper.ExecuteNonQuery("INSERT INTO Reviews (ProductId, UserId, ReviewerName, Rating, Comment, CreatedAt) VALUES (@ProductId, @UserId, @Name, @Rating, @Comment, GETDATE())", {
            DbHelper.Param("@ProductId", productId),
            DbHelper.Param("@UserId", userId),
            DbHelper.Param("@Name", reviewerName),
            DbHelper.Param("@Rating", rating),
            DbHelper.Param("@Comment", comment)
        })

        Response.Redirect($"~/ProductDetails.aspx?id={productId}&reviewed=1", False)
    End Sub

    Public Function RenderStars(rating As Integer) As String
        Dim filled As Integer = Math.Max(0, Math.Min(5, rating))
        Dim empty As Integer = 5 - filled
        Return New String("★"c, filled) & New String("☆"c, empty)
    End Function

End Class
