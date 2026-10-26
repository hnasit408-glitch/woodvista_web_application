<%@ Page Title="Your Cart" Language="vb" AutoEventWireup="false" MasterPageFile="~/Site1.Master" CodeBehind="Cart.aspx.vb" Inherits="WebApp.Cart" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <div class="wv-cart-page-container">
        <!-- Page Title -->
        <h1 class="wv-cart-page-title">Your Cart</h1>

        <div class="wv-cart-grid">
            <!-- Left: Cart Items List -->
            <div>
                <div class="wv-cart-items-card">
                    <!-- Item 1: Premium Oak Veneer -->
                    <div class="wv-cart-row">
                        <div class="wv-cart-row-left">
                            <img src='<%= ResolveUrl("~/Images/cart-oak-veneer.jpg") %>' alt="Premium Oak Veneer" class="wv-cart-thumb" />
                            <span class="wv-cart-name">Premium Oak Veneer</span>
                        </div>
                        <div class="wv-cart-row-right">
                            <div class="wv-cart-stepper">
                                <button type="button" class="wv-cart-stepper-btn">&minus;</button>
                                <span class="wv-cart-stepper-val">2</span>
                                <button type="button" class="wv-cart-stepper-btn">&#43;</button>
                            </div>
                            <span class="wv-cart-price">&#8377;12000</span>
                            <button type="button" class="wv-cart-trash" title="Remove item" aria-label="Remove item">
                                <svg viewBox="0 0 24 24" fill="none" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round">
                                    <polyline points="3 6 5 6 21 6"></polyline>
                                    <path d="M19 6v14a2 2 0 0 1-2 2H7a2 2 0 0 1-2-2V6m3 0V4a2 2 0 0 1 2-2h4a2 2 0 0 1 2 2v2"></path>
                                </svg>
                            </button>
                        </div>
                    </div>

                    <!-- Item 2: Birch Plywood 18mm -->
                    <div class="wv-cart-row">
                        <div class="wv-cart-row-left">
                            <img src='<%= ResolveUrl("~/Images/cart-birch-plywood.jpg") %>' alt="Birch Plywood 18mm" class="wv-cart-thumb" />
                            <span class="wv-cart-name">Birch Plywood 18mm</span>
                        </div>
                        <div class="wv-cart-row-right">
                            <div class="wv-cart-stepper">
                                <button type="button" class="wv-cart-stepper-btn">&minus;</button>
                                <span class="wv-cart-stepper-val">5</span>
                                <button type="button" class="wv-cart-stepper-btn">&#43;</button>
                            </div>
                            <span class="wv-cart-price">&#8377;27500</span>
                            <button type="button" class="wv-cart-trash" title="Remove item" aria-label="Remove item">
                                <svg viewBox="0 0 24 24" fill="none" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round">
                                    <polyline points="3 6 5 6 21 6"></polyline>
                                    <path d="M19 6v14a2 2 0 0 1-2 2H7a2 2 0 0 1-2-2V6m3 0V4a2 2 0 0 1 2-2h4a2 2 0 0 1 2 2v2"></path>
                                </svg>
                            </button>
                        </div>
                    </div>
                </div>

                <!-- Continue Shopping Link -->
                <a href="Products.aspx" class="wv-continue-link">&larr; Continue Shopping</a>
            </div>

            <!-- Right: Order Summary Card -->
            <div class="wv-order-summary-card">
                <h2 class="wv-order-summary-title">Order Summary</h2>

                <div class="wv-order-summary-row">
                    <span>Subtotal (2 items)</span>
                    <span>&#8377;39500</span>
                </div>

                <div class="wv-order-summary-row">
                    <span>Tax (Est)</span>
                    <span>&#8377;3160</span>
                </div>

                <div class="wv-order-summary-total">
                    <span>Total</span>
                    <span>&#8377;42660</span>
                </div>

                <a href="Checkout.aspx" class="wv-btn-checkout">Proceed to Checkout</a>

                <div class="wv-secure-badge">
                    <svg viewBox="0 0 24 24" fill="none" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
                        <rect x="3" y="11" width="18" height="11" rx="2" ry="2"></rect>
                        <path d="M7 11V7a5 5 0 0 1 10 0v4"></path>
                    </svg>
                    <span>Secure Checkout</span>
                </div>
            </div>
        </div>
    </div>
</asp:Content>
