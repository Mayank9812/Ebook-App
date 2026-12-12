<%@page import="com.entity.Book_Order"%>
<%@page import="com.DAO.BookOrderImpl"%>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.List"%>
<%@ page import="com.DB.DBConnect"%>
<%@ page import="com.entity.User"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ page isELIgnored="false" %>  

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Admin: All Orders</title>
<%@include file="allCss.jsp" %>
<style>
    body { background-color: #f8f9fa; }
    .card { border-radius: 20px; box-shadow: 0 8px 25px rgba(0,0,0,0.12); }
    table th, table td { vertical-align: middle; }
    .table-hover tbody tr:hover { background-color: rgba(0,0,0,0.03); }
    .alert { border-radius: 12px; padding: 10px 15px; }
</style>
</head>
<body>
<%@include file="navbar.jsp" %>

<c:if test="${empty userobj }">
    <c:redirect url="../login.jsp"/>
</c:if>

<div class="container mt-5">
    <div class="card p-4">
        <h3 class="text-center mb-4 fw-bold text-primary">📦 All Orders</h3>

        <%
            BookOrderImpl dao = new BookOrderImpl(DBConnect.getConn());
            List<Book_Order> orders = dao.getAllOrder();
            
            String successMsg = (String) session.getAttribute("successMsg");
            String errorMsg = (String) session.getAttribute("errorMsg");
            if(successMsg != null) { %>
                <div class="alert alert-success text-center"><%= successMsg %></div>
        <%
                session.removeAttribute("successMsg");
            }
            if(errorMsg != null) { %>
                <div class="alert alert-danger text-center"><%= errorMsg %></div>
        <%
                session.removeAttribute("errorMsg");
            }
        %>

        <div class="table-responsive">
            <table class="table table-bordered table-striped table-hover text-center align-middle">
                <thead class="table-dark">
                    <tr>
                        <th>Order ID</th>
                        <th>User Name</th>
                        <th>Email</th>
                        <th>Phone</th>
                        <th>Book Name</th>
                        <th>Author</th>
                        <th>Price (₹)</th>
                        <th>Payment Type</th>
                    </tr>
                </thead>
                <tbody>
                <%
                    for(Book_Order b : orders) {
                %>
                    <tr>
                        <td><%= b.getOrderId() %></td>
                        <td><%= b.getUserName() %></td>
                        <td><%= b.getEmail() %></td>
                        <td><%= b.getPhno() %></td>
                        <td><%= b.getBookName() %></td>
                        <td><%= b.getAuthor() %></td>
                        <td>₹<%= b.getPrice() %></td>
                        <td><%= b.getPaymentType() %></td>
                    </tr>
                <%
                    }
                %>
                </tbody>
            </table>
        </div>

        <div class="text-center mt-3">
            <a href="admin.jsp" class="btn btn-secondary">⬅ Back to Dashboard</a>
        </div>
    </div>
</div>

<%@include file="footer.jsp" %>
</body>
</html>
