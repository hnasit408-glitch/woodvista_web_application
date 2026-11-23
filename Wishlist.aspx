<%@ Page Title="My Wishlist" Language="vb" AutoEventWireup="false" MasterPageFile="~/Site1.Master" CodeBehind="Wishlist.aspx.vb" Inherits="WebApp.Wishlist" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <div class="wv-wishlist-container">
        <!-- Wishlist Header -->
        <div class="wv-wishlist-header">
            <h1 class="wv-wishlist-title">Your Wishlist</h1>
            <p class="wv-wishlist-subtitle"><asp:Literal ID="litWishlistCount" runat="server">0 items saved for later.</asp:Literal></p>
        </div>

        <asp:Panel ID="pnlEmptyWishlist" runat="server" Visible="false" style="text-align:center; padding:60px 20px; background:#fff; border:1px solid #e7e2df; border-radius:8px; margin-top:20px;">
            <svg viewBox="0 0 24 24" fill="none" stroke="#716b67" stroke-width="1.5" stroke-linecap="round" stroke-linejoin="round" style="width:48px; height:48px; margin-bottom:16px;">
                <path d="M20.84 4.61a5.5 5.5 0 0 0-7.78 0L12 5.67l-1.06-1.06a5.5 5.5 0 0 0-7.78 7.78l1.06 1.06L12 21.23l7.78-7.78 1.06-1.06a5.5 5.5 0 0 0 0-7.78z"></path>
            </svg>
            <h2 style="font-size:20px; color:#292522; margin-bottom:8px;">Your wishlist is empty</h2>
            <p style="color:#716b67; margin-bottom:24px;">Explore our materials and save your favorites here.</p>
            <a href="Products.aspx" class="wv-btn-wishlist-cart" style="display:inline-block; width:auto; padding:10px 24px;">Browse Products</a>
        </asp:Panel>

        <!-- Dynamic Wishlist Cards Grid -->
        <div class="wv-wishlist-grid">
            <asp:Repeater ID="rptWishlist" runat="server">
                <ItemTemplate>
                    <div class="wv-wishlist-card">
                        <div class="wv-wishlist-img-wrap">
                            <%# WebApp.DbHelper.FormatOfferBadge(Eval("DiscountPercent")) %>
                            <a href='<%# "ProductDetails.aspx?id=" & Eval("ProductId") %>'>
                                <img src='<%# ResolveUrl("~/" & Eval("ImageUrl").ToString()) %>' alt='<%# Eval("Name") %>' class="wv-wishlist-img" />
                            </a>
                        </div>
                        <div class="wv-wishlist-body">
                            <h3 class="wv-wishlist-name">
                                <a href='<%# "ProductDetails.aspx?id=" & Eval("ProductId") %>' style="text-decoration:none; color:inherit;">
                                    <%# Eval("Name") %>
                                </a>
                            </h3>
                            <div class="wv-wishlist-price-row">
                                <%# WebApp.DbHelper.FormatPriceHtml(Eval("Price"), Eval("DiscountPercent")) %><span class="wv-wishlist-price-unit"> / sheet</span>
                            </div>
                            <div class="wv-wishlist-actions">
                                <a href='<%# "Cart.aspx?add=" & Eval("ProductId") %>' class="wv-btn-wishlist-cart">
                                    <svg viewBox="0 0 24 24" fill="none" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
                                        <circle cx="9" cy="21" r="1"></circle>
                                        <circle cx="20" cy="21" r="1"></circle>
                                        <path d="M1 1h4l2.68 13.39a2 2 0 0 0 2 1.61h9.72a2 2 0 0 0 2-1.61L23 6H6"></path>
                                    </svg>
                                    Add to Cart
                                </a>
                                <a href='<%# "Wishlist.aspx?remove=" & Eval("WishlistId") %>' class="wv-btn-wishlist-delete" title="Remove from Wishlist" aria-label="Remove from Wishlist" style="text-decoration:none; display:inline-flex; align-items:center; justify-content:center;">
                                    <svg viewBox="0 0 24 24" fill="none" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round">
                                        <polyline points="3 6 5 6 21 6"></polyline>
                                        <path d="M19 6v14a2 2 0 0 1-2 2H7a2 2 0 0 1-2-2V6m3 0V4a2 2 0 0 1 2-2h4a2 2 0 0 1 2 2v2"></path>
                                    </svg>
                                </a>
                            </div>
                        </div>
                    </div>
                </ItemTemplate>
            </asp:Repeater>
        </div>
    </div>
</asp:Content>
