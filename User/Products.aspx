<%@ Page Title="Products" Language="vb" AutoEventWireup="false" MasterPageFile="~/Site1.Master" CodeBehind="Products.aspx.vb" Inherits="WebApp.Products" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <div class="wv-products-page-container">
        <!-- Collection Header -->
        <div class="wv-collection-header">
            <h1 class="wv-collection-title">Our Collection</h1>
            <p class="wv-collection-sub">Premium plywood and laminates for your next project.</p>
        </div>

        <!-- 4-Column Product Cards Grid -->
        <div class="wv-collection-grid">
            <!-- Product 1: Baltic Birch Plywood -->
            <div class="wv-collection-card">
                <div class="wv-collection-img-wrap">
                    <img src='<%= ResolveUrl("~/Images/baltic-birch-product.jpg") %>' alt="Baltic Birch Plywood" class="wv-collection-img" />
                </div>
                <div class="wv-collection-body">
                    <h3 class="wv-collection-name">Baltic Birch Plywood</h3>
                    <p class="wv-collection-spec">18mm x 4ft x 8ft</p>
                    <div class="wv-collection-price">&#8377;85.00</div>
                    
                    <div class="wv-collection-actions">
                        <a href="Cart.aspx" class="wv-btn-add-cart-full">
                            <svg viewBox="0 0 24 24" fill="none" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
                                <circle cx="9" cy="21" r="1"></circle>
                                <circle cx="20" cy="21" r="1"></circle>
                                <path d="M1 1h4l2.68 13.39a2 2 0 0 0 2 1.61h9.72a2 2 0 0 0 2-1.61L23 6H6"></path>
                            </svg>
                            Add to Cart
                        </a>
                        <div class="wv-btn-row-dual">
                            <a href="ProductDetails.aspx" class="wv-btn-view-details-outline">View Details</a>
                            <a href="Wishlist.aspx" class="wv-btn-heart-outline" title="Add to Wishlist" aria-label="Add to Wishlist">
                                <svg viewBox="0 0 24 24" fill="none" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round">
                                    <path d="M20.84 4.61a5.5 5.5 0 0 0-7.78 0L12 5.67l-1.06-1.06a5.5 5.5 0 0 0-7.78 7.78l1.06 1.06L12 21.23l7.78-7.78 1.06-1.06a5.5 5.5 0 0 0 0-7.78z"></path>
                                </svg>
                            </a>
                        </div>
                    </div>
                </div>
            </div>

            <!-- Product 2: Dark Walnut Laminate -->
            <div class="wv-collection-card">
                <div class="wv-collection-img-wrap">
                    <img src='<%= ResolveUrl("~/Images/dark-walnut-product.jpg") %>' alt="Dark Walnut Laminate" class="wv-collection-img" />
                </div>
                <div class="wv-collection-body">
                    <h3 class="wv-collection-name">Dark Walnut Laminate</h3>
                    <p class="wv-collection-spec">Matte Finish - 1mm</p>
                    <div class="wv-collection-price">&#8377;45.00</div>
                    
                    <div class="wv-collection-actions">
                        <a href="Cart.aspx" class="wv-btn-add-cart-full">
                            <svg viewBox="0 0 24 24" fill="none" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
                                <circle cx="9" cy="21" r="1"></circle>
                                <circle cx="20" cy="21" r="1"></circle>
                                <path d="M1 1h4l2.68 13.39a2 2 0 0 0 2 1.61h9.72a2 2 0 0 0 2-1.61L23 6H6"></path>
                            </svg>
                            Add to Cart
                        </a>
                        <div class="wv-btn-row-dual">
                            <a href="ProductDetails.aspx" class="wv-btn-view-details-outline">View Details</a>
                            <a href="Wishlist.aspx" class="wv-btn-heart-outline" title="Add to Wishlist" aria-label="Add to Wishlist">
                                <svg viewBox="0 0 24 24" fill="none" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round">
                                    <path d="M20.84 4.61a5.5 5.5 0 0 0-7.78 0L12 5.67l-1.06-1.06a5.5 5.5 0 0 0-7.78 7.78l1.06 1.06L12 21.23l7.78-7.78 1.06-1.06a5.5 5.5 0 0 0 0-7.78z"></path>
                                </svg>
                            </a>
                        </div>
                    </div>
                </div>
            </div>

            <!-- Product 3: Premium Marine Plywood -->
            <div class="wv-collection-card">
                <div class="wv-collection-img-wrap">
                    <img src='<%= ResolveUrl("~/Images/marine-plywood-product.jpg") %>' alt="Premium Marine Plywood" class="wv-collection-img" />
                </div>
                <div class="wv-collection-body">
                    <h3 class="wv-collection-name">Premium Marine Plywood</h3>
                    <p class="wv-collection-spec">Waterproof - 12mm</p>
                    <div class="wv-collection-price">&#8377;120.00</div>
                    
                    <div class="wv-collection-actions">
                        <a href="Cart.aspx" class="wv-btn-add-cart-full">
                            <svg viewBox="0 0 24 24" fill="none" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
                                <circle cx="9" cy="21" r="1"></circle>
                                <circle cx="20" cy="21" r="1"></circle>
                                <path d="M1 1h4l2.68 13.39a2 2 0 0 0 2 1.61h9.72a2 2 0 0 0 2-1.61L23 6H6"></path>
                            </svg>
                            Add to Cart
                        </a>
                        <div class="wv-btn-row-dual">
                            <a href="ProductDetails.aspx" class="wv-btn-view-details-outline">View Details</a>
                            <a href="Wishlist.aspx" class="wv-btn-heart-outline" title="Add to Wishlist" aria-label="Add to Wishlist">
                                <svg viewBox="0 0 24 24" fill="none" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round">
                                    <path d="M20.84 4.61a5.5 5.5 0 0 0-7.78 0L12 5.67l-1.06-1.06a5.5 5.5 0 0 0-7.78 7.78l1.06 1.06L12 21.23l7.78-7.78 1.06-1.06a5.5 5.5 0 0 0 0-7.78z"></path>
                                </svg>
                            </a>
                        </div>
                    </div>
                </div>
            </div>

            <!-- Product 4: White Oak Textured -->
            <div class="wv-collection-card">
                <div class="wv-collection-img-wrap">
                    <img src='<%= ResolveUrl("~/Images/white-oak-product.jpg") %>' alt="White Oak Textured" class="wv-collection-img" />
                </div>
                <div class="wv-collection-body">
                    <h3 class="wv-collection-name">White Oak Textured</h3>
                    <p class="wv-collection-spec">Embossed Laminate</p>
                    <div class="wv-collection-price">&#8377;55.00</div>
                    
                    <div class="wv-collection-actions">
                        <a href="Cart.aspx" class="wv-btn-add-cart-full">
                            <svg viewBox="0 0 24 24" fill="none" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
                                <circle cx="9" cy="21" r="1"></circle>
                                <circle cx="20" cy="21" r="1"></circle>
                                <path d="M1 1h4l2.68 13.39a2 2 0 0 0 2 1.61h9.72a2 2 0 0 0 2-1.61L23 6H6"></path>
                            </svg>
                            Add to Cart
                        </a>
                        <div class="wv-btn-row-dual">
                            <a href="ProductDetails.aspx" class="wv-btn-view-details-outline">View Details</a>
                            <a href="Wishlist.aspx" class="wv-btn-heart-outline" title="Add to Wishlist" aria-label="Add to Wishlist">
                                <svg viewBox="0 0 24 24" fill="none" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round">
                                    <path d="M20.84 4.61a5.5 5.5 0 0 0-7.78 0L12 5.67l-1.06-1.06a5.5 5.5 0 0 0-7.78 7.78l1.06 1.06L12 21.23l7.78-7.78 1.06-1.06a5.5 5.5 0 0 0 0-7.78z"></path>
                                </svg>
                            </a>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>
</asp:Content>
