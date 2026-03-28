<%@ Page Title="" Language="C#" MasterPageFile="~/User/Site1.Master" AutoEventWireup="true" CodeBehind="Product.aspx.cs" Inherits="miniSite.User.Product" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style>
        .product-image-container {
            overflow: hidden;
            background: #fff;
        }

        .zoom-effect {
            transition: transform 0.5s ease;
            max-height: 500px;
        }

        .product-image-container:hover .zoom-effect {
            transform: scale(1.1); /* Subtle zoom when looking at product */
        }

        .breadcrumb-item + .breadcrumb-item::before {
            content: ">";
        }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <div class="container my-5 pb-5">
        <div class="row g-5">
            <!-- Left Side: Product Image -->
            <div class="col-md-6 text-center">
                <div class="product-image-container p-3 border rounded shadow-sm bg-white">
                    <asp:Image ID="imgProduct" runat="server" CssClass="img-fluid rounded zoom-effect" />
                </div>
            </div>

            <!-- Right Side: Product Information -->
            <div class="col-md-6">
                <nav aria-label="breadcrumb" class="mb-3">
                    <ol class="breadcrumb small text-uppercase">
                        <li class="breadcrumb-item"><a href="Default.aspx" class="text-decoration-none text-muted">Home</a></li>
                        <li class="breadcrumb-item active">
                            <asp:Label ID="lblCategory" runat="server" Text="Product" /></li>
                    </ol>
                </nav>

                <h1 class="display-5 fw-bold mb-2">
                    <asp:Label ID="lblTitle" runat="server" Text="Product Name" />
                </h1>

                <div class="d-flex align-items-center mb-3 text-warning">
                    <i class="fas fa-star"></i><i class="fas fa-star"></i><i class="fas fa-star"></i><i class="fas fa-star"></i><i class="fas fa-star-half-alt"></i>
                    <span class="ms-2 text-muted small">(4.5/5 Rating)</span>
                </div>

                <h2 class="text-primary fw-bold mb-4">₹<asp:Label ID="lblPrice" runat="server" Text="0.00" />
                </h2>

                <div class="mb-4">
                    <h6 class="fw-bold text-uppercase border-bottom pb-2">Description</h6>
                    <p class="text-muted leading-relaxed">
                        <asp:Label ID="lblDescription" runat="server" Text="Detailed product information goes here." />
                    </p>
                </div>

                <!-- Action Buttons -->
                <div class="d-grid gap-2 d-md-flex mt-4">
                    <asp:LinkButton ID="btnAddToCart" runat="server" CssClass="btn btn-dark btn-lg px-5 rounded-pill" OnClick="btnAddToCart_Click">
                        <i class="fas fa-shopping-cart me-2"></i> Add to Cart
                    </asp:LinkButton>
                    <asp:LinkButton ID="btnBuyNow" runat="server" CssClass="btn btn-outline-primary btn-lg px-5 rounded-pill" OnClick="btnBuyNow_Click">
                        Buy Now
                    </asp:LinkButton>

                </div>
                <div class="mt-3">
                    <asp:Label ID="Label1" runat="server" Visible="false" CssClass="alert d-block p-2 text-center"></asp:Label>
                </div>


                <div class="mt-4 p-3 bg-light rounded border-start border-primary border-4">
                    <p class="mb-0 small"><i class="fas fa-truck me-2"></i>Free Delivery on orders above ₹499</p>
                </div>
            </div>
        </div>
    </div>
</asp:Content>
