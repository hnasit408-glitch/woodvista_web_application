<%@ Page Title="Product Details" Language="vb" AutoEventWireup="false" MasterPageFile="~/Site1.Master" CodeBehind="ProductDetails.aspx.vb" Inherits="WebApp.ProductDetails" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style>
        .wv-detail-rating-summary {
            display: inline-flex;
            align-items: center;
            gap: 8px;
            margin: 6px 0 14px;
            padding: 5px 12px;
            background: #fdf6ee;
            border: 1px solid #eedbc6;
            border-radius: 20px;
            font-size: 13.5px;
            color: #60350f;
            font-weight: 600;
        }
        .wv-stars-gold {
            color: #d97706;
            letter-spacing: 1px;
            font-size: 15px;
        }
        .wv-reviews-section {
            max-width: 1180px;
            margin: 24px auto 70px;
            padding: 0 24px;
        }
        .wv-reviews-card {
            background: #fff;
            border: 1px solid #e7e2df;
            border-radius: 12px;
            padding: 28px 32px;
            box-shadow: 0 2px 10px rgba(0,0,0,0.03);
        }
        .wv-reviews-header {
            display: flex;
            justify-content: space-between;
            align-items: center;
            flex-wrap: wrap;
            gap: 16px;
            padding-bottom: 20px;
            border-bottom: 1px solid #ece7e3;
            margin-bottom: 24px;
        }
        .wv-reviews-title {
            margin: 0;
            font-size: 22px;
            font-weight: 700;
            color: #60350f;
        }
        .wv-review-form-box {
            background: #faf8f7;
            border: 1px solid #e7e2df;
            border-radius: 10px;
            padding: 22px;
            margin-bottom: 28px;
        }
        .wv-star-picker {
            display: inline-flex;
            gap: 6px;
            align-items: center;
            margin-bottom: 12px;
        }
        .wv-star-btn {
            background: none;
            border: none;
            font-size: 26px;
            line-height: 1;
            cursor: pointer;
            color: #d1c7bf;
            padding: 0 2px;
            transition: transform 0.1s ease, color 0.1s ease;
        }
        .wv-star-btn.active {
            color: #d97706;
        }
        .wv-star-btn:hover {
            transform: scale(1.12);
        }
        .wv-review-item {
            padding: 18px 0;
            border-bottom: 1px solid #f0ebe7;
        }
        .wv-review-item:last-child {
            border-bottom: none;
        }
        .wv-review-top {
            display: flex;
            justify-content: space-between;
            align-items: center;
            flex-wrap: wrap;
            gap: 10px;
            margin-bottom: 8px;
        }
        .wv-reviewer-info {
            display: flex;
            align-items: center;
            gap: 10px;
        }
        .wv-reviewer-avatar {
            width: 34px;
            height: 34px;
            border-radius: 50%;
            background: #f3eae2;
            color: #60350f;
            font-weight: 700;
            font-size: 13px;
            display: flex;
            align-items: center;
            justify-content: center;
        }
        .wv-reviewer-name {
            font-weight: 700;
            color: #292522;
            font-size: 14.5px;
        }
        .wv-review-date {
            font-size: 12.5px;
            color: #8c827a;
        }
        .wv-review-comment {
            margin: 0;
            font-size: 14px;
            line-height: 1.55;
            color: #4a433e;
        }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <!-- Breadcrumb Navigation -->
    <div class="wv-breadcrumb-container">
        <nav class="wv-breadcrumb" aria-label="Breadcrumb">
            <a href="Default.aspx">Home</a>
            <span class="wv-breadcrumb-separator">&gt;</span>
            <a href="Products.aspx">Products</a>
            <span class="wv-breadcrumb-separator">&gt;</span>
            <span class="wv-breadcrumb-current"><asp:Literal ID="litBreadcrumbName" runat="server">Product Details</asp:Literal></span>
        </nav>
    </div>

    <!-- Product Detail Container -->
    <div class="wv-product-detail-container">
        <!-- Left: Image Gallery -->
        <div class="wv-detail-gallery">
            <div class="wv-detail-main-img-box">
                <asp:Image ID="imgProduct" runat="server" CssClass="wv-detail-main-img" AlternateText="Product Image" />
            </div>
        </div>

        <!-- Right: Product Information & Purchase -->
        <div class="wv-detail-info">
            <h1 class="wv-detail-title"><asp:Literal ID="litTitle" runat="server">Product Name</asp:Literal></h1>

            <div class="wv-detail-rating-summary">
                <span class="wv-stars-gold"><asp:Literal ID="litAvgStars" runat="server">&#9733;&#9733;&#9733;&#9733;&#9733;</asp:Literal></span>
                <span><asp:Literal ID="litAvgRatingText" runat="server">0.0 (0 Reviews)</asp:Literal></span>
            </div>
            
            <div class="wv-detail-price-wrap">
                <span class="wv-detail-price"><asp:Literal ID="litPrice" runat="server">&#8377;0.00</asp:Literal></span>
            </div>

            <p class="wv-detail-description">
                <asp:Literal ID="litDescription" runat="server"></asp:Literal>
            </p>

            <div class="wv-detail-specs">
                <p><strong>Specification:</strong> <asp:Literal ID="litSpec" runat="server"></asp:Literal></p>
                <p><strong>Stock Status:</strong> <asp:Literal ID="litStock" runat="server">In Stock</asp:Literal></p>
                <p><strong>Category:</strong> <asp:Literal ID="litCategory" runat="server">-</asp:Literal></p>
            </div>

            <!-- Action Buttons -->
            <div class="wv-detail-action-row" style="margin-top: 24px;">
                <asp:HyperLink ID="lnkAddToCart" runat="server" CssClass="wv-btn-detail-add-cart">
                    <svg viewBox="0 0 24 24" fill="none" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
                        <circle cx="9" cy="21" r="1"></circle>
                        <circle cx="20" cy="21" r="1"></circle>
                        <path d="M1 1h4l2.68 13.39a2 2 0 0 0 2 1.61h9.72a2 2 0 0 0 2-1.61L23 6H6"></path>
                    </svg>
                    Add to Cart
                </asp:HyperLink>
                <asp:HyperLink ID="lnkWishlist" runat="server" CssClass="wv-btn-detail-wishlist" ToolTip="Add to Wishlist">
                    <svg viewBox="0 0 24 24" fill="none" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round">
                        <path d="M20.84 4.61a5.5 5.5 0 0 0-7.78 0L12 5.67l-1.06-1.06a5.5 5.5 0 0 0-7.78 7.78l1.06 1.06L12 21.23l7.78-7.78 1.06-1.06a5.5 5.5 0 0 0 0-7.78z"></path>
                    </svg>
                </asp:HyperLink>
            </div>
        </div>
    </div>

    <!-- Customer Ratings & Reviews Section -->
    <section class="wv-reviews-section">
        <div class="wv-reviews-card">
            <div class="wv-reviews-header">
                <div>
                    <h2 class="wv-reviews-title">Customer Ratings &amp; Reviews</h2>
                    <div style="margin-top:6px; font-size:14px; color:#6e6661;">
                        Average Rating: <strong style="color:#60350f;"><asp:Literal ID="litSummaryScore" runat="server">0.0 / 5</asp:Literal></strong>
                        (<asp:Literal ID="litSummaryCount" runat="server">0</asp:Literal> reviews)
                    </div>
                </div>
            </div>

            <asp:Panel ID="pnlReviewSuccess" runat="server" Visible="false" style="padding:12px 16px; margin-bottom:18px; border-radius:6px; background:#edfbf0; border:1px solid #c3eecf; color:#186a2e; font-weight:600; font-size:13.5px;">
                Thank you! Your review has been published.
            </asp:Panel>

            <!-- Write Review Form (Logged-in users) -->
            <asp:Panel ID="pnlReviewForm" runat="server" CssClass="wv-review-form-box">
                <h3 style="margin:0 0 12px; font-size:16px; font-weight:700; color:#292522;">Write a Review</h3>

                <div style="margin-bottom:12px;">
                    <label style="display:block; font-size:13px; font-weight:600; color:#554e4a; margin-bottom:6px;">Your Rating</label>
                    <div class="wv-star-picker" id="wvStarPicker">
                        <button type="button" class="wv-star-btn active" data-val="1">&#9733;</button>
                        <button type="button" class="wv-star-btn active" data-val="2">&#9733;</button>
                        <button type="button" class="wv-star-btn active" data-val="3">&#9733;</button>
                        <button type="button" class="wv-star-btn active" data-val="4">&#9733;</button>
                        <button type="button" class="wv-star-btn active" data-val="5">&#9733;</button>
                    </div>
                    <asp:DropDownList ID="ddlRating" runat="server" style="margin-left:10px; height:34px; padding:0 10px; border:1px solid #dcd5d1; border-radius:6px; font-size:13px; color:#60350f; font-weight:600;">
                        <asp:ListItem Text="5 Stars - Excellent" Value="5" Selected="True" />
                        <asp:ListItem Text="4 Stars - Very Good" Value="4" />
                        <asp:ListItem Text="3 Stars - Good" Value="3" />
                        <asp:ListItem Text="2 Stars - Fair" Value="2" />
                        <asp:ListItem Text="1 Star - Poor" Value="1" />
                    </asp:DropDownList>
                </div>

                <div style="margin-bottom:12px;">
                    <label for="<%= txtReviewComment.ClientID %>" style="display:block; font-size:13px; font-weight:600; color:#554e4a; margin-bottom:6px;">Your Review</label>
                    <asp:TextBox ID="txtReviewComment" runat="server" TextMode="MultiLine" Rows="3" placeholder="Share your experience with this product's finish, thickness, and quality..."
                        style="width:100%; padding:10px 12px; border:1px solid #dcd5d1; border-radius:6px; font-size:13.5px; font-family:inherit; box-sizing:border-box;" />
                    <asp:RequiredFieldValidator ID="rfvReviewComment" runat="server" ControlToValidate="txtReviewComment"
                        ErrorMessage="Please enter your review comment." ValidationGroup="ReviewGroup" Display="Dynamic"
                        style="color:#b42318; font-size:12.5px; font-weight:600; display:block; margin-top:4px;" />
                </div>

                <asp:Button ID="btnSubmitReview" runat="server" Text="Submit Review" ValidationGroup="ReviewGroup" OnClick="btnSubmitReview_Click"
                    style="padding:10px 22px; background:#713000; color:#fff; border:none; border-radius:6px; font-size:13.5px; font-weight:600; cursor:pointer;" />
            </asp:Panel>

            <!-- Login prompt if anonymous -->
            <asp:Panel ID="pnlLoginToReview" runat="server" Visible="false" style="padding:18px 20px; background:#faf8f7; border:1px solid #e7e2df; border-radius:8px; margin-bottom:24px; display:flex; justify-content:space-between; align-items:center; flex-wrap:wrap; gap:12px;">
                <span style="font-size:14px; color:#554e4a;">Want to rate or review this product? Sign in to share your feedback.</span>
                <asp:HyperLink ID="lnkLoginReview" runat="server" Text="Login to Write a Review"
                    style="padding:8px 18px; background:#713000; color:#fff; border-radius:6px; font-size:13px; font-weight:600; text-decoration:none;" />
            </asp:Panel>

            <!-- Empty state -->
            <asp:Panel ID="pnlNoReviews" runat="server" Visible="false" style="padding:24px; text-align:center; color:#7a726d; font-size:14px;">
                No reviews yet. Be the first customer to review this product!
            </asp:Panel>

            <!-- Reviews List -->
            <asp:Repeater ID="rptReviews" runat="server">
                <ItemTemplate>
                    <div class="wv-review-item">
                        <div class="wv-review-top">
                            <div class="wv-reviewer-info">
                                <div class="wv-reviewer-avatar"><%# Convert.ToString(Eval("ReviewerName")).Substring(0, 1).ToUpper() %></div>
                                <div>
                                    <div class="wv-reviewer-name"><%# Server.HtmlEncode(Convert.ToString(Eval("ReviewerName"))) %></div>
                                    <div class="wv-stars-gold" style="font-size:13px;"><%# RenderStars(Convert.ToInt32(Eval("Rating"))) %></div>
                                </div>
                            </div>
                            <span class="wv-review-date"><%# Convert.ToDateTime(Eval("CreatedAt")).ToString("MMM dd, yyyy") %></span>
                        </div>
                        <p class="wv-review-comment"><%# Server.HtmlEncode(Convert.ToString(Eval("Comment"))) %></p>
                    </div>
                </ItemTemplate>
            </asp:Repeater>
        </div>
    </section>

    <script type="text/javascript">
        document.addEventListener('DOMContentLoaded', function () {
            var ddl = document.getElementById('<%= ddlRating.ClientID %>');
            var btns = document.querySelectorAll('#wvStarPicker .wv-star-btn');
            if (!ddl || btns.length === 0) return;

            function syncStars(val) {
                btns.forEach(function (b) {
                    var bVal = parseInt(b.getAttribute('data-val'), 10);
                    if (bVal <= val) b.classList.add('active');
                    else b.classList.remove('active');
                });
            }

            btns.forEach(function (btn) {
                btn.addEventListener('click', function () {
                    var val = parseInt(this.getAttribute('data-val'), 10);
                    ddl.value = String(val);
                    syncStars(val);
                });
            });

            ddl.addEventListener('change', function () {
                syncStars(parseInt(this.value, 10));
            });

            syncStars(parseInt(ddl.value || '5', 10));
        });
    </script>
</asp:Content>
