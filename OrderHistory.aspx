<%@ Page Title="Order History - WoodVista" Language="vb" AutoEventWireup="false" MasterPageFile="~/Site1.Master" CodeBehind="OrderHistory.aspx.vb" Inherits="WebApp.OrderHistory" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style>
        .wv-orders-card {
            background: #ffffff;
            border-radius: 12px;
            border: 1px solid #e7e2df;
            box-shadow: 0 2px 10px rgba(0,0,0,0.04);
            margin-bottom: 24px;
            overflow: hidden;
            transition: box-shadow 0.2s ease;
        }
        .wv-orders-card:hover {
            box-shadow: 0 4px 16px rgba(0,0,0,0.08);
        }
        .wv-orders-header {
            background: #fbf9f8;
            padding: 16px 24px;
            border-bottom: 1px solid #eee8e5;
            display: flex;
            justify-content: space-between;
            align-items: center;
            flex-wrap: wrap;
            gap: 12px;
        }
        .wv-order-num {
            font-size: 16px;
            font-weight: 700;
            color: #60350f;
        }
        .wv-order-meta {
            font-size: 13px;
            color: #716b67;
            margin-top: 4px;
        }
        .wv-status-pill {
            display: inline-block;
            font-size: 12px;
            font-weight: 600;
            padding: 4px 12px;
            border-radius: 20px;
            text-transform: capitalize;
        }
        .status-completed, .status-delivered {
            background: #ecfdf5;
            color: #047857;
            border: 1px solid #a7f3d0;
        }
        .status-processing, .status-shipped {
            background: #eff6ff;
            color: #1d4ed8;
            border: 1px solid #bfdbfe;
        }
        .status-pending {
            background: #fffbeb;
            color: #b45309;
            border: 1px solid #fde68a;
        }
        .status-cancelled {
            background: #fef2f2;
            color: #b91c1c;
            border: 1px solid #fecaca;
        }
        .wv-order-body {
            padding: 20px 24px;
        }
        .wv-order-item-row {
            display: flex;
            align-items: center;
            justify-content: space-between;
            padding: 12px 0;
            border-bottom: 1px solid #f4f0ee;
            gap: 16px;
        }
        .wv-order-item-row:last-child {
            border-bottom: none;
        }
        .wv-item-info {
            display: flex;
            align-items: center;
            gap: 16px;
        }
        .wv-item-img {
            width: 56px;
            height: 56px;
            border-radius: 8px;
            object-fit: cover;
            border: 1px solid #eee;
            background: #fafafa;
        }
        .wv-item-name {
            font-size: 14.5px;
            font-weight: 600;
            color: #292522;
        }
        .wv-item-qty {
            font-size: 13px;
            color: #8c827a;
            margin-top: 2px;
        }
        .wv-item-price {
            font-size: 15px;
            font-weight: 700;
            color: #60350f;
            text-align: right;
            white-space: nowrap;
        }
        .wv-order-footer {
            background: #fdfcfb;
            padding: 14px 24px;
            border-top: 1px solid #eee8e5;
            display: flex;
            justify-content: space-between;
            align-items: center;
            flex-wrap: wrap;
            gap: 12px;
        }
        .wv-order-address {
            font-size: 13px;
            color: #665f5a;
        }
        .wv-order-total-block {
            text-align: right;
        }
        .wv-total-label {
            font-size: 12px;
            color: #716b67;
            text-transform: uppercase;
            letter-spacing: 0.5px;
        }
        .wv-total-val {
            font-size: 18px;
            font-weight: 800;
            color: #60350f;
            margin-left: 6px;
        }
        .wv-no-orders-box {
            background: #ffffff;
            border-radius: 12px;
            border: 1px solid #e7e2df;
            padding: 48px 24px;
            text-align: center;
            box-shadow: 0 2px 8px rgba(0,0,0,0.03);
        }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <div class="wv-profile2-wrapper">

        <!-- ===== LEFT SIDEBAR ===== -->
        <aside class="wv-profile2-sidebar">

            <!-- Avatar -->
            <div class="wv-profile2-avatar-wrap">
                <asp:Image ID="imgSidebarAvatar" runat="server" ImageUrl="~/Images/avatar-alex.jpg" AlternateText="User Avatar" CssClass="wv-profile2-avatar" />
            </div>

            <!-- Name (No star badge) -->
            <h2 class="wv-profile2-name"><asp:Literal ID="litSidebarName" runat="server">User</asp:Literal></h2>

            <!-- Sidebar Nav -->
            <nav class="wv-profile2-nav">
                <a href="Profile.aspx" class="wv-profile2-nav-item">
                    <svg viewBox="0 0 24 24" fill="none" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
                        <path d="M20 21v-2a4 4 0 0 0-4-4H8a4 4 0 0 0-4 4v2"></path>
                        <circle cx="12" cy="7" r="4"></circle>
                    </svg>
                    Personal Details
                </a>
                <a href="OrderHistory.aspx" class="wv-profile2-nav-item active">
                    <svg viewBox="0 0 24 24" fill="none" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
                        <path d="M5 12H3l9-9 9 9h-2"></path>
                        <path d="M5 12v7a2 2 0 0 0 2 2h10a2 2 0 0 0 2-2v-7"></path>
                    </svg>
                    Orders & History
                    <svg class="wv-profile2-nav-arrow" viewBox="0 0 24 24" fill="none" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
                        <polyline points="9 18 15 12 9 6"></polyline>
                    </svg>
                </a>
                <a href="Wishlist.aspx" class="wv-profile2-nav-item">
                    <svg viewBox="0 0 24 24" fill="none" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
                        <path d="M20.84 4.61a5.5 5.5 0 0 0-7.78 0L12 5.67l-1.06-1.06a5.5 5.5 0 0 0-7.78 7.78l1.06 1.06L12 21.23l7.78-7.78 1.06-1.06a5.5 5.5 0 0 0 0-7.78z"></path>
                    </svg>
                    Saved Items
                </a>

                <asp:LinkButton ID="btnSignOut" runat="server" CssClass="wv-profile2-nav-item wv-profile2-signout" OnClick="btnSignOut_Click">
                    <svg viewBox="0 0 24 24" fill="none" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
                        <path d="M9 21H5a2 2 0 0 1-2-2V5a2 2 0 0 1 2-2h4"></path>
                        <polyline points="16 17 21 12 16 7"></polyline>
                        <line x1="21" y1="12" x2="9" y2="12"></line>
                    </svg>
                    Sign Out
                </asp:LinkButton>
            </nav>
        </aside>

        <!-- ===== RIGHT CONTENT ===== -->
        <div class="wv-profile2-content">

            <!-- Empty State -->
            <asp:Panel ID="pnlNoOrders" runat="server" Visible="false" CssClass="wv-no-orders-box">
                <svg viewBox="0 0 24 24" fill="none" stroke="#60350f" stroke-width="1.6" stroke-linecap="round" stroke-linejoin="round" style="width:54px; height:54px; margin-bottom:12px; opacity:0.85;">
                    <path d="M6 2L3 6v14a2 2 0 0 0 2 2h14a2 2 0 0 0 2-2V6l-3-4z"></path>
                    <line x1="3" y1="6" x2="21" y2="6"></line>
                    <path d="M16 10a4 4 0 0 1-8 0"></path>
                </svg>
                <h3 style="font-size:18px; font-weight:700; color:#292522; margin:0 0 6px;">No Orders Placed Yet</h3>
                <p style="font-size:14px; color:#716b67; margin:0 0 18px;">You haven't placed any orders yet. Discover our premium wood veneers and surfaces.</p>
                <a href="Products.aspx" style="display:inline-block; padding:10px 24px; background:#60350f; color:#fff; font-weight:600; border-radius:6px; text-decoration:none;">Start Shopping &rarr;</a>
            </asp:Panel>

            <!-- Orders Repeater -->
            <asp:Repeater ID="rptOrders" runat="server" OnItemDataBound="rptOrders_ItemDataBound">
                <ItemTemplate>
                    <div class="wv-orders-card">
                        <!-- Order Header -->
                        <div class="wv-orders-header">
                            <div>
                                <span class="wv-order-num">#<%# Eval("OrderNumber") %></span>
                                <div class="wv-order-meta">
                                    Placed on <%# Convert.ToDateTime(Eval("CreatedAt")).ToString("MMMM dd, yyyy") %> &bull; Payment: <%# Eval("PaymentMethod") %>
                                </div>
                            </div>
                            <div>
                                <span class='<%# GetStatusClass(Eval("Status").ToString()) %>'>
                                    <%# Eval("Status") %>
                                </span>
                            </div>
                        </div>

                        <!-- Order Items Body -->
                        <div class="wv-order-body">
                            <asp:HiddenField ID="hfOrderId" runat="server" Value='<%# Eval("OrderId") %>' />
                            <asp:Repeater ID="rptOrderItems" runat="server">
                                <ItemTemplate>
                                    <div class="wv-order-item-row">
                                        <div class="wv-item-info">
                                            <img src='<%# ResolveUrl(If(String.IsNullOrEmpty(Convert.ToString(Eval("ImageUrl"))), "~/Images/cart-oak-veneer.jpg", Convert.ToString(Eval("ImageUrl")))) %>' alt='<%# Eval("ProductName") %>' class="wv-item-img" />
                                            <div>
                                                <div class="wv-item-name"><%# Eval("ProductName") %></div>
                                                <div class="wv-item-qty">Quantity: <%# Eval("Quantity") %> &times; &#8377;<%# String.Format("{0:N2}", Eval("UnitPrice")) %></div>
                                            </div>
                                        </div>
                                        <div class="wv-item-price">
                                            &#8377;<%# String.Format("{0:N2}", Eval("TotalPrice")) %>
                                        </div>
                                    </div>
                                </ItemTemplate>
                            </asp:Repeater>
                        </div>

                        <!-- Order Footer -->
                        <div class="wv-order-footer">
                            <div class="wv-order-address">
                                <strong>Shipped To:</strong> <%# Eval("FirstName") %> <%# Eval("LastName") %>, <%# Eval("ShippingAddress") %>, <%# Eval("City") %> (<%# Eval("ZipCode") %>)
                            </div>
                            <div class="wv-order-total-block">
                                <span class="wv-total-label">Total:</span>
                                <span class="wv-total-val">&#8377;<%# String.Format("{0:N2}", Eval("TotalAmount")) %></span>
                            </div>
                        </div>
                    </div>
                </ItemTemplate>
            </asp:Repeater>

        </div>
    </div>
</asp:Content>
