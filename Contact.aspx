<%@ Page Title="Contact" Language="VB" MasterPageFile="~/Site1.Master" AutoEventWireup="false" CodeBehind="Contact.aspx.vb" Inherits="WebApp.Contact" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <div class="wv-contact-container">
        <!-- Page Header -->
        <div class="wv-contact-header">
            <h1 class="wv-contact-title">Contact Us</h1>
            <p class="wv-contact-subtitle">We'd love to hear from you. Get in touch with the WoodVista team.</p>
        </div>

        <!-- 2-Column Contact Grid -->
        <div class="wv-contact-grid">
            <!-- Left: Office & Showroom Details -->
            <div class="wv-contact-info-card">
                <!-- Office Address -->
                <div class="wv-contact-block">
                    <h3 class="wv-contact-label">Office Address</h3>
                    <div class="wv-contact-value-row">
                        <svg class="wv-contact-icon" viewBox="0 0 24 24" fill="none" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
                            <path d="M21 10c0 7-9 13-9 13s-9-6-9-13a9 9 0 0 1 18 0z"></path>
                            <circle cx="12" cy="10" r="3"></circle>
                        </svg>
                        <span>123 Timber Lane, Woodville, WV 54321</span>
                    </div>
                </div>

                <!-- Phone -->
                <div class="wv-contact-block">
                    <h3 class="wv-contact-label">Phone</h3>
                    <div class="wv-contact-value-row">
                        <svg class="wv-contact-icon" viewBox="0 0 24 24" fill="none" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
                            <path d="M22 16.92v3a2 2 0 0 1-2.18 2 19.79 19.79 0 0 1-8.63-3.07 19.5 19.5 0 0 1-6-6 19.79 19.79 0 0 1-3.07-8.67A2 2 0 0 1 4.11 2h3a2 2 0 0 1 2 1.72 12.84 12.84 0 0 0 .7 2.81 2 2 0 0 1-.45 2.11L8.09 9.91a16 16 0 0 0 6 6l1.27-1.27a2 2 0 0 1 2.11-.45 12.84 12.84 0 0 0 2.81.7A2 2 0 0 1 22 16.92z"></path>
                        </svg>
                        <span>(555) 123-4567</span>
                    </div>
                </div>

                <!-- Email -->
                <div class="wv-contact-block">
                    <h3 class="wv-contact-label">Email</h3>
                    <div class="wv-contact-value-row">
                        <svg class="wv-contact-icon" viewBox="0 0 24 24" fill="none" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
                            <path d="M4 4h16c1.1 0 2 .9 2 2v12c0 1.1-.9 2-2 2H4c-1.1 0-2-.9-2-2V6c0-1.1.9-2 2-2z"></path>
                            <polyline points="22,6 12,13 2,6"></polyline>
                        </svg>
                        <span>info@woodvista.com</span>
                    </div>
                </div>

                <!-- Showroom Image -->
                <div class="wv-contact-img-wrap">
                    <img src='<%= ResolveUrl("~/Images/contact-showroom.jpg") %>' alt="WoodVista Showroom" class="wv-contact-img" />
                </div>
            </div>

            <!-- Right: Contact Inquiry Form -->
            <div class="wv-contact-form-card">
                <asp:Label ID="lblStatus" runat="server" Visible="false" style="display:block; padding:12px; margin-bottom:16px; border-radius:6px; font-weight:600; text-align:center;"></asp:Label>
                <div class="wv-contact-form-group">
                    <label class="wv-contact-form-label" for="<%= txtFullName.ClientID %>">Full Name</label>
                    <asp:TextBox ID="txtFullName" runat="server" CssClass="wv-form-control" placeholder="enter name " AutoCompleteType="None"></asp:TextBox>
                    
                    <asp:RequiredFieldValidator ID="rfvFullName" runat="server" 
                        ControlToValidate="txtFullName" 
                        ErrorMessage="Full Name is required." 
                        ValidationGroup="ContactGroup" 
                        EnableClientScript="true" 
                        Display="Dynamic" 
                        CssClass="wv-validation-error">
                        Full Name is required.
                    </asp:RequiredFieldValidator>

                    <asp:RegularExpressionValidator ID="revFullName" runat="server" 
                        ControlToValidate="txtFullName" 
                        ErrorMessage="Please enter your full name (first and last name)." 
                        ValidationExpression="^[a-zA-Z]{2,}(?:\s+[a-zA-Z]{1,})+$" 
                        ValidationGroup="ContactGroup" 
                        EnableClientScript="true" 
                        Display="Dynamic" 
                        CssClass="wv-validation-error">
                        Please enter your full name (first and last name).
                    </asp:RegularExpressionValidator>
                </div>

                <div class="wv-contact-form-group">
                    <label class="wv-contact-form-label" for="<%= txtEmail.ClientID %>">Email Address</label>
                    <asp:TextBox ID="txtEmail" runat="server" CssClass="wv-form-control" TextMode="SingleLine" placeholder="enter email" AutoCompleteType="None"></asp:TextBox>
                    
                    <asp:RequiredFieldValidator ID="rfvEmail" runat="server" 
                        ControlToValidate="txtEmail" 
                        ErrorMessage="Email address is required." 
                        ValidationGroup="ContactGroup" 
                        EnableClientScript="true" 
                        Display="Dynamic" 
                        CssClass="wv-validation-error">
                        Email address is required.
                    </asp:RequiredFieldValidator>

                    <asp:RegularExpressionValidator ID="revEmail" runat="server" 
                        ControlToValidate="txtEmail" 
                        ErrorMessage="Please enter a valid email address." 
                        ValidationExpression="^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$" 
                        ValidationGroup="ContactGroup" 
                        EnableClientScript="true" 
                        Display="Dynamic" 
                        CssClass="wv-validation-error">
                        Please enter a valid email address.
                    </asp:RegularExpressionValidator>
                </div>

                <div class="wv-contact-form-group">
                    <label class="wv-contact-form-label" for="<%= txtMessage.ClientID %>">Message</label>
                    <asp:TextBox ID="txtMessage" runat="server" CssClass="wv-contact-textarea" TextMode="MultiLine" Rows="6" placeholder="enter address"></asp:TextBox>
                    
                    <asp:RequiredFieldValidator ID="rfvMessage" runat="server" 
                        ControlToValidate="txtMessage" 
                        ErrorMessage="Message is required." 
                        ValidationGroup="ContactGroup" 
                        EnableClientScript="true" 
                        Display="Dynamic" 
                        CssClass="wv-validation-error">
                        Message is required.
                    </asp:RequiredFieldValidator>

                    <asp:RegularExpressionValidator ID="revMessage" runat="server" 
                        ControlToValidate="txtMessage" 
                        ErrorMessage="Please enter at least 10 characters in your message." 
                        ValidationExpression="^[\s\S]{10,2000}$" 
                        ValidationGroup="ContactGroup" 
                        EnableClientScript="true" 
                        Display="Dynamic" 
                        CssClass="wv-validation-error">
                        Please enter at least 10 characters in your message.
                    </asp:RegularExpressionValidator>
                </div>

                <asp:Button ID="btnSendMessage" runat="server" 
                    Text="Send Message" 
                    CssClass="wv-btn-send-message" 
                    ValidationGroup="ContactGroup" 
                    CausesValidation="true" 
                    OnClick="btnSendMessage_Click" />
            </div>
        </div>
    </div>
</asp:Content>
