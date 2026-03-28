<%@ Page Title="" Language="C#" MasterPageFile="~/Admin/MasterPage.Master" AutoEventWireup="true" CodeBehind="Order.aspx.cs" Inherits="miniSite.Admin.Order" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    
    <div class="container mt-5">
        <div class="card shadow-sm border-0">
            <!-- Blue Header -->
            <div class="card-header bg-primary text-white p-3">
                <h3 class="mb-0"><i class="fas fa-shopping-cart me-2"></i>Customer Orders Management</h3>
            </div>
            
            <div class="card-body p-4">
                <asp:GridView ID="gvAdminOrders" runat="server" AutoGenerateColumns="False" 
                    CssClass="table table-hover table-bordered table-striped" GridLines="None" 
                    >
                    
                    <HeaderStyle CssClass="table-primary text-dark" />
                    
                    <Columns>
                        <asp:BoundField DataField="OrderID" HeaderText="Order ID" />
                        
                        <asp:BoundField DataField="OrderDate" HeaderText="Date" DataFormatString="{0:dd-MMM-yyyy}" />
                        <asp:BoundField DataField="TotalAmount" HeaderText="Total Paid" DataFormatString="{0:C}" />
                        
                        <asp:TemplateField HeaderText="Action">
                            <ItemTemplate>
                                <asp:LinkButton ID="btnView" runat="server" Text="View Details" 
                                    
                                    CssClass="btn btn-sm btn-outline-primary" />
                            </ItemTemplate>
                        </asp:TemplateField>
                    </Columns>

                    <EmptyDataTemplate>
                        <div class="text-center p-4">No orders found in the database.</div>
                    </EmptyDataTemplate>
                </asp:GridView>
            </div>
        </div>
    </div>
</asp:Content>