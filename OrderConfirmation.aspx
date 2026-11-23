<%@ Page Title="Order Confirmed" Language="vb" AutoEventWireup="false" MasterPageFile="~/Site1.Master" CodeBehind="OrderConfirmation.aspx.vb" Inherits="WebApp.OrderConfirmation" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <div class="wv-orderconf-container">

        <!-- Success Icon -->
        <div class="wv-orderconf-icon-wrap">
            <svg class="wv-orderconf-check" viewBox="0 0 24 24" fill="none" stroke-width="2.5" stroke-linecap="round" stroke-linejoin="round">
                <circle cx="12" cy="12" r="10"></circle>
                <polyline points="9 12 11 14 15 10"></polyline>
            </svg>
        </div>

        <!-- Title -->
        <h1 class="wv-orderconf-title">Order Placed Successfully!</h1>
        <p class="wv-orderconf-sub">Thank you for shopping with WoodVista. Your order has been confirmed and will be processed shortly.</p>

        <!-- Order Info Card -->
        <div class="wv-orderconf-card">
            <div class="wv-orderconf-card-row">
                <span class="wv-orderconf-label">Order Number</span>
                <span class="wv-orderconf-value"><asp:Literal ID="litOrderNumber" runat="server">#WV-ORDER</asp:Literal></span>
            </div>
            <div class="wv-orderconf-card-row">
                <span class="wv-orderconf-label">Payment Method</span>
                <span class="wv-orderconf-value"><asp:Literal ID="litPaymentMethod" runat="server">Cash on Delivery</asp:Literal></span>
            </div>
            <div class="wv-orderconf-card-row">
                <span class="wv-orderconf-label">Estimated Delivery</span>
                <span class="wv-orderconf-value">3 – 5 Business Days</span>
            </div>
            <div class="wv-orderconf-card-row" style="border-bottom:none; margin-bottom:0; padding-bottom:0;">
                <span class="wv-orderconf-label">Order Total</span>
                <span class="wv-orderconf-value wv-orderconf-total">&#8377;<asp:Literal ID="litOrderTotal" runat="server">0.00</asp:Literal></span>
            </div>
        </div>

        <!-- Items Ordered -->
        <div class="wv-orderconf-items-card">
            <h2 class="wv-orderconf-items-title">Items Ordered</h2>

            <asp:Repeater ID="rptOrderedItems" runat="server">
                <ItemTemplate>
                    <div class="wv-orderconf-item-row">
                        <img src='<%# ResolveUrl("~/" & If(IsDBNull(Eval("ImageUrl")), "Images/woodvista.JPG", Eval("ImageUrl").ToString())) %>' alt='<%# Eval("ProductName") %>' class="wv-orderconf-item-thumb" />
                        <div class="wv-orderconf-item-info">
                            <span class="wv-orderconf-item-name"><%# Eval("ProductName") %></span>
                            <span class="wv-orderconf-item-spec">Qty: <%# Eval("Quantity") %></span>
                        </div>
                        <span class="wv-orderconf-item-price">&#8377;<%# String.Format("{0:N2}", Eval("TotalPrice")) %></span>
                    </div>
                </ItemTemplate>
            </asp:Repeater>
        </div>

        <!-- Action Buttons -->
        <div class="wv-orderconf-actions">
            <a href="Default.aspx" class="wv-orderconf-btn-home">Continue Shopping</a>
            <a href="Profile.aspx" class="wv-orderconf-btn-orders">View My Account</a>
        </div>

    </div>
</asp:Content>
