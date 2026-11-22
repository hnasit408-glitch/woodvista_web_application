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

        <!-- Dynamic Category Cards Grid -->
        <div class="wv-categories-grid">
            <asp:Repeater ID="rptCategories" runat="server">
                <ItemTemplate>
                    <div class="wv-category-card">
                        <div class="wv-category-img-wrap">
                            <img src='<%# ResolveUrl("~/" & Eval("ImageUrl").ToString()) %>' alt='<%# Eval("Name") %>' class="wv-category-img" />
                        </div>
                        <div class="wv-category-body">
                            <h3 class="wv-category-title"><%# Eval("Name") %></h3>
                            <p class="wv-category-desc"><%# Eval("Description") %></p>
                            <a href='<%# "Products.aspx?cat=" & Eval("CategoryId") %>' class="wv-btn-category-view">View Products</a>
                        </div>
                    </div>
                </ItemTemplate>
            </asp:Repeater>
        </div>
    </div>
</asp:Content>
