<%@ Page Title="" Language="C#" MasterPageFile="~/User/Site1.Master" AutoEventWireup="true" CodeBehind="Order.aspx.cs" Inherits="miniSite.User.Order" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">


</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
  <div class="order-container">
    <h2>Order Placed Successfully!</h2>
    
    <div class="order-info">
        <p><strong>Order ID:</strong> <asp:Label ID="lblOrderID" runat="server" Text=""></asp:Label></p>
        <p><strong>Total Paid:</strong> <asp:Label ID="lblTotalPrice" runat="server" Text="" ForeColor="Green" Font-Bold="true"></asp:Label></p>
    </div>

    <h3>Items Ordered</h3>
    <asp:GridView ID="gvOrderDetails" runat="server" CssClass="table table-striped" AutoGenerateColumns="False">
        <Columns>
            <asp:BoundField DataField="ProductName" HeaderText="Product Name" />
            <asp:BoundField DataField="Quantity" HeaderText="Quantity" />
            <asp:BoundField DataField="PriceAtPurchase" HeaderText="Price" DataFormatString="{0:C}" />
            <asp:BoundField DataField="Subtotal" HeaderText="Subtotal" DataFormatString="{0:C}" />
        </Columns>
    </asp:GridView>

    <asp:Button ID="btnContinue" runat="server" Text="Continue Shopping" PostBackUrl="~/User/Default.aspx" CssClass="btn btn-primary" />
</div>

</asp:Content>
