<%@ Page Title="" Language="C#" MasterPageFile="~/Admin/AdminMaster.Master" AutoEventWireup="true" CodeBehind="AdminDashboard.aspx.cs" Inherits="woodvista.Admin.AdminDashboard" %>
<asp:Content ID="Content1" ContentPlaceHolderID="HeadContent" runat="server">


 <style>
        * {
            box-sizing: border-box;
        }

        html, body {
            margin: 0;
            padding: 0;
        }

        .main-content {
            height: 100%;
            min-height: 0;
            overflow: hidden !important;
        }

        .dashboard {
            width: 100%;
            height: 100%;
            padding: 28px 36px;
            overflow-y: auto;
            background: #faf8f7;
            font-family: inherit;
            color: #292522;
        }

        .dashboard-title {
            margin: 0;
            font-size: 26px;
            line-height: 1.2;
            font-weight: 700;
            color: #60350f;
        }

        .dashboard-subtitle {
            margin: 6px 0 22px;
            font-size: 13.5px;
            line-height: 1.45;
            color: #7a726d;
        }

        .stats-grid {
            display: grid;
            grid-template-columns: repeat(3, minmax(0, 1fr));
            gap: 16px;
            margin-bottom: 24px;
        }

        .stat-card {
            height: auto;
            padding: 18px 20px;
            background: #fff;
            border: 1px solid #e2ddd9;
            overflow: hidden;
            border-radius: 8px;
            box-shadow: 0 1px 3px rgba(0,0,0,0.03);
        }

        .stat-label {
            margin-bottom: 8px;
            font-size: 13.5px;
            line-height: 1.3;
            font-weight: 600;
            color: #7a726d;
        }

        .stat-value {
            font-size: 28px;
            line-height: 1.2;
            font-weight: 700;
            color: #292522;
        }

        .users-panel {
            width: 100%;
            background: #fff;
            border: 1px solid #e2ddd9;
            overflow: hidden;
            border-radius: 8px;
            box-shadow: 0 1px 3px rgba(0,0,0,0.03);
        }

        .panel-heading {
            height: 48px;
            display: flex;
            align-items: center;
            padding: 0 16px;
            background: #f7f4f2;
            border-bottom: 1.5px solid #e2ddd9;
            color: #60350f;
            font-size: 15px;
            font-weight: 700;
        }

        .users-table {
            width: 100%;
            border-collapse: collapse;
            table-layout: fixed;
            font-size: 13.5px;
        }

        .users-table thead {
            background: #f7f4f2;
        }

        .users-table th {
            padding: 14px 16px;
            text-align: left;
            color: #554e4a;
            font-size: 12.5px;
            font-weight: 600;
            text-transform: uppercase;
            letter-spacing: 0.5px;
            border-bottom: 1.5px solid #e2ddd9;
        }

        .users-table td {
            padding: 14px 16px;
            color: #6e6661;
            font-size: 13.5px;
            line-height: 1.45;
            border-bottom: 1px solid #eee9e6;
            overflow-wrap: anywhere;
        }

        .users-table td:first-child {
            color: #2e2824;
            font-weight: 600;
        }

        .users-table tbody tr:last-child td {
            border-bottom: none;
        }

        .role-badge {
            display: inline-block;
            padding: 4px 10px;
            border-radius: 12px;
            background: #e8e4df;
            color: #514943;
            font-size: 12px;
            line-height: 1.2;
            font-weight: 600;
            white-space: nowrap;
        }

        .role-admin {
            background: #d9efff;
            color: #17638c;
        }

        .status-badge {
            display: inline-block;
            padding: 4px 10px;
            border-radius: 12px;
            background: #006b80;
            color: #fff;
            font-size: 12px;
            line-height: 1.2;
            font-weight: 600;
            text-align: center;
            white-space: nowrap;
        }

        /* Laptop screen */
        @media (max-width: 900px) {
            .dashboard {
                padding: 18px;
            }

            .stats-grid {
                gap: 12px;
            }

            .stat-card {
                padding: 14px;
            }

            .users-table th,
            .users-table td {
                padding-left: 10px;
                padding-right: 10px;
                font-size: 13px;
            }
        }

        /* Small screen: keep content compact */
        @media (max-width: 600px) {
            .dashboard {
                padding: 14px;
            }

            .dashboard-title {
                font-size: 22px;
            }

            .stats-grid {
                grid-template-columns: repeat(2, minmax(0, 1fr));
                gap: 10px;
            }

            .stat-card {
                height: auto;
            }

            .users-table th,
            .users-table td {
                padding-left: 8px;
                padding-right: 8px;
                font-size: 12.5px;
            }

            .role-badge,
            .status-badge {
                font-size: 11.5px;
                padding: 3px 8px;
            }
        }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" runat="server">

    <div class="dashboard">

        <h1 class="dashboard-title">Dashboard Overview</h1>

        <p class="dashboard-subtitle">
            A quick summary of your showroom's performance.
        </p>

        <div class="stats-grid">

            <div class="stat-card">
                <div class="stat-label">Products</div>
                <div class="stat-value"><asp:Literal ID="litProdCount" runat="server">0</asp:Literal></div>
            </div>

            <div class="stat-card">
                <div class="stat-label">Users</div>
                <div class="stat-value"><asp:Literal ID="litUserCount" runat="server">0</asp:Literal></div>
            </div>

            <div class="stat-card">
                <div class="stat-label">Orders</div>
                <div class="stat-value"><asp:Literal ID="litOrderCount" runat="server">0</asp:Literal></div>
            </div>

            <div class="stat-card">
                <div class="stat-label">Messages</div>
                <div class="stat-value"><asp:Literal ID="litMsgCount" runat="server">0</asp:Literal></div>
            </div>

            <div class="stat-card">
                <div class="stat-label">Active Product Offers</div>
                <div class="stat-value" style="color:#dc2626;"><asp:Literal ID="litOfferCount" runat="server">0</asp:Literal></div>
            </div>

            <div class="stat-card">
                <div class="stat-label">Customer Reviews</div>
                <div class="stat-value">
                    <asp:Literal ID="litReviewCount" runat="server">0</asp:Literal>
                    <span style="font-size:14px; font-weight:600; color:#d97706; margin-left:6px;"><asp:Literal ID="litAvgRating" runat="server">0.0 &#9733;</asp:Literal></span>
                </div>
            </div>

        </div>

        <div style="display:grid; grid-template-columns: repeat(auto-fit, minmax(400px, 1fr)); gap: 20px; margin-bottom: 24px;">

            <!-- Active Product Offers Panel -->
            <div class="users-panel">
                <div class="panel-heading" style="justify-content:space-between;">
                    <span>Active Product Offers</span>
                    <a href="AdminOffers.aspx" style="font-size:12.5px; color:#713000; text-decoration:underline; font-weight:600;">Manage Offers &rarr;</a>
                </div>
                <table class="users-table">
                    <colgroup>
                        <col style="width:48%;" />
                        <col style="width:24%;" />
                        <col style="width:28%;" />
                    </colgroup>
                    <thead>
                        <tr>
                            <th>Product</th>
                            <th>Offer</th>
                            <th>Offer Price</th>
                        </tr>
                    </thead>
                    <tbody>
                        <asp:Repeater ID="rptDashboardOffers" runat="server">
                            <ItemTemplate>
                                <tr>
                                    <td><%# Eval("Name") %></td>
                                    <td><span style="display:inline-block; padding:3px 8px; border-radius:4px; background:#dc2626; color:#fff; font-size:11.5px; font-weight:700;"><%# Eval("DiscountPercent") %>% OFF</span></td>
                                    <td>&#8377;<%# string.Format("{0:N2}", Eval("OfferPrice")) %></td>
                                </tr>
                            </ItemTemplate>
                        </asp:Repeater>
                    </tbody>
                </table>
            </div>

            <!-- Recent Ratings & Reviews Panel -->
            <div class="users-panel">
                <div class="panel-heading" style="justify-content:space-between;">
                    <span>Recent Ratings &amp; Reviews</span>
                    <a href="AdminReviews.aspx" style="font-size:12.5px; color:#713000; text-decoration:underline; font-weight:600;">Manage Reviews &rarr;</a>
                </div>
                <table class="users-table">
                    <colgroup>
                        <col style="width:34%;" />
                        <col style="width:22%;" />
                        <col style="width:44%;" />
                    </colgroup>
                    <thead>
                        <tr>
                            <th>Product</th>
                            <th>Rating</th>
                            <th>Comment</th>
                        </tr>
                    </thead>
                    <tbody>
                        <asp:Repeater ID="rptDashboardReviews" runat="server">
                            <ItemTemplate>
                                <tr>
                                    <td><%# Eval("ProductName") %></td>
                                    <td style="color:#d97706; font-weight:700;"><%# RenderStars(Convert.ToInt32(Eval("Rating"))) %></td>
                                    <td><%# Server.HtmlEncode(Convert.ToString(Eval("Comment"))) %></td>
                                </tr>
                            </ItemTemplate>
                        </asp:Repeater>
                    </tbody>
                </table>
            </div>

        </div>

        <div class="users-panel">

            <div class="panel-heading">Admin Users</div>

            <table class="users-table">

                <colgroup>
                    <col style="width:24%;" />
                    <col style="width:34%;" />
                    <col style="width:17%;" />
                    <col style="width:25%;" />
                </colgroup>

                <thead>
                    <tr>
                        <th>Name</th>
                        <th>Email</th>
                        <th>Role</th>
                        <th>Status</th>
                    </tr>
                </thead>

                <tbody>
                    <asp:Repeater ID="rptDashboardAdmins" runat="server">
                        <ItemTemplate>
                            <tr>
                                <td><%# Eval("FullName") %></td>
                                <td><%# Eval("Email") %></td>
                                <td><span class='<%# Convert.ToString(Eval("Role")).ToLower().Contains("admin") ? "role-badge role-admin" : "role-badge" %>'><%# Eval("Role") %></span></td>
                                <td><span class="status-badge">Active</span></td>
                            </tr>
                        </ItemTemplate>
                    </asp:Repeater>
                </tbody>

            </table>

        </div>

    </div>

</asp:Content>
