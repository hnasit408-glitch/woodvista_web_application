<%@ Page Title="Order Confirmed" Language="vb" AutoEventWireup="false" MasterPageFile="~/Site1.Master" CodeBehind="OrderConfirmation.aspx.vb" Inherits="WebApp.OrderConfirmation" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <div class="wv-orderconf-container">

        <!-- Success Icon -->
        <div class="wv-orderconf-icon-wrap">
            <svg class="wv-orderconf-check" viewBox="0 0 24 24" fill="none" stroke-width="2.5" stroke-linecap="round" stroke-linejoin="round">
                <circle cx="12" cy="12" r="10"></circle>
                <polyline points="9 12 11 14 15 10"></polyline>
            </svg>
        </div>

        <!-- Title -->
        <h1 class="wv-orderconf-title">Order Placed Successfully!</h1>
        <p class="wv-orderconf-sub">Thank you for shopping with WoodVista. Your order has been confirmed and will be shipped shortly.</p>

        <!-- Order Info Card -->
        <div class="wv-orderconf-card">
            <div class="wv-orderconf-card-row">
                <span class="wv-orderconf-label">Order Number</span>
                <span class="wv-orderconf-value">#WV-20261025</span>
            </div>
            <div class="wv-orderconf-card-row">
                <span class="wv-orderconf-label">Payment Method</span>
                <span class="wv-orderconf-value">Cash on Delivery</span>
            </div>
            <div class="wv-orderconf-card-row">
                <span class="wv-orderconf-label">Estimated Delivery</span>
                <span class="wv-orderconf-value">3 – 5 Business Days</span>
            </div>
            <div class="wv-orderconf-card-row" style="border-bottom:none; margin-bottom:0; padding-bottom:0;">
                <span class="wv-orderconf-label">Order Total</span>
                <span class="wv-orderconf-value wv-orderconf-total">&#8377;291.60</span>
            </div>
        </div>

        <!-- Items Ordered -->
        <div class="wv-orderconf-items-card">
            <h2 class="wv-orderconf-items-title">Items Ordered</h2>

            <div class="wv-orderconf-item-row">
                <img src='<%= ResolveUrl("~/Images/checkout-oak-plywood.jpg") %>' alt="Premium Oak Plywood" class="wv-orderconf-item-thumb" />
                <div class="wv-orderconf-item-info">
                    <span class="wv-orderconf-item-name">Premium Oak Plywood</span>
                    <span class="wv-orderconf-item-spec">Qty: 2</span>
                </div>
                <span class="wv-orderconf-item-price">&#8377;180.00</span>
            </div>

            <div class="wv-orderconf-item-row" style="border-bottom:none; margin-bottom:0; padding-bottom:0;">
                <img src='<%= ResolveUrl("~/Images/checkout-walnut-sheet.jpg") %>' alt="Walnut Laminate Sheet" class="wv-orderconf-item-thumb" />
                <div class="wv-orderconf-item-info">
                    <span class="wv-orderconf-item-name">Walnut Laminate Sheet</span>
                    <span class="wv-orderconf-item-spec">Qty: 1</span>
                </div>
                <span class="wv-orderconf-item-price">&#8377;65.00</span>
            </div>
        </div>

        <!-- Action Buttons -->
        <div class="wv-orderconf-actions">
            <a href="Default.aspx" class="wv-orderconf-btn-home">Continue Shopping</a>
            <a href="Profile.aspx" class="wv-orderconf-btn-orders">View My Orders</a>
        </div>

    </div>
</asp:Content>
