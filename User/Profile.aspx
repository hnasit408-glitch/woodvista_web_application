<%@ Page Title="My Profile" Language="vb" AutoEventWireup="false" MasterPageFile="~/Site1.Master" CodeBehind="Profile.aspx.vb" Inherits="WebApp.Profile" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <div class="wv-profile-container">
        <!-- Left: Profile Info Card -->
        <div class="wv-profile-card">
            <img src='<%= ResolveUrl("~/Images/avatar-alex.jpg") %>' alt="Dhruvi Patel"class="wv-profile-avatar" />
            <h1 class="wv-profile-name">Alex Mercer</h1>
            <div class="wv-profile-email">dhruvi45@gmail.com</div>

            <div class="wv-profile-stats">
                <div class="wv-profile-stat-row">
                    <span class="wv-profile-stat-label">Member Since</span>
                    <span class="wv-profile-stat-val">Oct 2023</span>
                </div>
                <div class="wv-profile-stat-row">
                    <span class="wv-profile-stat-label">Total Orders</span>
                    <span class="wv-profile-stat-val">12</span>
                </div>
            </div>

            <a href="EditProfile.aspx" class="wv-btn-edit-profile">Edit Profile</a>
        </div>

        <!-- Right: Order History -->
        <div class="wv-orders-section">
            <div class="wv-orders-header">
                <h2 class="wv-orders-title">Order History</h2>
                <a href="#" class="wv-orders-view-all">View All</a>
            </div>

            <!-- Order 1 -->
            <div class="wv-order-card">
                <div class="wv-order-card-left">
                    <div class="wv-order-icon-box">
                        <svg viewBox="0 0 24 24" fill="none" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round">
                            <path d="M21 16V8a2 2 0 0 0-1-1.73l-7-4a2 2 0 0 0-2 0l-7 4A2 2 0 0 0 3 8v8a2 2 0 0 0 1 1.73l7 4a2 2 0 0 0 2 0l7-4A2 2 0 0 0 21 16z"></path>
                            <polyline points="3.27 6.96 12 12.01 20.73 6.96"></polyline>
                            <line x1="12" y1="22.08" x2="12" y2="12"></line>
                        </svg>
                    </div>
                    <div class="wv-order-details">
                        <h3 class="wv-order-id">Order #ORD-88392</h3>
                        <span class="wv-order-date">Placed on Nov 12, 2024</span>
                        <p class="wv-order-product">Premium Oak Laminate - 12 Sheets</p>
                    </div>
                </div>
                <div class="wv-order-card-right">
                    <span class="wv-order-amount">&#8377;1,240.00</span>
                    <span class="wv-order-status">
                        <span class="wv-order-status-dot"></span>
                        Delivered
                    </span>
                </div>
            </div>

            <!-- Order 2 -->
            <div class="wv-order-card">
                <div class="wv-order-card-left">
                    <div class="wv-order-icon-box">
                        <svg viewBox="0 0 24 24" fill="none" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round">
                            <path d="M21 16V8a2 2 0 0 0-1-1.73l-7-4a2 2 0 0 0-2 0l-7 4A2 2 0 0 0 3 8v8a2 2 0 0 0 1 1.73l7 4a2 2 0 0 0 2 0l7-4A2 2 0 0 0 21 16z"></path>
                            <polyline points="3.27 6.96 12 12.01 20.73 6.96"></polyline>
                            <line x1="12" y1="22.08" x2="12" y2="12"></line>
                        </svg>
                    </div>
                    <div class="wv-order-details">
                        <h3 class="wv-order-id">Order #ORD-77104</h3>
                        <span class="wv-order-date">Placed on Sep 05, 2024</span>
                        <p class="wv-order-product">Birch Plywood 18mm - 5 Sheets</p>
                    </div>
                </div>
                <div class="wv-order-card-right">
                    <span class="wv-order-amount">&#8377;450.00</span>
                    <span class="wv-order-status">
                        <span class="wv-order-status-dot"></span>
                        Delivered
                    </span>
                </div>
            </div>

            <!-- Order 3 -->
            <div class="wv-order-card">
                <div class="wv-order-card-left">
                    <div class="wv-order-icon-box">
                        <svg viewBox="0 0 24 24" fill="none" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round">
                            <path d="M21 16V8a2 2 0 0 0-1-1.73l-7-4a2 2 0 0 0-2 0l-7 4A2 2 0 0 0 3 8v8a2 2 0 0 0 1 1.73l7 4a2 2 0 0 0 2 0l7-4A2 2 0 0 0 21 16z"></path>
                            <polyline points="3.27 6.96 12 12.01 20.73 6.96"></polyline>
                            <line x1="12" y1="22.08" x2="12" y2="12"></line>
                        </svg>
                    </div>
                    <div class="wv-order-details">
                        <h3 class="wv-order-id">Order #ORD-65221</h3>
                        <span class="wv-order-date">Placed on Jul 22, 2024</span>
                        <p class="wv-order-product">Walnut Veneer Samples - 1 Set</p>
                    </div>
                </div>
                <div class="wv-order-card-right">
                    <span class="wv-order-amount">&#8377;25.00</span>
                    <span class="wv-order-status">
                        <span class="wv-order-status-dot"></span>
                        Delivered
                    </span>
                </div>
            </div>
        </div>
    </div>
</asp:Content>
