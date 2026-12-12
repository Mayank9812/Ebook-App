<%@page import="com.entity.Book_Order"%>
<%@page import="java.util.List"%>
<%@page import="com.DB.DBConnect"%>
<%@page import="com.DAO.BookOrderImpl"%>
<%@page import="com.entity.User"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8" isELIgnored="false"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Your Orders</title>
    <%@ include file="all_component/allCss.jsp" %>
    <style>
        body {
            background: linear-gradient(135deg, #e0f2fe, #f8f9fa);
            min-height: 100vh;
            margin: 0;
            font-family: Arial, sans-serif;
        }
        .order-container {
            max-width: 1000px;
            margin: 30px auto;
            padding: 20px;
        }
        .order-container h2 {
            text-align: center;
            font-size: 2rem;
            font-weight: bold;
            margin-bottom: 40px;
            background: linear-gradient(90deg, #0d6efd, #0b5ed7);
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
        }
        .order-card {
            background: #fff;
            border-radius: 20px;
            box-shadow: 0 8px 25px rgba(0,0,0,0.12);
            padding: 25px 20px;
            margin-bottom: 25px;
            transition: transform 0.3s, box-shadow 0.3s;
        }
        .order-card:hover {
            transform: translateY(-5px);
            box-shadow: 0 12px 30px rgba(0,0,0,0.15);
        }
        .order-row {
            display: flex;
            flex-wrap: wrap;
            gap: 15px;
            margin-bottom: 12px;
        }
        .order-row div {
            flex: 1 1 150px;
        }
        .order-label {
            font-weight: 600;
            color: #0d6efd;
        }
        @media (max-width: 576px) {
            .order-row {
                flex-direction: column;
            }
        }
    </style>
</head>
<body>

<c:if test="${empty userobj}">
    <c:redirect url="login.jsp" />
</c:if>

<%@ include file="all_component/navbar.jsp" %>

<div class="order-container">
    <h2><i class="fa-solid fa-box"></i> Your Orders</h2>
    
    <%
    User u = (User)session.getAttribute("userobj");
    BookOrderImpl dao = new BookOrderImpl(DBConnect.getConn());
    List<Book_Order> blist = dao.getBook(u.getEmail());
    if(blist == null || blist.isEmpty()) {
    %>
        <div class="alert alert-info text-center">You have not placed any orders yet.</div>
    <%
    } else {
        for (Book_Order b : blist) {
    %>
        <div class="order-card">
            <div class="order-row">
                <div><span class="order-label">Order ID:</span> <%=b.getOrderId() %></div>
                <div><span class="order-label">Name:</span> <%=b.getUserName() %></div>
                <div><span class="order-label">Book Name:</span> <%=b.getBookName() %></div>
            </div>
            <div class="order-row">
                <div><span class="order-label">Author:</span> <%=b.getAuthor() %></div>
                <div><span class="order-label">Price:</span> ₹<%=b.getPrice() %></div>
                <div><span class="order-label">Payment Type:</span> <%=b.getPaymentType() %></div>
            </div>
        </div>
    <%
        }
    }
    %>
</div>

</body>
</html>
