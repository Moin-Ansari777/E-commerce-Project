<%@ Page Title="" Language="C#" MasterPageFile="~/User/Site1.Master" AutoEventWireup="true" CodeBehind="ContactUs.aspx.cs" Inherits="miniSite.User.ContactUs" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <div class="container-fluid">
        <!-- Main Contact Section -->
        <div class="row g-4">
            <!-- Left Side: Contact Form (Primary Card Style) -->
            <div class="col-lg-7">
                <div class="card border-primary shadow-sm h-100">
                    <div class="card-header bg-primary text-white">
                        <h4 class="mb-0">📩 Send us a Message</h4>
                    </div>
                    <div class="card-body p-4">
                        <p class="text-muted mb-4">Have a question about an order or a specific product? Drop us a line and we'll Never Respond you 😁</p>
                        
                        <div class="row g-3">
                            <div class="col-md-6">
                                <label class="form-label fw-bold">Your Name</label>
                                <asp:TextBox ID="txtName" runat="server" CssClass="form-control" placeholder="Enter name"></asp:TextBox>
                            </div>
                            <div class="col-md-6">
                                <label class="form-label fw-bold">Email Address</label>
                                <asp:TextBox ID="txtEmail" runat="server" CssClass="form-control" placeholder="name@example.com"></asp:TextBox>
                            </div>
                            <div class="col-12">
                                <label class="form-label fw-bold">Subject</label>
                                <asp:TextBox ID="txtSubject" runat="server" CssClass="form-control" placeholder="How can we help?"></asp:TextBox>
                            </div>
                            <div class="col-12">
                                <label class="form-label fw-bold">Message</label>
                                <asp:TextBox ID="txtMessage" runat="server" CssClass="form-control" TextMode="MultiLine" Rows="4" placeholder="Write your message here..."></asp:TextBox>
                            </div>
                            <div class="col-12 mt-4">
                                <asp:Button ID="btnSubmit" runat="server" Text="Submit Message" CssClass="btn btn-primary px-5 fw-bold" />
                            </div>
                        </div>
                    </div>
                </div>
            </div>

            <!-- Right Side: Contact Info (Secondary Card Style) -->
            <div class="col-lg-5">
                <div class="card border-secondary shadow-sm mb-4">
                    <div class="card-header bg-secondary text-white">
                        <h5 class="mb-0">📍 Contact Information</h5>
                    </div>
                    <div class="card-body p-4">
                        <div class="d-flex align-items-start mb-3">
                            <div class="fs-3 me-3 text-primary">🏢</div>
                            <div>
                                <h6 class="fw-bold mb-0">Registered Office</h6>
                                <p class="text-muted small">Funny 😁  Building<br />MuzaffarNagar, UttarPradesh - 251001</p>
                            </div>
                        </div>
                        <div class="d-flex align-items-start mb-3">
                            <div class="fs-3 me-3 text-success">📞</div>
                            <div>
                                <h6 class="fw-bold mb-0">Phone Support</h6>
                                <p class="text-muted small">+91 8535013309 <br />Mon - Sat (10 AM to 5 PM)</p>
                            </div>
                        </div>
                        <div class="d-flex align-items-start">
                            <div class="fs-3 me-3 text-info">🌐</div>
                            <div>
                                <h6 class="fw-bold mb-0">Online Support</h6>
                                <p class="text-muted small">okorhan786@gmail.com <br /></p>
                            </div>
                        </div>
                    </div>
                </div>

                <!-- Map / Quick Links -->
                
            </div>
        </div>
    </div>
</asp:Content>
