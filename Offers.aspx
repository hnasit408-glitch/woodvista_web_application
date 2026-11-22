<%@ Page Title="Special Offers" Language="vb" AutoEventWireup="false" MasterPageFile="~/Site1.Master" CodeBehind="Offers.aspx.vb" Inherits="WebApp.Offers" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <div class="wv-products-page-container">
        <div class="wv-collection-header">
            <h1 class="wv-collection-title">Offers</h1>
            <p class="wv-collection-sub">Products currently available with direct discounts.</p>
        </div>

        <asp:Panel ID="pnlNoOffers" runat="server" Visible="false" style="text-align:center; padding:40px; color:#716b67;">
            <h3>No products on offer right now.</h3>
            <p><a href="Products.aspx" class="wv-btn-view-details-outline" style="display:inline-block; margin-top:12px;">View All Products</a></p>
        </asp:Panel>

        <div class="wv-collection-grid">
            <asp:Repeater ID="rptOffers" runat="server">
                <ItemTemplate>
                    <div class="wv-collection-card">
                        <div class="wv-collection-img-wrap">
                            <%# WebApp.DbHelper.FormatOfferBadge(Eval("DiscountPercent")) %>
                            <a href='<%# "ProductDetails.aspx?id=" & Eval("ProductId") %>'>
                                <img src='<%# ResolveUrl("~/" & Eval("ImageUrl").ToString()) %>' alt='<%# Eval("Name") %>' class="wv-collection-img" />
                            </a>
                        </div>
                        <div class="wv-collection-body">
                            <h3 class="wv-collection-name">
                                <a href='<%# "ProductDetails.aspx?id=" & Eval("ProductId") %>' style="text-decoration:none; color:inherit;">
                                    <%# Eval("Name") %>
                                </a>
                            </h3>
                            <p class="wv-collection-spec"><%# Eval("Specification") %></p>
                            <div class="wv-collection-price"><%# WebApp.DbHelper.FormatPriceHtml(Eval("Price"), Eval("DiscountPercent")) %></div>

                            <div class="wv-collection-actions">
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
