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

        <!-- Dynamic Product Cards Grid -->
        <div class="wv-products-grid">
            <asp:Repeater ID="rptFeatured" runat="server">
                <ItemTemplate>
                    <div class="wv-product-card">
                        <%# WebApp.DbHelper.FormatOfferBadge(Eval("DiscountPercent")) %>
                        <a href='<%# "ProductDetails.aspx?id=" & Eval("ProductId") %>'>
                            <img src='<%# ResolveUrl("~/" & Eval("ImageUrl").ToString()) %>' alt='<%# Eval("Name") %>' class="wv-product-thumb" />
                        </a>
                        <div class="wv-product-info">
                            <h3 class="wv-product-name">
                                <a href='<%# "ProductDetails.aspx?id=" & Eval("ProductId") %>' style="text-decoration:none; color:inherit;">
                                    <%# Eval("Name") %>
                                </a>
                            </h3>
                            <p class="wv-product-sub"><%# Eval("Specification") %></p>
                            <div class="wv-price-block">
                                <span class="wv-price-val"><%# WebApp.DbHelper.FormatPriceHtml(Eval("Price"), Eval("DiscountPercent")) %></span>
                            </div>
                            <div class="wv-btn-row">
                                <a href='<%# "ProductDetails.aspx?id=" & Eval("ProductId") %>' class="wv-btn-details">Details</a>
                                <a href='<%# "Cart.aspx?add=" & Eval("ProductId") %>' class="wv-btn-cart">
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
                </ItemTemplate>
            </asp:Repeater>
        </div>
    </section>
</asp:Content>
