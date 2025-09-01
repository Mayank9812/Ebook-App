<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ page isELIgnored="false" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>My Cart</title>
    <!-- Bootstrap CSS -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <script src="https://kit.fontawesome.com/yourkitid.js" crossorigin="anonymous"></script>
</head>
<body>

<%@include file="all_component/navbar.jsp" %>

<div class="container mt-4">
    <h3 class="mb-4"><i class="fa-solid fa-cart-shopping"></i> My Cart</h3>

    <c:if test="${empty cartList}">
        <div class="alert alert-info text-center">Your cart is empty.</div>
    </c:if>

    <c:if test="${not empty cartList}">
        <table class="table table-bordered table-striped">
            <thead class="table-primary text-center">
                <tr>
                    <th>Book</th>
                    <th>Author</th>
                    <th>Price</th>
                    <th>Quantity</th>
                    <th>Total</th>
                    <th>Remove</th>
                </tr>
            </thead>
            <tbody class="text-center">
                <c:forEach var="item" items="${cartList}">
                    <tr>
                        <td>${item.bookName}</td>
                        <td>${item.author}</td>
                        <td>₹${item.price}</td>
                        <td>
                            <form action="updateCart" method="post" class="d-flex justify-content-center">
                                <input type="hidden" name="bookId" value="${item.bookId}">
                                <input type="number" name="quantity" value="${item.quantity}" min="1" 
                                       class="form-control w-50 me-2">
                                <button type="submit" class="btn btn-sm btn-primary">Update</button>
                            </form>
                        </td>
                        <td>₹${item.price * item.quantity}</td>
                        <td>
                            <a href="removeCart?bookId=${item.bookId}" 
                               class="btn btn-sm btn-danger">
                               <i class="fa-solid fa-trash"></i>
                            </a>
                        </td>
                    </tr>
                </c:forEach>
            </tbody>
        </table>

        <!-- Cart summary -->
        <div class="d-flex justify-content-between align-items-center">
            <h5>Total Amount: 
                <span class="text-success">
                    ₹<c:out value="${totalAmount}" />
                </span>
            </h5>
            <a href="checkout.jsp" class="btn btn-success btn-lg">
                <i class="fa-solid fa-credit-card"></i> Checkout
            </a>
        </div>
    </c:if>
</div>

<!-- Bootstrap JS -->
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
