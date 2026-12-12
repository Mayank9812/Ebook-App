<%@page import="java.util.List"%>
<%@page import="com.entity.Cart"%>
<%@page import="com.entity.User"%>
<%@page import="com.DB.DBConnect"%>
<%@page import="com.DAO.CartDAOimpl"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page isELIgnored="false"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Checkout</title>
<%@include file="all_component/allCss.jsp"%>

<!-- Custom CSS for uniform modern style -->
<style>
/* Card & Section */
.order-card, .cart-summary {
    background: #fff;
    border-radius: 12px;
    box-shadow: 0 4px 15px rgba(0,0,0,0.1);
    padding: 25px;
    margin-bottom: 30px;
    transition: transform 0.3s ease, box-shadow 0.3s ease;
}
.order-card:hover, .cart-summary:hover {
    transform: translateY(-5px);
    box-shadow: 0 8px 25px rgba(0,0,0,0.15);
}

/* Form Inputs */
.form-control:focus, .form-select:focus {
    border-color: #dc3545;
    box-shadow: 0 0 5px rgba(220,53,69,0.5);
}

/* Buttons */
.btn-place-order, .checkout-btn, .btn-remove {
    border-radius: 8px;
    transition: transform 0.3s, background 0.3s;
}
.btn-place-order:hover, .checkout-btn:hover {
    transform: scale(1.05);
}
.btn-remove:hover {
    background-color: #dc3545;
    color: #fff;
}

/* Cart Table */
.cart-table th, .cart-table td {
    vertical-align: middle;
    font-weight: 500;
}
.cart-table thead {
    background: linear-gradient(90deg, #dc3545, #c82333);
    color: #fff;
}
.cart-table tbody tr:hover {
    background-color: #f8f9fa;
}

/* Summary */
.cart-summary span {
    font-weight: 600;
    font-size: 1.2rem;
}

/* Responsive */
@media (max-width: 768px) {
    .order-card, .cart-summary {
        padding: 15px;
    }
    .btn-place-order, .checkout-btn {
        width: 100%;
    }
}
</style>
</head>
<body>

<%@include file="all_component/navbar.jsp"%>

<c:if test="${empty userobj}">
    <c:redirect url="login.jsp" />
</c:if>

<div class="container my-4">
    <h3 class="text-center mb-4"><i class="fa-solid fa-credit-card"></i> Checkout</h3>

    <%
    User u = (User) session.getAttribute("userobj");
    if(u != null) {
        CartDAOimpl dao = new CartDAOimpl(DBConnect.getConn());
        List<Cart> cart = dao.getBookByUser(u.getId());

        if(cart == null || cart.isEmpty()) {
    %>
        <div class="alert alert-info text-center">Your cart is empty.</div>
    <%
        } else {
            double totalAmount = 0;
            for(Cart c : cart) {
                totalAmount += (c.getPrice() != null) ? c.getPrice() : 0;
            }
    %>
    <!-- Cart Table -->
    <div class="table-responsive cart-summary">
        <table class="table table-bordered table-hover text-center cart-table">
            <thead>
                <tr>
                    <th>Book</th>
                    <th>Author</th>
                    <th>Price</th>
                    <th>Remove</th>
                </tr>
            </thead>
            <tbody>
                <%
                for(Cart c : cart) {
                    double price = (c.getPrice() != null) ? c.getPrice() : 0;
                %>
                <tr>
                    <td><%=c.getBookName()%></td>
                    <td><%=c.getAuthor()%></td>
                    <td>₹<%=price%></td>
                    <td>
                        <a href="remove_book?bid=<%=c.getBid()%>&uid=<%=c.getUserId()%>&cid=<%=c.getCid()%>"
                           class="btn btn-sm btn-danger btn-remove"><i class="fa-solid fa-trash"></i></a>
                    </td>
                </tr>
                <% } %>
            </tbody>
        </table>
        <div class="d-flex justify-content-between align-items-center mt-3">
            <span>Total Amount: <strong class="text-success">₹<%=totalAmount%></strong></span>
            <a href="#" class="btn btn-success btn-lg checkout-btn">
                <i class="fa-solid fa-credit-card"></i> Proceed
            </a>
        </div>
    </div>

    <!-- Order Form -->
    <div class="order-card">
        <h4 class="mb-4"><i class="fa-solid fa-file-invoice"></i> Place Order</h4>
        <form action="order" method="post">
            <input type="hidden" name="id" value="<%=u.getId()%>">
            <div class="row g-3">
                <div class="col-md-6">
                    <label for="name" class="form-label">Full Name</label>
                    <input type="text" class="form-control" id="name" name="username" value="<%=u.getName()%>" readonly>
                </div>
                <div class="col-md-6">
                    <label for="email" class="form-label">E-mail</label>
                    <input type="email" class="form-control" id="email" name="email" value="<%=u.getEmail()%>" readonly>
                </div>
                <div class="col-md-6">
                    <label for="phone" class="form-label">Phone Number</label>
                    <input type="tel" class="form-control" id="phone" name="phone" value="<%=u.getPhno()%>" required>
                </div>
                <div class="col-md-6">
                    <label for="address" class="form-label">Address</label>
                    <textarea class="form-control" id="address" name="address" rows="2" required></textarea>
                </div>
            </div>

            <div class="row g-3 mt-2">
                <div class="col-md-4">
                    <label for="landmark" class="form-label">Landmark</label>
                    <input type="text" class="form-control" id="landmark" name="landmark">
                </div>
                <div class="col-md-4">
                    <label for="city" class="form-label">City</label>
                    <input type="text" class="form-control" id="city" name="city">
                </div>
                <div class="col-md-2">
                    <label for="state" class="form-label">State</label>
                    <input type="text" class="form-control" id="state" name="state">
                </div>
                <div class="col-md-2">
                    <label for="pincode" class="form-label">Pincode</label>
                    <input type="text" class="form-control" id="pincode" name="pincode">
                </div>
            </div>

            <div class="mt-3">
                <label for="payment" class="form-label">Payment Mode</label>
                <select class="form-select" id="payment" name="payment" required>
                    <option value="" selected disabled>-- Select Payment Mode --</option>
                    <option value="COD">Cash on Delivery</option>
                    <option value="Online">Online Payment</option>
                </select>
            </div>

            <input type="hidden" name="totalAmount" value="<%=totalAmount%>">
            <button type="submit" class="btn btn-danger btn-lg btn-place-order mt-3">
                <i class="fa-solid fa-cart-arrow-down"></i> Place Order
            </button>
        </form>
    </div>

    <% } } %>
</div>

<%@include file="all_component/footer.jsp"%>
</body>
</html>
