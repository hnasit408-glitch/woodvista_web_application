<%@ Page Title="Premium Teak Veneer" Language="vb" AutoEventWireup="false" MasterPageFile="~/Site1.Master" CodeBehind="ProductDetails.aspx.vb" Inherits="WebApp.ProductDetails" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <!-- Breadcrumb Navigation -->
    <div class="wv-breadcrumb-container">
        <nav class="wv-breadcrumb" aria-label="Breadcrumb">
            <a href="Default.aspx">Home</a>
            <span class="wv-breadcrumb-separator">&gt;</span>
            <a href="Products.aspx">Products</a>
            <span class="wv-breadcrumb-separator">&gt;</span>
            <span class="wv-breadcrumb-current">Premium Teak Veneer</span>
        </nav>
    </div>

    <!-- Product Detail Container -->
    <div class="wv-product-detail-container">
        <!-- Left: Image Gallery -->
        <div class="wv-detail-gallery">
            <div class="wv-detail-main-img-box">
                <img id="mainProductImg" src='<%= ResolveUrl("~/Images/teak-veneer-main.jpg") %>' alt="Premium Teak Veneer" class="wv-detail-main-img" />
            </div>

            <!-- Thumbnails Row -->
            <div class="wv-detail-thumbs">
                <div class="wv-thumb-box active" onclick="switchDetailThumb(this, '<%= ResolveUrl("~/Images/teak-veneer-main.jpg") %>')">
                    <img src='<%= ResolveUrl("~/Images/teak-thumb-1.jpg") %>' alt="Teak grain close-up" />
                </div>
                <div class="wv-thumb-box" onclick="switchDetailThumb(this, '<%= ResolveUrl("~/Images/teak-thumb-2.jpg") %>')">
                    <img src='<%= ResolveUrl("~/Images/teak-thumb-2.jpg") %>' alt="Teak full slab view" />
                </div>
                <div class="wv-thumb-box" onclick="switchDetailThumb(this, '<%= ResolveUrl("~/Images/teak-thumb-3.jpg") %>')">
                    <img src='<%= ResolveUrl("~/Images/teak-thumb-3.jpg") %>' alt="Teak corner profile" />
                </div>
            </div>
        </div>

        <!-- Right: Product Information & Purchase -->
        <div class="wv-detail-info">
            <h1 class="wv-detail-title">Premium Teak Veneer</h1>
            
            <div class="wv-detail-price-wrap">
                <span class="wv-detail-price">&#8377;45.00</span>
                <span class="wv-detail-price-unit">/ sq.ft</span>
            </div>

            <p class="wv-detail-description">
                Our premium teak veneer offers unparalleled richness and depth, bringing the classic elegance of natural teak to any interior project. Sourced from sustainable plantations, each sheet exhibits unique, straight grain patterns and a warm, golden-brown hue that ages beautifully over time. Ideal for high-end cabinetry, architectural millwork, and bespoke furniture.
            </p>

            <div class="wv-detail-specs">
                <p><strong>Thickness:</strong> 0.6mm standard</p>
                <p><strong>Finish:</strong> Unfinished / Raw</p>
                <p><strong>Backing:</strong> Paper or Fleece available</p>
            </div>

            <!-- Select Size -->
            <div class="wv-detail-size-section">
                <div class="wv-detail-section-label">Select Size</div>
                <div class="wv-size-options">
                    <button type="button" class="wv-size-btn active" onclick="selectSize(this)">8ft x 4ft</button>
                    <button type="button" class="wv-size-btn" onclick="selectSize(this)">10ft x 4ft</button>
                </div>
            </div>

            <!-- Quantity Stepper -->
            <div class="wv-detail-qty-section">
                <span class="wv-detail-qty-label">Quantity (sq.ft):</span>
                <div class="wv-qty-stepper">
                    <button type="button" class="wv-stepper-btn" onclick="stepQty(-32)">&minus;</button>
                    <span id="txtQty" class="wv-stepper-val">32</span>
                    <button type="button" class="wv-stepper-btn" onclick="stepQty(32)">&#43;</button>
                </div>
            </div>

            <!-- Action Buttons -->
            <div class="wv-detail-action-row">
                <a href="Cart.aspx" class="wv-btn-detail-add-cart">
                    <svg viewBox="0 0 24 24" fill="none" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
                        <circle cx="9" cy="21" r="1"></circle>
                        <circle cx="20" cy="21" r="1"></circle>
                        <path d="M1 1h4l2.68 13.39a2 2 0 0 0 2 1.61h9.72a2 2 0 0 0 2-1.61L23 6H6"></path>
                    </svg>
                    Add to Cart
                </a>
                <a href="Wishlist.aspx" class="wv-btn-detail-wishlist" title="Add to Wishlist" aria-label="Add to Wishlist">
                    <svg viewBox="0 0 24 24" fill="none" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round">
                        <path d="M20.84 4.61a5.5 5.5 0 0 0-7.78 0L12 5.67l-1.06-1.06a5.5 5.5 0 0 0-7.78 7.78l1.06 1.06L12 21.23l7.78-7.78 1.06-1.06a5.5 5.5 0 0 0 0-7.78z"></path>
                    </svg>
                </a>
            </div>
        </div>
    </div>

    <!-- Client Script for Interactive Gallery & Size Toggle -->
    <script type="text/javascript">
        function switchDetailThumb(el, src) {
            var mainImg = document.getElementById('mainProductImg');
            if (mainImg) {
                mainImg.src = src;
            }
            var thumbs = document.querySelectorAll('.wv-thumb-box');
            thumbs.forEach(function (t) { t.classList.remove('active'); });
            el.classList.add('active');
        }

        function selectSize(btn) {
            var btns = document.querySelectorAll('.wv-size-btn');
            btns.forEach(function (b) { b.classList.remove('active'); });
            btn.classList.add('active');
        }

        function stepQty(delta) {
            var qtySpan = document.getElementById('txtQty');
            if (qtySpan) {
                var current = parseInt(qtySpan.innerText) || 32;
                var next = current + delta;
                if (next < 32) next = 32;
                qtySpan.innerText = next;
            }
        }
    </script>
</asp:Content>
