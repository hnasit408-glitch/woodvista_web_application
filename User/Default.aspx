<%@ Page Title="Home" Language="VB" MasterPageFile="~/Site1.Master" AutoEventWireup="true" CodeBehind="Default.aspx.vb" Inherits="WebApp._Default" %>

<asp:Content ID="HeadContent" ContentPlaceHolderID="head" runat="server">
</asp:Content>

<asp:Content ID="BodyContent" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <!-- Hero Banner Section -->
    <div class="wv-hero-container">
        <div class="wv-hero-banner" style="background-image: url('<%= ResolveUrl("~/Images/hero-showroom.jpg") %>');">
        </div>
    </div>

    <!-- Featured Selection Section -->
    <section class="wv-featured-section">
        <div class="wv-section-header">
            <h2 class="wv-section-title">Featured Selection</h2>
            <a href="Products.aspx" class="wv-view-all">View All</a>
        </div>

        <!-- 4-Column Product Cards Grid -->
        <div class="wv-products-grid">
            <!-- Product 1: Dark Walnut Laminate -->
            <div class="wv-product-card">
                <img src="<%= ResolveUrl("~/Images/dark-walnut.jpg") %>" alt="Dark Walnut Laminate" class="wv-product-thumb" />
                <div class="wv-product-info">
                    <h3 class="wv-product-name">Dark Walnut Laminate</h3>
                    <p class="wv-product-sub">Premium grade, scratch resistant.</p>
                    <div class="wv-price-block">
                        <span class="wv-price-val">&#8377;45.00</span>
                        <span class="wv-price-unit">/sq ft</span>
                    </div>
                    <div class="wv-btn-row">
                        <a href="ProductDetails.aspx" class="wv-btn-details">Details</a>
                        <a href="Cart.aspx" class="wv-btn-cart">
                            <svg viewBox="0 0 24 24" fill="none" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
                                <circle cx="9" cy="21" r="1"></circle>
                                <circle cx="20" cy="21" r="1"></circle>
                                <path d="M1 1h4l2.68 13.39a2 2 0 0 0 2 1.61h9.72a2 2 0 0 0 2-1.61L23 6H6"></path>
                            </svg>
                            Add
                        </a>
                    </div>
                </div>
            </div>

            <!-- Product 2: Baltic Birch Plywood -->
            <div class="wv-product-card">
                <img src="<%= ResolveUrl("~/Images/baltic-birch.jpg") %>" alt="Baltic Birch Plywood" class="wv-product-thumb" />
                <div class="wv-product-info">
                    <h3 class="wv-product-name">Baltic Birch Plywood</h3>
                    <p class="wv-product-sub">18mm structural grade.</p>
                    <div class="wv-price-block">
                        <span class="wv-price-val">&#8377;120.00</span>
                        <span class="wv-price-unit">/sheet</span>
                    </div>
                    <div class="wv-btn-row">
                        <a href="ProductDetails.aspx" class="wv-btn-details">Details</a>
                        <a href="Cart.aspx" class="wv-btn-cart">
                            <svg viewBox="0 0 24 24" fill="none" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
                                <circle cx="9" cy="21" r="1"></circle>
                                <circle cx="20" cy="21" r="1"></circle>
                                <path d="M1 1h4l2.68 13.39a2 2 0 0 0 2 1.61h9.72a2 2 0 0 0 2-1.61L23 6H6"></path>
                            </svg>
                            Add
                        </a>
                    </div>
                </div>
            </div>

            <!-- Product 3: Matte Black HPL -->
            <div class="wv-product-card">
                <img src="<%= ResolveUrl("~/Images/matte-black-hpl.jpg") %>" alt="Matte Black HPL" class="wv-product-thumb" />
                <div class="wv-product-info">
                    <h3 class="wv-product-name">Matte Black HPL</h3>
                    <p class="wv-product-sub">Anti-fingerprint, soft touch.</p>
                    <div class="wv-price-block">
                        <span class="wv-price-val">&#8377;55.00</span>
                        <span class="wv-price-unit">/sq ft</span>
                    </div>
                    <div class="wv-btn-row">
                        <a href="ProductDetails.aspx" class="wv-btn-details">Details</a>
                        <a href="Cart.aspx" class="wv-btn-cart">
                            <svg viewBox="0 0 24 24" fill="none" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
                                <circle cx="9" cy="21" r="1"></circle>
                                <circle cx="20" cy="21" r="1"></circle>
                                <path d="M1 1h4l2.68 13.39a2 2 0 0 0 2 1.61h9.72a2 2 0 0 0 2-1.61L23 6H6"></path>
                            </svg>
                            Add
                        </a>
                    </div>
                </div>
            </div>

            <!-- Product 4: White Oak Veneer -->
            <div class="wv-product-card">
                <img src="<%= ResolveUrl("~/Images/white-oak.jpg") %>" alt="White Oak Veneer" class="wv-product-thumb" />
                <div class="wv-product-info">
                    <h3 class="wv-product-name">White Oak Veneer</h3>
                    <p class="wv-product-sub">A-grade, quarter sawn.</p>
                    <div class="wv-price-block">
                        <span class="wv-price-val">&#8377;35.00</span>
                        <span class="wv-price-unit">/sq ft</span>
                    </div>
                    <div class="wv-btn-row">
                        <a href="ProductDetails.aspx" class="wv-btn-details">Details</a>
                        <a href="Cart.aspx" class="wv-btn-cart">
                            <svg viewBox="0 0 24 24" fill="none" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
                                <circle cx="9" cy="21" r="1"></circle>
                                <circle cx="20" cy="21" r="1"></circle>
                                <path d="M1 1h4l2.68 13.39a2 2 0 0 0 2 1.61h9.72a2 2 0 0 0 2-1.61L23 6H6"></path>
                            </svg>
                            Add
                        </a>
                    </div>
                </div>
            </div>
        </div>
    </section>
</asp:Content>
