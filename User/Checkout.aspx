<%@ Page Title="Checkout" Language="vb" AutoEventWireup="false" MasterPageFile="~/Site1.Master" CodeBehind="Checkout.aspx.vb" Inherits="WebApp.Checkout" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <div class="wv-checkout-container">
        <!-- Page Header -->
        <div class="wv-checkout-header">
            <h1 class="wv-checkout-title">Checkout</h1>
            <p class="wv-checkout-subtitle">Complete your order securely.</p>
        </div>

        <div class="wv-checkout-grid">
            <!-- Left: Shipping Address & Payment Method -->
            <div>
                <!-- Shipping Address Card -->
                <div class="wv-checkout-card">
                    <h2 class="wv-checkout-card-title">Shipping Address</h2>

                    <div class="wv-form-row-2">
                        <div class="wv-form-group" style="margin-bottom: 16px;">
                            <label class="wv-form-label" for="<%= txtFirstName.ClientID %>">First Name</label>
                            <asp:TextBox ID="txtFirstName" runat="server" CssClass="wv-form-control" placeholder="Enter first name" AutoCompleteType="None"></asp:TextBox>
                            
                            <asp:RequiredFieldValidator ID="rfvFirstName" runat="server" 
                                ControlToValidate="txtFirstName" 
                                ErrorMessage="First name is required." 
                                ValidationGroup="CheckoutGroup" 
                                EnableClientScript="true" 
                                Display="Dynamic" 
                                CssClass="wv-validation-error">
                                First name is required.
                            </asp:RequiredFieldValidator>

                            <asp:RegularExpressionValidator ID="revFirstName" runat="server" 
                                ControlToValidate="txtFirstName" 
                                ErrorMessage="Please enter a valid first name (letters only)." 
                                ValidationExpression="^[a-zA-Z\s\.\'-]{2,30}$" 
                                ValidationGroup="CheckoutGroup" 
                                EnableClientScript="true" 
                                Display="Dynamic" 
                                CssClass="wv-validation-error">
                                Please enter a valid first name.
                            </asp:RegularExpressionValidator>
                        </div>
                        <div class="wv-form-group" style="margin-bottom: 16px;">
                            <label class="wv-form-label" for="<%= txtLastName.ClientID %>">Last Name</label>
                            <asp:TextBox ID="txtLastName" runat="server" CssClass="wv-form-control" placeholder="Enter last name" AutoCompleteType="None"></asp:TextBox>
                            
                            <asp:RequiredFieldValidator ID="rfvLastName" runat="server" 
                                ControlToValidate="txtLastName" 
                                ErrorMessage="Last name is required." 
                                ValidationGroup="CheckoutGroup" 
                                EnableClientScript="true" 
                                Display="Dynamic" 
                                CssClass="wv-validation-error">
                                Last name is required.
                            </asp:RequiredFieldValidator>

                            <asp:RegularExpressionValidator ID="revLastName" runat="server" 
                                ControlToValidate="txtLastName" 
                                ErrorMessage="Please enter a valid last name (letters only)." 
                                ValidationExpression="^[a-zA-Z\s\.\'-]{2,30}$" 
                                ValidationGroup="CheckoutGroup" 
                                EnableClientScript="true" 
                                Display="Dynamic" 
                                CssClass="wv-validation-error">
                                Please enter a valid last name.
                            </asp:RegularExpressionValidator>
                        </div>
                    </div>

                    <div class="wv-form-group" style="margin-bottom: 16px;">
                        <label class="wv-form-label" for="<%= txtAddress.ClientID %>">Address</label>
                        <asp:TextBox ID="txtAddress" runat="server" CssClass="wv-form-control" placeholder="Enter street address" AutoCompleteType="None"></asp:TextBox>
                        
                        <asp:RequiredFieldValidator ID="rfvAddress" runat="server" 
                            ControlToValidate="txtAddress" 
                            ErrorMessage="Street address is required." 
                            ValidationGroup="CheckoutGroup" 
                            EnableClientScript="true" 
                            Display="Dynamic" 
                            CssClass="wv-validation-error">
                            Street address is required.
                        </asp:RequiredFieldValidator>

                        <asp:RegularExpressionValidator ID="revAddress" runat="server" 
                            ControlToValidate="txtAddress" 
                            ErrorMessage="Please enter a valid street address (minimum 5 characters)." 
                            ValidationExpression="^.{5,120}$" 
                            ValidationGroup="CheckoutGroup" 
                            EnableClientScript="true" 
                            Display="Dynamic" 
                            CssClass="wv-validation-error">
                            Please enter a valid street address (min 5 characters).
                        </asp:RegularExpressionValidator>
                    </div>

                    <div class="wv-form-row-2" style="margin-bottom: 0;">
                        <div class="wv-form-group" style="margin-bottom: 0;">
                            <label class="wv-form-label" for="<%= txtCity.ClientID %>">City</label>
                            <asp:TextBox ID="txtCity" runat="server" CssClass="wv-form-control" placeholder="Enter city" AutoCompleteType="None"></asp:TextBox>
                            
                            <asp:RequiredFieldValidator ID="rfvCity" runat="server" 
                                ControlToValidate="txtCity" 
                                ErrorMessage="City is required." 
                                ValidationGroup="CheckoutGroup" 
                                EnableClientScript="true" 
                                Display="Dynamic" 
                                CssClass="wv-validation-error">
                                City is required.
                            </asp:RequiredFieldValidator>

                            <asp:RegularExpressionValidator ID="revCity" runat="server" 
                                ControlToValidate="txtCity" 
                                ErrorMessage="Please enter a valid city name." 
                                ValidationExpression="^[a-zA-Z\s\.\'-]{2,40}$" 
                                ValidationGroup="CheckoutGroup" 
                                EnableClientScript="true" 
                                Display="Dynamic" 
                                CssClass="wv-validation-error">
                                Please enter a valid city.
                            </asp:RegularExpressionValidator>
                        </div>
                        <div class="wv-form-group" style="margin-bottom: 0;">
                            <label class="wv-form-label" for="<%= txtZipCode.ClientID %>">ZIP Code</label>
                            <asp:TextBox ID="txtZipCode" runat="server" CssClass="wv-form-control" placeholder="Enter ZIP code" AutoCompleteType="None"></asp:TextBox>
                            
                            <asp:RequiredFieldValidator ID="rfvZipCode" runat="server" 
                                ControlToValidate="txtZipCode" 
                                ErrorMessage="ZIP code is required." 
                                ValidationGroup="CheckoutGroup" 
                                EnableClientScript="true" 
                                Display="Dynamic" 
                                CssClass="wv-validation-error">
                                ZIP code is required.
                            </asp:RequiredFieldValidator>

                            <asp:RegularExpressionValidator ID="revZipCode" runat="server" 
                                ControlToValidate="txtZipCode" 
                                ErrorMessage="Please enter a valid 5 or 6 digit ZIP code." 
                                ValidationExpression="^[0-9]{5,6}$" 
                                ValidationGroup="CheckoutGroup" 
                                EnableClientScript="true" 
                                Display="Dynamic" 
                                CssClass="wv-validation-error">
                                Please enter a valid 5 or 6 digit ZIP code.
                            </asp:RegularExpressionValidator>
                        </div>
                    </div>
                </div>

                <!-- Payment Method Card -->
                <div class="wv-checkout-card">
                    <h2 class="wv-checkout-card-title">Payment Method</h2>

                    <!-- Option 1: Cash on Delivery -->
                    <label class="wv-payment-option active" onclick="selectPayment(this)">
                        <input type="radio" name="paymentMethod" class="wv-payment-radio" checked="checked" />
                        <svg class="wv-payment-icon" viewBox="0 0 24 24" fill="none" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
                            <rect x="2" y="6" width="20" height="12" rx="2"></rect>
                            <circle cx="12" cy="12" r="2"></circle>
                            <path d="M6 12h.01M18 12h.01"></path>
                        </svg>
                        <span class="wv-payment-label">Cash on Delivery</span>
                    </label>

                    <!-- Option 2: Razorpay -->
                    <label class="wv-payment-option" onclick="selectPayment(this)">
                        <input type="radio" name="paymentMethod" class="wv-payment-radio" />
                        <svg class="wv-payment-icon" viewBox="0 0 24 24" fill="none" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
                            <rect x="1" y="4" width="22" height="16" rx="2" ry="2"></rect>
                            <line x1="1" y1="10" x2="23" y2="10"></line>
                        </svg>
                        <span class="wv-payment-label">Razorpay</span>
                    </label>
                </div>
            </div>

            <!-- Right: Order Summary Card -->
            <div class="wv-order-summary-card">
                <h2 class="wv-order-summary-title">Order Summary</h2>

                <!-- Item 1: Premium Oak Plywood -->
                <div class="wv-summary-item-row">
                    <div class="wv-summary-item-left">
                        <img src='<%= ResolveUrl("~/Images/checkout-oak-plywood.jpg") %>' alt="Premium Oak Plywood" class="wv-summary-item-thumb" />
                        <span class="wv-summary-item-name">Premium Oak Plywood (x2)</span>
                    </div>
                    <span class="wv-summary-item-price">&#8377;180.00</span>
                </div>

                <!-- Item 2: Walnut Laminate Sheet -->
                <div class="wv-summary-item-row" style="margin-bottom: 18px;">
                    <div class="wv-summary-item-left">
                        <img src='<%= ResolveUrl("~/Images/checkout-walnut-sheet.jpg") %>' alt="Walnut Laminate Sheet" class="wv-summary-item-thumb" />
                        <span class="wv-summary-item-name">Walnut Laminate Sheet (x1)</span>
                    </div>
                    <span class="wv-summary-item-price">&#8377;65.00</span>
                </div>

                <div class="wv-summary-divider"></div>

                <div class="wv-order-summary-row">
                    <span>Subtotal</span>
                    <span>&#8377;245.00</span>
                </div>

                <div class="wv-order-summary-row">
                    <span>Shipping</span>
                    <span>&#8377;25.00</span>
                </div>

                <div class="wv-order-summary-row" style="margin-bottom: 18px;">
                    <span>Tax</span>
                    <span>&#8377;21.60</span>
                </div>

                <div class="wv-order-summary-total">
                    <span>Total</span>
                    <span>&#8377;291.60</span>
                </div>

                <asp:Button ID="btnPlaceOrder" runat="server" 
                    Text="PLACE ORDER" 
                    CssClass="wv-btn-place-order" 
                    ValidationGroup="CheckoutGroup" 
                    CausesValidation="true" 
                    OnClick="btnPlaceOrder_Click" />

                <div class="wv-secure-badge">
                    <svg viewBox="0 0 24 24" fill="none" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
                        <rect x="3" y="11" width="18" height="11" rx="2" ry="2"></rect>
                        <path d="M7 11V7a5 5 0 0 1 10 0v4"></path>
                    </svg>
                    <span>Secure Checkout</span>
                </div>
            </div>
        </div>
    </div>

    <script type="text/javascript">
        function selectPayment(el) {
            var options = document.querySelectorAll('.wv-payment-option');
            options.forEach(function (opt) {
                opt.classList.remove('active');
            });
            el.classList.add('active');
            var radio = el.querySelector('input[type="radio"]');
            if (radio) {
                radio.checked = true;
            }
        }
    </script>
</asp:Content>
