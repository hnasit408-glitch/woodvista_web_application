<%@ Page Title="My Wishlist" Language="vb" AutoEventWireup="false" MasterPageFile="~/Site1.Master" CodeBehind="Wishlist.aspx.vb" Inherits="WebApp.Wishlist" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <div class="wv-wishlist-container">
        <!-- Wishlist Header -->
        <div class="wv-wishlist-header">
            <h1 class="wv-wishlist-title">Your Wishlist</h1>
            <p class="wv-wishlist-subtitle">3 items saved for later.</p>
        </div>

        <!-- 3-Column Wishlist Cards Grid -->
        <div class="wv-wishlist-grid">
            <!-- Wishlist Card 1: Premium Oak Veneer -->
            <div class="wv-wishlist-card">
                <div class="wv-wishlist-img-wrap">
                    <img src='<%= ResolveUrl("~/Images/wishlist-oak-veneer.jpg") %>' alt="Premium Oak Veneer" class="wv-wishlist-img" />
                </div>
                <div class="wv-wishlist-body">
                    <h3 class="wv-wishlist-name">Premium Oak Veneer</h3>
                    <div class="wv-wishlist-price-row">
                        &#8377;125.00<span class="wv-wishlist-price-unit">/ sheet</span>
                    </div>
                    <div class="wv-wishlist-actions">
                        <a href="Cart.aspx" class="wv-btn-wishlist-cart">
                            <svg viewBox="0 0 24 24" fill="none" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
                                <circle cx="9" cy="21" r="1"></circle>
                                <circle cx="20" cy="21" r="1"></circle>
                                <path d="M1 1h4l2.68 13.39a2 2 0 0 0 2 1.61h9.72a2 2 0 0 0 2-1.61L23 6H6"></path>
                            </svg>
                            Add to Cart
                        </a>
                        <button type="button" class="wv-btn-wishlist-delete" title="Remove from Wishlist" aria-label="Remove from Wishlist">
                            <svg viewBox="0 0 24 24" fill="none" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round">
                                <polyline points="3 6 5 6 21 6"></polyline>
                                <path d="M19 6v14a2 2 0 0 1-2 2H7a2 2 0 0 1-2-2V6m3 0V4a2 2 0 0 1 2-2h4a2 2 0 0 1 2 2v2"></path>
                            </svg>
                        </button>
                    </div>
                </div>
            </div>

            <!-- Wishlist Card 2: Dark Walnut Laminate -->
            <div class="wv-wishlist-card">
                <div class="wv-wishlist-img-wrap">
                    <img src='<%= ResolveUrl("~/Images/wishlist-dark-walnut.jpg") %>' alt="Dark Walnut Laminate" class="wv-wishlist-img" />
                </div>
                <div class="wv-wishlist-body">
                    <h3 class="wv-wishlist-name">Dark Walnut Laminate</h3>
                    <div class="wv-wishlist-price-row">
                        &#8377;85.00<span class="wv-wishlist-price-unit">/ sheet</span>
                    </div>
                    <div class="wv-wishlist-actions">
                        <a href="Cart.aspx" class="wv-btn-wishlist-cart">
                            <svg viewBox="0 0 24 24" fill="none" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
                                <circle cx="9" cy="21" r="1"></circle>
                                <circle cx="20" cy="21" r="1"></circle>
                                <path d="M1 1h4l2.68 13.39a2 2 0 0 0 2 1.61h9.72a2 2 0 0 0 2-1.61L23 6H6"></path>
                            </svg>
                            Add to Cart
                        </a>
                        <button type="button" class="wv-btn-wishlist-delete" title="Remove from Wishlist" aria-label="Remove from Wishlist">
                            <svg viewBox="0 0 24 24" fill="none" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round">
                                <polyline points="3 6 5 6 21 6"></polyline>
                                <path d="M19 6v14a2 2 0 0 1-2 2H7a2 2 0 0 1-2-2V6m3 0V4a2 2 0 0 1 2-2h4a2 2 0 0 1 2 2v2"></path>
                            </svg>
                        </button>
                    </div>
                </div>
            </div>

            <!-- Wishlist Card 3: Baltic Birch Core -->
            <div class="wv-wishlist-card">
                <div class="wv-wishlist-img-wrap">
                    <img src='<%= ResolveUrl("~/Images/wishlist-baltic-birch.jpg") %>' alt="Baltic Birch Core" class="wv-wishlist-img" />
                </div>
                <div class="wv-wishlist-body">
                    <h3 class="wv-wishlist-name">Baltic Birch Core</h3>
                    <div class="wv-wishlist-price-row">
                        &#8377;150.00<span class="wv-wishlist-price-unit">/ sheet</span>
                    </div>
                    <div class="wv-wishlist-actions">
                        <a href="Cart.aspx" class="wv-btn-wishlist-cart">
                            <svg viewBox="0 0 24 24" fill="none" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
                                <circle cx="9" cy="21" r="1"></circle>
                                <circle cx="20" cy="21" r="1"></circle>
                                <path d="M1 1h4l2.68 13.39a2 2 0 0 0 2 1.61h9.72a2 2 0 0 0 2-1.61L23 6H6"></path>
                            </svg>
                            Add to Cart
                        </a>
                        <button type="button" class="wv-btn-wishlist-delete" title="Remove from Wishlist" aria-label="Remove from Wishlist">
                            <svg viewBox="0 0 24 24" fill="none" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round">
                                <polyline points="3 6 5 6 21 6"></polyline>
                                <path d="M19 6v14a2 2 0 0 1-2 2H7a2 2 0 0 1-2-2V6m3 0V4a2 2 0 0 1 2-2h4a2 2 0 0 1 2 2v2"></path>
                            </svg>
                        </button>
                    </div>
                </div>
            </div>
        </div>
    </div>
</asp:Content>
