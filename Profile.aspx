<%@ Page Title="My Profile" Language="vb" AutoEventWireup="false" MasterPageFile="~/Site1.Master" CodeBehind="Profile.aspx.vb" Inherits="WebApp.Profile" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <div class="wv-profile2-wrapper">

        <!-- ===== LEFT SIDEBAR ===== -->
        <aside class="wv-profile2-sidebar">

            <!-- Avatar -->
            <div class="wv-profile2-avatar-wrap">
                <asp:Image ID="imgProfileAvatar" runat="server" ImageUrl="~/Images/avatar-alex.jpg" AlternateText="User Avatar" CssClass="wv-profile2-avatar" />
            </div>

            <!-- Name -->
            <h2 class="wv-profile2-name"><asp:Literal ID="litSidebarName" runat="server">User</asp:Literal></h2>

            <!-- Sidebar Nav -->
            <nav class="wv-profile2-nav">
                <a href="Profile.aspx" class="wv-profile2-nav-item active">
                    <svg viewBox="0 0 24 24" fill="none" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
                        <path d="M20 21v-2a4 4 0 0 0-4-4H8a4 4 0 0 0-4 4v2"></path>
                        <circle cx="12" cy="7" r="4"></circle>
                    </svg>
                    Personal Details
                    <svg class="wv-profile2-nav-arrow" viewBox="0 0 24 24" fill="none" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
                        <polyline points="9 18 15 12 9 6"></polyline>
                    </svg>
                </a>
                <a href="OrderHistory.aspx" class="wv-profile2-nav-item">
                    <svg viewBox="0 0 24 24" fill="none" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
                        <path d="M5 12H3l9-9 9 9h-2"></path>
                        <path d="M5 12v7a2 2 0 0 0 2 2h10a2 2 0 0 0 2-2v-7"></path>
                    </svg>
                    Orders & History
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

            <asp:Panel ID="pnlSuccess" runat="server" Visible="false" style="padding:12px 18px; margin-bottom:20px; border-radius:6px; background:#edfbf0; border:1px solid #c3eecf; color:#186a2e; font-weight:600;">
                Profile updated successfully!
            </asp:Panel>

            <!-- Header Row -->
            <div class="wv-profile2-content-header">
                <h1 class="wv-profile2-content-title">Personal Details</h1>
                <a href="EditProfile.aspx" class="wv-profile2-edit-btn">EDIT PROFILE</a>
            </div>

            <!-- Details Grid -->
            <div class="wv-profile2-details-grid">
                <div class="wv-profile2-field">
                    <span class="wv-profile2-field-label">FULL NAME</span>
                    <span class="wv-profile2-field-value"><asp:Literal ID="litFullName" runat="server">-</asp:Literal></span>
                </div>
                <div class="wv-profile2-field">
                    <span class="wv-profile2-field-label">EMAIL ADDRESS</span>
                    <span class="wv-profile2-field-value"><asp:Literal ID="litEmail" runat="server">-</asp:Literal></span>
                </div>
                <div class="wv-profile2-field">
                    <span class="wv-profile2-field-label">PHONE NUMBER</span>
                    <span class="wv-profile2-field-value"><asp:Literal ID="litPhone" runat="server">-</asp:Literal></span>
                </div>
                <div class="wv-profile2-field">
                    <span class="wv-profile2-field-label">DELIVERY ADDRESS</span>
                    <span class="wv-profile2-field-value"><asp:Literal ID="litAddress" runat="server">-</asp:Literal></span>
                </div>
                <div class="wv-profile2-field">
                    <span class="wv-profile2-field-label">MEMBER SINCE</span>
                    <span class="wv-profile2-field-value"><asp:Literal ID="litMemberSince" runat="server">-</asp:Literal></span>
                </div>
            </div>

        </div>
    </div>
</asp:Content>
