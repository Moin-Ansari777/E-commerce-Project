<%@ Page Title="" Language="C#" MasterPageFile="~/User/Site1.Master" AutoEventWireup="true" CodeBehind="About.aspx.cs" Inherits="miniSite.User.About" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <div class="container-fluid">
        <!-- Main Intro Section -->
        <div class="card border-primary shadow-sm mb-5">
            <div class="card-header bg-primary text-white">
                <h3 class="mb-0">Our Vision & Mission</h3>
            </div>
            <div class="card-body p-4">
                <div class="row align-items-center">
                    <div class="col-md-8">
                        <h4 class="text-primary fw-bold">Redefining Style Since 2026</h4>
                        <p class="lead">OK Fashion was founded by <strong>Orhan</strong> with a single goal: to provide high-quality apparel that blends modern trends with absolute comfort.</p>
                        <p>We believe that every item tells a story. From our hand-picked fabrics to our rigorous quality checks, we ensure that every product delivered to your doorstep meets the highest standards of the fashion industry.</p>
                    </div>
                    <div class="col-md-4 text-center">
                        <div class="p-4 bg-light rounded-circle shadow-sm d-inline-block">
                            <h1 class="display-3 mb-0 text-primary">OK</h1>
                            <small class="fw-bold">FASHION</small>
                        </div>
                    </div>
                </div>
            </div>
        </div>

        <!-- Core Values Grid (3 Column Layout) -->
        <div class="row g-4 mb-5 text-center">
            <div class="col-md-4">
                <div class="card h-100 border-0 shadow-sm p-4" style="border-top: 4px solid #0d6efd !important;">
                    <div class="fs-1 mb-3">💎</div>
                    <h5 class="fw-bold">Premium Quality</h5>
                    <p class="text-muted small">We source only the finest materials for our clothing line, ensuring durability and style.</p>
                </div>
            </div>
            <div class="col-md-4">
                <div class="card h-100 border-0 shadow-sm p-4" style="border-top: 4px solid #198754 !important;">
                    <div class="fs-1 mb-3">🚚</div>
                    <h5 class="fw-bold">Fast Delivery</h5>
                    <p class="text-muted small">Our logistics network ensures your orders reach you within 3-5 business days across India.</p>
                </div>
            </div>
            <div class="col-md-4">
                <div class="card h-100 border-0 shadow-sm p-4" style="border-top: 4px solid #dc3545 !important;">
                    <div class="fs-1 mb-3">🛡️</div>
                    <h5 class="fw-bold">Secure Shopping</h5>
                    <p class="text-muted small">Your data security is our priority. We use 256-bit encryption for all transactions.</p>
                </div>
            </div>
        </div>

        <!-- Team / Founder Section -->
        <div class="card border-secondary shadow-sm">
            <div class="card-header bg-secondary text-white text-center">
                <h5 class="mb-0">Meet Our Founder</h5>
            </div>
            <div class="card-body text-center p-5">
                <div class="mb-3">
                    <img src="https://via.placeholder.com" class="rounded-circle border border-4 border-secondary shadow" alt="Founder" />
                </div>
                <h4 class="fw-bold">Ok Orhan</h4>
                <p class="text-muted">Lead Developer & Fashion Visionary</p>
                <p class="mx-auto" style="max-width: 600px;">
                    "Our project started as a simple idea to manage inventory, but it has grown into a platform that connects style with technology. We are committed to constant improvement."
               
                </p>
                <div class="mt-3">
                    <a href="#" class="btn btn-outline-primary btn-sm mx-1">LinkedIn</a>
                    <a href="#" class="btn btn-outline-dark btn-sm mx-1">Portfolio</a>
                </div>
            </div>
        </div>
    </div>
</asp:Content>

