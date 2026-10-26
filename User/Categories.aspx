<%@ Page Title="Categories" Language="vb" AutoEventWireup="false" MasterPageFile="~/Site1.Master" CodeBehind="Categories.aspx.vb" Inherits="WebApp.Categories" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <div class="wv-categories-container">
        <!-- Categories Page Header -->
        <div class="wv-categories-header">
            <h1 class="wv-categories-title">Shop by Category</h1>
            <p class="wv-categories-subtitle">Explore our extensive collection of premium wood materials for your next project. We source only the highest quality materials to ensure durability and aesthetic excellence.</p>
        </div>

        <!-- 4-Column Category Cards Grid -->
        <div class="wv-categories-grid">
            <!-- Category 1: Plywood -->
            <div class="wv-category-card">
                <div class="wv-category-img-wrap">
                    <img src='<%= ResolveUrl("~/Images/white-oak-product.jpg") %>' alt="Plywood" class="wv-category-img" />
                </div>
                <div class="wv-category-body">
                    <h3 class="wv-category-title">Plywood</h3>
                    <p class="wv-category-desc">Durable and versatile engineered wood for structural and interior applications.</p>
                    <a href="Products.aspx" class="wv-btn-category-view">View Products</a>
                </div>
            </div>

            <!-- Category 2: Laminates -->
            <div class="wv-category-card">
                <div class="wv-category-img-wrap">
                    <img src='<%= ResolveUrl("~/Images/matte-black-hpl.jpg") %>' alt="Laminates" class="wv-category-img" />
                </div>
                <div class="wv-category-body">
                    <h3 class="wv-category-title">Laminates</h3>
                    <p class="wv-category-desc">Decorative surface finishes offering a wide range of colors and textures for furniture.</p>
                    <a href="Products.aspx" class="wv-btn-category-view">View Products</a>
                </div>
            </div>

            <!-- Category 3: MDF -->
            <div class="wv-category-card">
                <div class="wv-category-img-wrap">
                    <img src='<%= ResolveUrl("~/Images/baltic-birch.jpg") %>' alt="MDF" class="wv-category-img" />
                </div>
                <div class="wv-category-body">
                    <h3 class="wv-category-title">MDF</h3>
                    <p class="wv-category-desc">Medium Density Fiberboard, ideal for precision routing and smooth painted finishes.</p>
                    <a href="Products.aspx" class="wv-btn-category-view">View Products</a>
                </div>
            </div>

            <!-- Category 4: Interior Materials -->
            <div class="wv-category-card">
                <div class="wv-category-img-wrap">
                    <img src='<%= ResolveUrl("~/Images/teak-veneer-main.jpg") %>' alt="Interior Materials" class="wv-category-img" />
                </div>
                <div class="wv-category-body">
                    <h3 class="wv-category-title">Interior Materials</h3>
                    <p class="wv-category-desc">Veneers, edge banding, and specialized hardware for comprehensive interior solutions.</p>
                    <a href="Products.aspx" class="wv-btn-category-view">View Products</a>
                </div>
            </div>
        </div>
    </div>
</asp:Content>
