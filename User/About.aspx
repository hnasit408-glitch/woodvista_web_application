<%@ Page Title="About Us" Language="VB" MasterPageFile="~/Site1.Master" AutoEventWireup="false" CodeBehind="About.aspx.vb" Inherits="WebApp.About" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <div class="wv-about-container">
        <!-- Top 2-Column Section -->
        <div class="wv-about-grid">
            <!-- Left: Text Information -->
            <div class="wv-about-text">
                <h1>About WoodVista</h1>
                <p>WoodVista is a premier destination for architects, interior designers, and discerning builders seeking the finest quality plywood and decorative laminates. Established with a commitment to excellence, we bridge the gap between raw material utility and sophisticated architectural aesthetics.</p>
                <p>Our curated selection represents the pinnacle of sustainable forestry and advanced manufacturing techniques. We believe that the foundation of exceptional design lies in the structural integrity and surface beauty of the materials used. From durable structural panels to intricate veneer finishes, WoodVista provides the essential building blocks for visionary spaces.</p>
            </div>

            <!-- Right: Showroom Image -->
            <div class="wv-about-img-wrap">
                <img src='<%= ResolveUrl("~/Images/about-showroom.jpg") %>' alt="WoodVista Showroom" class="wv-about-img" />
            </div>
        </div>

        <!-- Mission Statement Box -->
        <div class="wv-mission-card">
            <h2>Our Mission</h2>
            <p>To empower builders and designers by providing uncompromising access to premium structural and decorative wood products, supported by technical expertise and a streamlined selection process. We strive to be the most reliable structural partner in the realization of extraordinary architectural environments.</p>
        </div>
    </div>
</asp:Content>
