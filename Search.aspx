<%@ Page Title="Search Results" Language="vb" AutoEventWireup="false" MasterPageFile="~/Site1.Master" CodeBehind="Search.aspx.vb" Inherits="WebApp.Search" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <div class="wv-search-page-container">
        <!-- Search Page Header -->
        <div class="wv-search-page-header">
            <h1 class="wv-search-page-title">Search Results</h1>
            <p class="wv-search-page-sub">
                <asp:Literal ID="litSearchSub" runat="server">Showing products matching your search</asp:Literal>
            </p>

            <!-- Search Bar on Page -->
            <asp:Panel ID="pnlSearchBar" runat="server" DefaultButton="btnSearch" CssClass="wv-search-page-bar">
                <asp:TextBox ID="txtSearchInput" runat="server" placeholder="Search products..." CssClass="wv-search-page-input"></asp:TextBox>
                <asp:Button ID="btnSearch" runat="server" Text="Search" CssClass="wv-search-page-btn" UseSubmitBehavior="false" OnClick="btnSearch_Click" />
            </asp:Panel>
        </div>

        <!-- Results Count -->
        <p class="wv-search-count">
            <asp:Literal ID="litResultCount" runat="server"></asp:Literal>
        </p>

        <!-- No Results Message -->
        <asp:Panel ID="pnlNoResults" runat="server" Visible="false" CssClass="wv-search-no-results">
            <svg viewBox="0 0 24 24" fill="none" stroke-width="1.5" stroke-linecap="round" stroke-linejoin="round">
                <circle cx="11" cy="11" r="8"></circle>
                <line x1="21" y1="21" x2="16.65" y2="16.65"></line>
            </svg>
            <h2>No products found</h2>
            <p>Try a different keyword like "walnut", "plywood", "oak", or "laminate".</p>
            <a href="Products.aspx" class="wv-btn-browse-all">Browse All Products</a>
        </asp:Panel>

        <!-- Product Cards Grid -->
        <div class="wv-search-grid">
            <asp:Repeater ID="rptSearchResults" runat="server">
                <ItemTemplate>
                    <div class="wv-search-card">
                        <div class="wv-search-card-img-wrap">
                            <%# WebApp.DbHelper.FormatOfferBadge(Eval("DiscountPercent")) %>
                            <a href='<%# "ProductDetails.aspx?id=" & Eval("ProductId") %>'>
                                <img src='<%# ResolveUrl(If(IsDBNull(Eval("ImageUrl")) OrElse String.IsNullOrEmpty(Convert.ToString(Eval("ImageUrl"))), "~/Images/cart-oak-veneer.jpg", "~/" & Convert.ToString(Eval("ImageUrl")).TrimStart("~"c, "/"c))) %>' alt='<%# Eval("Name") %>' class="wv-search-card-img" />
                            </a>
                        </div>
                        <div class="wv-search-card-body">
                            <h3 class="wv-search-card-name">
                                <a href='<%# "ProductDetails.aspx?id=" & Eval("ProductId") %>' style="text-decoration:none; color:inherit;">
                                    <%# Eval("Name") %>
                                </a>
                            </h3>
                            <p class="wv-search-card-spec"><%# Eval("Specification") %></p>
                            <div class="wv-search-card-price"><%# WebApp.DbHelper.FormatPriceHtml(Eval("Price"), Eval("DiscountPercent")) %></div>
                            <div class="wv-search-card-actions">
                                <a href='<%# "Cart.aspx?add=" & Eval("ProductId") %>' class="wv-btn-add-cart-full">
                                    <svg viewBox="0 0 24 24" fill="none" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
                                        <circle cx="9" cy="21" r="1"></circle>
                                        <circle cx="20" cy="21" r="1"></circle>
                                        <path d="M1 1h4l2.68 13.39a2 2 0 0 0 2 1.61h9.72a2 2 0 0 0 2-1.61L23 6H6"></path>
                                    </svg>
                                    Add to Cart
                                </a>
                                <div class="wv-btn-row-dual">
                                    <a href='<%# "ProductDetails.aspx?id=" & Eval("ProductId") %>' class="wv-btn-view-details-outline">View Details</a>
                                    <a href='<%# "Wishlist.aspx?add=" & Eval("ProductId") %>' class="wv-btn-heart-outline" title="Add to Wishlist" aria-label="Add to Wishlist">
                                        <svg viewBox="0 0 24 24" fill="none" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round">
                                            <path d="M20.84 4.61a5.5 5.5 0 0 0-7.78 0L12 5.67l-1.06-1.06a5.5 5.5 0 0 0-7.78 7.78l1.06 1.06L12 21.23l7.78-7.78 1.06-1.06a5.5 5.5 0 0 0 0-7.78z"></path>
                                        </svg>
                                    </a>
                                </div>
                            </div>
                        </div>
                    </div>
                </ItemTemplate>
            </asp:Repeater>
        </div>
    </div>
</asp:Content>
