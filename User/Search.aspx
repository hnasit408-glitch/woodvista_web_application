<%@ Page Title="Search Results" Language="vb" AutoEventWireup="false" MasterPageFile="~/Site1.Master" CodeBehind="Search.aspx.vb" Inherits="WebApp.Search" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <div class="wv-search-page-container">

        <!-- Search Header -->
        <div class="wv-search-page-header">
            <h1 class="wv-search-page-title">Search Results</h1>
            <p class="wv-search-page-sub" id="wvSearchSub">Showing results for your query</p>

            <!-- Search Bar on Page -->
            <div class="wv-search-page-bar">
                <input type="text" id="wvPageSearchInput" placeholder="Search products..." class="wv-search-page-input" />
                <button type="button" class="wv-search-page-btn" onclick="wvPageSearch()">
                    <svg viewBox="0 0 24 24" fill="none" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
                        <circle cx="11" cy="11" r="8"></circle>
                        <line x1="21" y1="21" x2="16.65" y2="16.65"></line>
                    </svg>
                    Search
                </button>
            </div>
        </div>

        <!-- No Results Message -->
        <div class="wv-search-no-results" id="wvNoResults" style="display:none;">
            <svg viewBox="0 0 24 24" fill="none" stroke-width="1.5" stroke-linecap="round" stroke-linejoin="round">
                <circle cx="11" cy="11" r="8"></circle>
                <line x1="21" y1="21" x2="16.65" y2="16.65"></line>
            </svg>
            <h2>No products found</h2>
            <p>Try a different keyword like "walnut", "plywood" or "oak".</p>
            <a href="Products.aspx" class="wv-btn-browse-all">Browse All Products</a>
        </div>

        <!-- Results Count -->
        <p class="wv-search-count" id="wvResultCount"></p>

        <!-- Product Cards Grid -->
        <div class="wv-search-grid" id="wvSearchGrid">

            <!-- Card 1: Baltic Birch Plywood -->
            <div class="wv-search-card"
                 data-name="Baltic Birch Plywood"
                 data-spec="18mm x 4ft x 8ft"
                 data-tags="baltic birch plywood wood sheet">
                <div class="wv-search-card-img-wrap">
                    <img src='<%= ResolveUrl("~/Images/baltic-birch-product.jpg") %>' alt="Baltic Birch Plywood" class="wv-search-card-img" />
                </div>
                <div class="wv-search-card-body">
                    <h3 class="wv-search-card-name">Baltic Birch Plywood</h3>
                    <p class="wv-search-card-spec">18mm x 4ft x 8ft</p>
                    <div class="wv-search-card-price">&#8377;85.00</div>
                    <div class="wv-search-card-actions">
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

            <!-- Card 2: Dark Walnut Laminate -->
            <div class="wv-search-card"
                 data-name="Dark Walnut Laminate"
                 data-spec="Matte Finish - 1mm"
                 data-tags="dark walnut laminate matte finish wood">
                <div class="wv-search-card-img-wrap">
                    <img src='<%= ResolveUrl("~/Images/dark-walnut-product.jpg") %>' alt="Dark Walnut Laminate" class="wv-search-card-img" />
                </div>
                <div class="wv-search-card-body">
                    <h3 class="wv-search-card-name">Dark Walnut Laminate</h3>
                    <p class="wv-search-card-spec">Matte Finish - 1mm</p>
                    <div class="wv-search-card-price">&#8377;45.00</div>
                    <div class="wv-search-card-actions">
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

            <!-- Card 3: Premium Marine Plywood -->
            <div class="wv-search-card"
                 data-name="Premium Marine Plywood"
                 data-spec="Waterproof - 12mm"
                 data-tags="premium marine plywood waterproof wood sheet">
                <div class="wv-search-card-img-wrap">
                    <img src='<%= ResolveUrl("~/Images/marine-plywood-product.jpg") %>' alt="Premium Marine Plywood" class="wv-search-card-img" />
                </div>
                <div class="wv-search-card-body">
                    <h3 class="wv-search-card-name">Premium Marine Plywood</h3>
                    <p class="wv-search-card-spec">Waterproof - 12mm</p>
                    <div class="wv-search-card-price">&#8377;120.00</div>
                    <div class="wv-search-card-actions">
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

            <!-- Card 4: White Oak Textured -->
            <div class="wv-search-card"
                 data-name="White Oak Textured"
                 data-spec="Embossed Laminate"
                 data-tags="white oak textured embossed laminate wood">
                <div class="wv-search-card-img-wrap">
                    <img src='<%= ResolveUrl("~/Images/white-oak-product.jpg") %>' alt="White Oak Textured" class="wv-search-card-img" />
                </div>
                <div class="wv-search-card-body">
                    <h3 class="wv-search-card-name">White Oak Textured</h3>
                    <p class="wv-search-card-spec">Embossed Laminate</p>
                    <div class="wv-search-card-price">&#8377;55.00</div>
                    <div class="wv-search-card-actions">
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

            <!-- Card 5: Matte Black HPL -->
            <div class="wv-search-card"
                 data-name="Matte Black HPL"
                 data-spec="High Pressure Laminate - 1mm"
                 data-tags="matte black hpl high pressure laminate dark">
                <div class="wv-search-card-img-wrap">
                    <img src='<%= ResolveUrl("~/Images/matte-black-hpl.jpg") %>' alt="Matte Black HPL" class="wv-search-card-img" />
                </div>
                <div class="wv-search-card-body">
                    <h3 class="wv-search-card-name">Matte Black HPL</h3>
                    <p class="wv-search-card-spec">High Pressure Laminate - 1mm</p>
                    <div class="wv-search-card-price">&#8377;55.00</div>
                    <div class="wv-search-card-actions">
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

            <!-- Card 6: Premium Oak Veneer -->
            <div class="wv-search-card"
                 data-name="Premium Oak Veneer"
                 data-spec="Natural Grain - 0.5mm"
                 data-tags="premium oak veneer natural grain wood sheet">
                <div class="wv-search-card-img-wrap">
                    <img src='<%= ResolveUrl("~/Images/white-oak.jpg") %>' alt="Premium Oak Veneer" class="wv-search-card-img" />
                </div>
                <div class="wv-search-card-body">
                    <h3 class="wv-search-card-name">Premium Oak Veneer</h3>
                    <p class="wv-search-card-spec">Natural Grain - 0.5mm</p>
                    <div class="wv-search-card-price">&#8377;125.00</div>
                    <div class="wv-search-card-actions">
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

        </div><!-- /#wvSearchGrid -->
    </div><!-- /.wv-search-page-container -->

    <script type="text/javascript">
        // ---- Search Filter Logic ----
        (function () {
            function getQueryParam(name) {
                var url = window.location.search;
                var params = new URLSearchParams(url);
                return params.get(name) || '';
            }

            function filterCards(query) {
                var q = query.toLowerCase().trim();
                var cards = document.querySelectorAll('.wv-search-card');
                var visible = 0;

                cards.forEach(function (card) {
                    var name = (card.getAttribute('data-name') || '').toLowerCase();
                    var spec = (card.getAttribute('data-spec') || '').toLowerCase();
                    var tags = (card.getAttribute('data-tags') || '').toLowerCase();
                    var combined = name + ' ' + spec + ' ' + tags;

                    if (q === '' || combined.indexOf(q) !== -1) {
                        card.style.display = '';
                        visible++;
                    } else {
                        card.style.display = 'none';
                    }
                });

                return visible;
            }

            function init() {
                var q = getQueryParam('q');

                // Pre-fill search input on page
                var inp = document.getElementById('wvPageSearchInput');
                if (inp) inp.value = q;

                // Update subtitle
                var sub = document.getElementById('wvSearchSub');
                if (sub) {
                    sub.textContent = q ? 'Showing results for "' + q + '"' : 'Browse all products';
                }

                // Filter cards
                var visible = filterCards(q);

                // Show count or no-results
                var countEl = document.getElementById('wvResultCount');
                var noResults = document.getElementById('wvNoResults');
                var grid = document.getElementById('wvSearchGrid');

                if (visible === 0) {
                    if (noResults) noResults.style.display = '';
                    if (grid) grid.style.display = 'none';
                    if (countEl) countEl.style.display = 'none';
                } else {
                    if (noResults) noResults.style.display = 'none';
                    if (grid) grid.style.display = '';
                    if (countEl) {
                        countEl.textContent = visible + (visible === 1 ? ' product found' : ' products found');
                        countEl.style.display = '';
                    }
                }
            }

            if (document.readyState === 'loading') {
                document.addEventListener('DOMContentLoaded', init);
            } else {
                init();
            }
        })();

        // Search on this page
        function wvPageSearch() {
            var q = document.getElementById('wvPageSearchInput').value.trim();
            window.location = 'Search.aspx?q=' + encodeURIComponent(q);
        }
        document.addEventListener('DOMContentLoaded', function () {
            var inp = document.getElementById('wvPageSearchInput');
            if (inp) {
                inp.addEventListener('keydown', function (e) {
                    if (e.key === 'Enter') {
                        e.preventDefault();
                        wvPageSearch();
                    }
                });
            }
        });
    </script>
</asp:Content>
