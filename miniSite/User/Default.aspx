<%@ Page Title="Home" Language="C#" MasterPageFile="~/User/Site1.Master" AutoEventWireup="true" CodeBehind="Default.aspx.cs" Inherits="miniSite.User.Default" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style>
        .carousel-item img {
            height: 450px;
            object-fit: cover;
            border-radius: 8px;
        }

        .product-card img {
            height: 200px;
            object-fit: contain;
            padding: 10px;
        }

        .product-card {
            transition: transform 0.3s ease, box-shadow 0.3s ease;
            cursor: pointer;
        }


            .product-card:hover {
                transform: scale(1.05);
                box-shadow: 0 10px 20px rgba(0, 0, 0, 0.15) !important;
                z-index: 10;
            }


                .product-card:hover .card-img-top {
                    transform: scale(1.02);
                    transition: transform 0.3s ease;
                }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <!-- Hero Section -->
    <div class="bg-primary text-white p-5 text-center shadow-sm rounded-bottom mb-4">
        <h1 class="display-4 fw-bold text-uppercase">fAsHioN oN tREnD</h1>
        <p class="lead">Premium Fashion Collection at your fingertips</p>
    </div>

    <div class="container">
        <div class="row g-4">
            <!-- Carousel Section -->
            <div class="col-lg-8">
                <div id="myCarousel" class="carousel slide shadow rounded overflow-hidden" data-bs-ride="carousel">

                    <div class="carousel-inner">
                        <asp:Repeater ID="rptCarousel" runat="server">
                            <ItemTemplate>

                                <div class="carousel-item <%# Container.ItemIndex == 0 ? "active" : "" %>">
                                    <asp:Image ID="Image2" ImageUrl='<%#Eval("itmimg") %>' runat="server" class="d-block w-100" Style="height: 450px; object-fit: cover;" alt="New Arrival" />
                                    <div class="carousel-caption d-none d-md-block bg-dark bg-opacity-50 rounded">
                                        <h3><%# Eval("IName") %></h3>
                                        <p>Exclusive Fashion Trends</p>
                                    </div>
                                </div>
                            </ItemTemplate>
                        </asp:Repeater>
                    </div>

                    <!-- Controls -->
                    <button class="carousel-control-prev" type="button" data-bs-target="#myCarousel" data-bs-slide="prev">
                        <span class="carousel-control-prev-icon"></span>
                    </button>
                    <button class="carousel-control-next" type="button" data-bs-target="#myCarousel" data-bs-slide="next">
                        <span class="carousel-control-next-icon"></span>
                    </button>
                </div>
            </div>


            <!-- Sidebar Info Cards -->
            <div class="col-lg-4">
                <div class="card border-primary mb-3 shadow-sm">
                    <div class="card-header bg-primary text-white fw-bold">Latest News</div>
                    <div class="card-body">
                        <p class="card-text small">Check out our upcoming summer collection launches next week.</p>
                    </div>
                </div>
                <div class="card border-info shadow-sm">
                    <div class="card-header bg-info text-dark fw-bold">Special Announcement</div>
                    <div class="card-body">
                        <p class="card-text small">Free shipping on all orders above ₹599 this weekend!</p>
                    </div>
                </div>
            </div>
        </div>

        <!-- Featured Products -->
        <div class="text-center mt-5">
            <h3 class="display-6 mb-4 border-bottom pb-2">Featured Products</h3>
            <div class="row g-4">
                <asp:Repeater ID="rptFeaturedProduct" runat="server">
                    <ItemTemplate>

                        <div class="col-md-3">
                            <div class="card h-100 product-card shadow-sm border-0">

                                <asp:Image ID="Image1" ImageUrl='<%#Eval("Itmimg") %>' class="card-img-top" runat="server" />
                                <div class="card-body bg-light text-center">
                                    <h6 class="card-title fw-bold"><%# Eval("IName") %></h6>
                                    <p class="text-muted">₹<%# Eval("price", "{0:N2}") %></p>
                                    <a href='Product.aspx?id=<%# Eval("id") %>' class="btn btn-primary btn-sm w-100 rounded-pill">View Details</a>
                                </div>
                            </div>
                        </div>

                    </ItemTemplate>
                </asp:Repeater>

            </div>
        </div>

        <div class="text-left mt-5">
            <h3 class="display-6 mb-4 border-bottom pb-2">Category</h3>
            <div class="row g-4">
                <asp:Repeater ID="Repeater1" runat="server">
                    <ItemTemplate>
                        <div class="col-md-3">
                            <div class="card h-100 product-card shadow-sm border-0">
                                <a href='Shop.aspx?cid=<%# Eval("Cid") %>'>
                                    <div class="card-body bg-light text-center">

                                        <h6 class="card-title fw-bold"><%# Eval("CategoryName") %></h6>
                                        <p class="text-muted">Big Deal On Every Pick</p>

                                    </div>
                                </a>
                            </div>
                        </div>
                    </ItemTemplate>
                </asp:Repeater>
            </div>
        </div>

        <div class="text-left mt-5">
            <h3 class="display-6 mb-4 border-bottom pb-2">Men Fashion</h3>
            <div class="row g-4">
                <asp:Repeater ID="rptMenFashion" runat="server">
                    <ItemTemplate>

                        <div class="col-md-3">
                            <div class="card h-100 product-card shadow-sm border-0">

                                <asp:Image ID="Image1" ImageUrl='<%#Eval("Itmimg") %>' class="card-img-top" runat="server" />
                                <div class="card-body bg-light text-center">
                                    <h6 class="card-title fw-bold"><%# Eval("IName") %></h6>
                                    <p class="text-muted">₹<%# Eval("price", "{0:N2}") %></p>
                                    <a href='Product.aspx?id=<%# Eval("id") %>' class="btn btn-primary btn-sm w-100 rounded-pill">View Details</a>
                                </div>
                            </div>
                        </div>

                    </ItemTemplate>
                </asp:Repeater>
            </div>
        </div>

    </div>
</asp:Content>
