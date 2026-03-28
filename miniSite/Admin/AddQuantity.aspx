<%@ Page Title="Add Quantity" Language="C#" MasterPageFile="~/Admin/MasterPage.Master" AutoEventWireup="true" CodeBehind="AddQuantity.aspx.cs" Inherits="miniSite.Admin.AddQuantity" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <title>Add Product Quantity</title>
    <meta charset="utf-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1" />
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/css/bootstrap.min.css" rel="stylesheet" />
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <div class="container mt-5">
        <!-- Input Card -->
        <div class="card border-primary mb-5 shadow-sm">
            <div class="card-header bg-primary text-white">
                <h4 class="mb-0">Update Stock Quantity</h4>
            </div>
            <div class="card-body p-4">
                <div class="row align-items-end g-3">
                    <div class="col-md-5">
                        <label class="form-label fw-bold">Select Item</label>
                        <asp:DropDownList ID="DropDownList1" CssClass="form-select" runat="server"></asp:DropDownList>
                    </div>
                    <div class="col-md-3">
                        <label class="form-label fw-bold">Quantity to Add</label>
                        <asp:TextBox ID="qntTxt" CssClass="form-control" runat="server" TextMode="Number" placeholder="0"></asp:TextBox>
                        <asp:RequiredFieldValidator ID="RequiredFieldValidator1" runat="server" 
                            ControlToValidate="qntTxt" SetFocusOnError="true" ForeColor="Red" 
                            ErrorMessage="Required" Display="Dynamic" CssClass="small"></asp:RequiredFieldValidator>
                    </div>
                    <div class="col-md-4">
                        <asp:Button ID="Button1" CssClass="btn btn-success w-100" runat="server" Text="Add Quantity" OnClick="Button1_Click" />
                    </div>
                </div>

                <!-- Status Message Row -->
                <div class="row mt-3">
                    <div class="col-12">
                        <asp:Label ID="Label1" runat="server" Visible="False" CssClass="alert alert-info d-block py-2 mb-0"></asp:Label>
                    </div>
                </div>
            </div>
        </div>

        <!-- Inventory List Card -->
        <div class="card border-secondary shadow-sm">
            <div class="card-header bg-secondary text-white">
                <h5 class="mb-0">Current Stock Records</h5>
            </div>
            <div class="card-body p-0">
                <div class="table-responsive">
                    <asp:GridView ID="GridView1" CssClass="table table-hover table-striped mb-0" 
                        runat="server" GridLines="None" BorderStyle="None" EmptyDataText="No records found.">
                    </asp:GridView>
                </div>
            </div>
            <div class="card-footer text-muted small">
                Last updated: <%: DateTime.Now.ToShortTimeString() %>
            </div>
        </div>
    </div>
</asp:Content>
