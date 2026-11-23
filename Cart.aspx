<%@ Page Title="Your Cart" Language="vb" AutoEventWireup="false" MasterPageFile="~/Site1.Master" CodeBehind="Cart.aspx.vb" Inherits="WebApp.Cart" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <div class="wv-cart-page-container">
        <!-- Page Title -->
        <h1 class="wv-cart-page-title">Your Cart</h1>

        <asp:Panel ID="pnlEmptyCart" runat="server" Visible="false" style="text-align:center; padding:60px 20px; background:#fff; border:1px solid #e7e2df; border-radius:8px; margin-top:20px;">
            <svg viewBox="0 0 24 24" fill="none" stroke="#716b67" stroke-width="1.5" stroke-linecap="round" stroke-linejoin="round" style="width:48px; height:48px; margin-bottom:16px;">
                <circle cx="9" cy="21" r="1"></circle>
                <circle cx="20" cy="21" r="1"></circle>
                <path d="M1 1h4l2.68 13.39a2 2 0 0 0 2 1.61h9.72a2 2 0 0 0 2-1.61L23 6H6"></path>
            </svg>
            <h2 style="font-size:20px; color:#292522; margin-bottom:8px;">Your cart is currently empty</h2>
            <p style="color:#716b67; margin-bottom:24px;">Explore our premium collection of plywood, veneers, and laminates.</p>
            <a href="Products.aspx" class="wv-btn-checkout" style="display:inline-block; max-width:240px; margin:0 auto;">Explore Products</a>
        </asp:Panel>

        <asp:Panel ID="pnlCartContent" runat="server">
            <div class="wv-cart-grid">
                <!-- Left: Cart Items List -->
                <div>
                    <div class="wv-cart-items-card">
                        <asp:Repeater ID="rptCart" runat="server">
                            <ItemTemplate>
                                <div class="wv-cart-row">
                                    <div class="wv-cart-row-left">
                                        <a href='<%# "ProductDetails.aspx?id=" & Eval("ProductId") %>'>
                                            <img src='<%# ResolveUrl("~/" & Eval("ImageUrl").ToString()) %>' alt='<%# Eval("Name") %>' class="wv-cart-thumb" />
                                        </a>
                                        <div>
                                            <a href='<%# "ProductDetails.aspx?id=" & Eval("ProductId") %>' style="text-decoration:none; color:inherit;">
                                                <span class="wv-cart-name"><%# Eval("Name") %></span>
                                            </a>
                                            <div style="font-size:12px; color:#716b67; margin-top:2px;"><%# WebApp.DbHelper.FormatPriceHtml(Eval("Price"), Eval("DiscountPercent"), True) %> each</div>
                                        </div>
                                    </div>
                                    <div class="wv-cart-row-right">
                                        <div class="wv-cart-stepper">
                                            <a href='<%# "Cart.aspx?action=dec&id=" & Eval("CartId") %>' class="wv-cart-stepper-btn" style="text-decoration:none; display:inline-flex; align-items:center; justify-content:center;">&minus;</a>
                                            <span class="wv-cart-stepper-val"><%# Eval("Quantity") %></span>
                                            <a href='<%# "Cart.aspx?action=inc&id=" & Eval("CartId") %>' class="wv-cart-stepper-btn" style="text-decoration:none; display:inline-flex; align-items:center; justify-content:center;">&#43;</a>
                                        </div>
                                        <span class="wv-cart-price">&#8377;<%# String.Format("{0:N2}", WebApp.DbHelper.GetDiscountedPrice(Convert.ToDecimal(Eval("Price")), WebApp.DbHelper.ToDiscountPercent(Eval("DiscountPercent"))) * Convert.ToInt32(Eval("Quantity"))) %></span>
                                        <a href='<%# "Cart.aspx?action=del&id=" & Eval("CartId") %>' class="wv-cart-trash" title="Remove item" aria-label="Remove item" style="text-decoration:none; display:inline-flex; align-items:center; justify-content:center;">
                                            <svg viewBox="0 0 24 24" fill="none" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round">
                                                <polyline points="3 6 5 6 21 6"></polyline>
                                                <path d="M19 6v14a2 2 0 0 1-2 2H7a2 2 0 0 1-2-2V6m3 0V4a2 2 0 0 1 2-2h4a2 2 0 0 1 2 2v2"></path>
                                            </svg>
                                        </a>
                                    </div>
                                </div>
                            </ItemTemplate>
                        </asp:Repeater>
                    </div>

                    <!-- Continue Shopping Link -->
                    <a href="Products.aspx" class="wv-continue-link">&larr; Continue Shopping</a>
                </div>

                <!-- Right: Order Summary Card -->
                <div class="wv-order-summary-card">
                    <h2 class="wv-order-summary-title">Order Summary</h2>

                    <div class="wv-order-summary-row">
                        <span>Subtotal (<asp:Literal ID="litItemCount" runat="server">0</asp:Literal> items)</span>
                        <span>&#8377;<asp:Literal ID="litSubtotal" runat="server">0.00</asp:Literal></span>
                    </div>

                    <div class="wv-order-summary-row">
                        <span>Shipping</span>
                        <span>Free</span>
                    </div>

                    <div class="wv-order-summary-row">
                        <span>Tax (8% GST)</span>
                        <span>&#8377;<asp:Literal ID="litTax" runat="server">0.00</asp:Literal></span>
                    </div>

                    <asp:Panel ID="pnlOfferSavings" runat="server" Visible="false" CssClass="wv-order-summary-row" style="color:#15803d; font-weight:600; font-size:13px;">
                        <span>Product Offer Savings</span>
                        <span>&#8377;<asp:Literal ID="litOfferSavings" runat="server">0.00</asp:Literal> saved</span>
                    </asp:Panel>

                    <div class="wv-order-summary-total">
                        <span>Total</span>
                        <span>&#8377;<asp:Literal ID="litTotal" runat="server">0.00</asp:Literal></span>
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
        </asp:Panel>
    </div>
</asp:Content>
