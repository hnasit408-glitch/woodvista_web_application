<%@ Page Title="Ratings & Reviews" Language="C#" MasterPageFile="~/Admin/AdminMaster.Master" AutoEventWireup="true" CodeBehind="AdminReviews.aspx.cs" Inherits="woodvista.Admin.AdminReviews" %>

<asp:Content ID="Content1" ContentPlaceHolderID="HeadContent" runat="server">
    <style>
        .reviews-page {
            width: 100%;
            height: 100%;
            padding: 28px 36px;
            overflow-y: auto;
            background: #faf8f7;
            color: #292522;
        }
        .reviews-header {
            margin-bottom: 20px;
        }
        .reviews-title {
            margin: 0;
            font-size: 26px;
            font-weight: 700;
            color: #60350f;
        }
        .reviews-subtitle {
            margin: 6px 0 0;
            font-size: 13.5px;
            color: #7a726d;
        }
        .review-stats {
            display: grid;
            grid-template-columns: repeat(3, minmax(0, 1fr));
            gap: 16px;
            margin-bottom: 20px;
        }
        .review-stat-card {
            background: #fff;
            border: 1px solid #e2ddd9;
            border-radius: 8px;
            padding: 16px 20px;
        }
        .review-stat-label {
            font-size: 13px;
            font-weight: 600;
            color: #7a726d;
            margin-bottom: 6px;
        }
        .review-stat-val {
            font-size: 24px;
            font-weight: 700;
            color: #292522;
        }
        .reviews-filters {
            display: flex;
            gap: 12px;
            margin-bottom: 16px;
            flex-wrap: wrap;
        }
        .reviews-search {
            flex: 1 1 280px;
            height: 38px;
            padding: 0 12px;
            border: 1px solid #d5ceca;
            border-radius: 6px;
            font-size: 13.5px;
            background: #fff;
        }
        .reviews-select {
            height: 38px;
            padding: 0 12px;
            border: 1px solid #d5ceca;
            border-radius: 6px;
            font-size: 13.5px;
            background: #fff;
        }
        .reviews-table-wrap {
            background: #fff;
            border: 1px solid #e2ddd9;
            border-radius: 8px;
            overflow-x: auto;
            box-shadow: 0 1px 3px rgba(0,0,0,0.03);
        }
        .reviews-table {
            width: 100%;
            border-collapse: collapse;
            min-width: 760px;
            font-size: 13.5px;
        }
        .reviews-table thead {
            background: #f7f4f2;
        }
        .reviews-table th {
            padding: 13px 16px;
            text-align: left;
            color: #554e4a;
            font-size: 12px;
            font-weight: 600;
            text-transform: uppercase;
            letter-spacing: 0.4px;
            border-bottom: 1.5px solid #e2ddd9;
        }
        .reviews-table td {
            padding: 13px 16px;
            border-bottom: 1px solid #eee9e6;
            color: #554e4a;
            vertical-align: middle;
        }
        .reviews-table tbody tr:last-child td {
            border-bottom: none;
        }
        .stars-gold {
            color: #d97706;
            font-size: 14px;
            letter-spacing: 1px;
            white-space: nowrap;
        }
        .del-review-link {
            color: #b42318;
            font-weight: 600;
            font-size: 12.5px;
            text-decoration: none;
            padding: 4px 10px;
            border: 1px solid #fecdca;
            border-radius: 5px;
            background: #fef3f2;
        }
        .del-review-link:hover {
            background: #fee4e2;
        }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" runat="server">
    <div class="reviews-page">
        <div class="reviews-header">
            <h1 class="reviews-title">Ratings &amp; Reviews</h1>
            <p class="reviews-subtitle">Monitor and manage customer product ratings and reviews.</p>
        </div>

        <div class="review-stats">
            <div class="review-stat-card">
                <div class="review-stat-label">Total Reviews</div>
                <div class="review-stat-val"><asp:Literal ID="litTotalReviews" runat="server">0</asp:Literal></div>
            </div>
            <div class="review-stat-card">
                <div class="review-stat-label">Average Rating</div>
                <div class="review-stat-val" style="color:#d97706;"><asp:Literal ID="litAvgRating" runat="server">0.0 ★</asp:Literal></div>
            </div>
            <div class="review-stat-card">
                <div class="review-stat-label">5-Star Reviews</div>
                <div class="review-stat-val"><asp:Literal ID="litFiveStarCount" runat="server">0</asp:Literal></div>
            </div>
        </div>

        <div class="reviews-filters">
            <input type="text" id="txtSearchReviews" class="reviews-search" placeholder="Search by product, reviewer, or comment..." onkeyup="filterReviewRows()" />
            <select id="ddlStarFilter" class="reviews-select" onchange="filterReviewRows()">
                <option value="all">All Ratings</option>
                <option value="5">5 Stars</option>
                <option value="4">4 Stars</option>
                <option value="3">3 Stars</option>
                <option value="2">2 Stars</option>
                <option value="1">1 Star</option>
            </select>
        </div>

        <div class="reviews-table-wrap">
            <table class="reviews-table" id="tblAdminReviews">
                <thead>
                    <tr>
                        <th>Product</th>
                        <th>Customer</th>
                        <th>Rating</th>
                        <th>Review Comment</th>
                        <th>Date</th>
                        <th>Actions</th>
                    </tr>
                </thead>
                <tbody>
                    <asp:Repeater ID="rptReviews" runat="server">
                        <ItemTemplate>
                            <tr data-search='<%# (Convert.ToString(Eval("ProductName")) + " " + Convert.ToString(Eval("ReviewerName")) + " " + Convert.ToString(Eval("Comment"))).ToLower() %>'
                                data-rating='<%# Eval("Rating") %>'>
                                <td style="font-weight:600; color:#292522;"><%# Eval("ProductName") %></td>
                                <td><%# Server.HtmlEncode(Convert.ToString(Eval("ReviewerName"))) %></td>
                                <td>
                                    <span class="stars-gold"><%# RenderStars(Convert.ToInt32(Eval("Rating"))) %></span>
                                    <span style="font-size:12px; color:#7a726d; margin-left:4px;">(<%# Eval("Rating") %>/5)</span>
                                </td>
                                <td><%# Server.HtmlEncode(Convert.ToString(Eval("Comment"))) %></td>
                                <td style="white-space:nowrap;"><%# Convert.ToDateTime(Eval("CreatedAt")).ToString("MMM dd, yyyy") %></td>
                                <td>
                                    <a href='<%# "AdminReviews.aspx?action=del&id=" + Eval("ReviewId") %>'
                                       class="del-review-link"
                                       onclick="return confirm('Delete this review?');">Delete</a>
                                </td>
                            </tr>
                        </ItemTemplate>
                    </asp:Repeater>
                </tbody>
            </table>
        </div>
    </div>

    <script type="text/javascript">
        function filterReviewRows() {
            var q = (document.getElementById('txtSearchReviews').value || '').toLowerCase().trim();
            var star = document.getElementById('ddlStarFilter').value;
            var rows = document.querySelectorAll('#tblAdminReviews tbody tr');
            rows.forEach(function (tr) {
                var txt = tr.getAttribute('data-search') || '';
                var r = tr.getAttribute('data-rating') || '';
                var matchQ = !q || txt.indexOf(q) !== -1;
                var matchStar = star === 'all' || r === star;
                tr.style.display = (matchQ && matchStar) ? '' : 'none';
            });
        }
    </script>
</asp:Content>
