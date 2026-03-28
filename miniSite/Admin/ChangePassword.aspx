<%@ Page Title="" Language="C#" MasterPageFile="~/Admin/MasterPage.Master" AutoEventWireup="true" CodeBehind="ChangePassword.aspx.cs" Inherits="miniSite.Admin.ForgotPassword" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <title>Change Password</title>
    <meta charset="utf-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1" />
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/css/bootstrap.min.css" rel="stylesheet" />

</asp:Content>


<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <div class="container mt-5">
        <div class="row justify-content-center">
            <div class="col-md-6">
                <!-- Main Card -->
                <div class="card border-primary shadow">
                    <div class="card-header bg-primary text-white text-center">
                        <h4 class="mb-0">Security Settings</h4>
                        <small>Change your account password</small>
                    </div>

                    <div class="card-body p-4">
                        <!-- Success/Error Label -->
                        <asp:Label ID="Label1" runat="server" Visible="False"
                            CssClass="alert d-block text-center py-2 mb-4"></asp:Label>

                        <!-- Old Password -->
                        <div class="mb-3">
                            <label class="form-label fw-bold">Current Password</label>
                            <asp:TextBox ID="OldPassTxt" CssClass="form-control" runat="server" TextMode="Password" placeholder="••••••••"></asp:TextBox>
                            <asp:RequiredFieldValidator ID="rfv1" runat="server" ControlToValidate="OldPassTxt"
                                ErrorMessage="Current password required" ForeColor="Red" Display="Dynamic" CssClass="small">
                            </asp:RequiredFieldValidator>
                        </div>

                        <!-- New Password -->
                        <div class="mb-3">
                            <label class="form-label fw-bold">New Password</label>
                            <asp:TextBox ID="NewPassTxt" CssClass="form-control" runat="server" TextMode="Password" placeholder="Min 6 characters"></asp:TextBox>
                            <asp:RequiredFieldValidator ID="rfv2" runat="server" ControlToValidate="NewPassTxt"
                                ErrorMessage="New password required" ForeColor="Red" Display="Dynamic" CssClass="small">
                            </asp:RequiredFieldValidator>
                        </div>

                        <!-- Confirm New Password -->
                        <div class="mb-4">
                            <label class="form-label fw-bold">Confirm New Password</label>
                            <asp:TextBox ID="ConfirmPassTxt" CssClass="form-control" runat="server" TextMode="Password" placeholder="Repeat new password"></asp:TextBox>
                            <asp:CompareValidator ID="cv1" runat="server" ControlToCompare="NewPassTxt" ControlToValidate="ConfirmPassTxt"
                                ErrorMessage="Passwords do not match" ForeColor="Red" Display="Dynamic" CssClass="small">
                            </asp:CompareValidator>
                        </div>

                        <div class="d-grid gap-2">
                            <asp:Button ID="Button1" CssClass="btn btn-primary btn-lg" runat="server" Text="Update Password" OnClick="Button1_Click" />
                        </div>
                    </div>

                    <div class="card-footer text-center text-muted small">
                        Logged in as:
                      
                      <strong><%: Session["username"] %></strong>;
                    </div>
                </div>
            </div>
        </div>
    </div>

</asp:Content>
