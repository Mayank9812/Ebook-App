<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@page isELIgnored="false" %>  
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Settings</title>
    <%@include file="all_component/allCss.jsp" %>
    <style>
        body {
            background: linear-gradient(135deg, #e0f2fe, #f8f9fa);
            min-height: 100vh;
        }
        .settings-container {
            max-width: 950px;
            margin: 50px auto;
        }
        .settings-header {
            text-align: center;
            margin-bottom: 30px;
        }
        .settings-header h2 {
            font-weight: bold;
            color: #0d6efd;
        }
        .settings-header h3 {
            margin-top: 10px;
        }
        .settings-row {
            display: flex;
            justify-content: center;
            gap: 25px;
            margin-bottom: 30px;
            flex-wrap: wrap;
        }
        .settings-card {
            display: flex;
            flex-direction: column;
            justify-content: center;
            align-items: center; /* Center icon, heading, paragraph horizontally */
            flex: 1 1 250px;
            max-width: 280px;
            background: #ffffff;
            border-radius: 20px;
            box-shadow: 0 6px 18px rgba(0,0,0,0.1);
            padding: 30px 20px;
            text-align: center;
            transition: all 0.3s ease-in-out;
            position: relative;
            overflow: hidden;
            min-height: 220px;
            text-decoration: none;
            color: inherit;
        }
        .settings-card:before {
            content: "";
            position: absolute;
            top: -50%;
            left: -50%;
            width: 200%;
            height: 200%;
            background: radial-gradient(circle, rgba(13,110,253,0.1) 0%, transparent 70%);
            transform: scale(0);
            transition: transform 0.4s ease-in-out;
        }
        .settings-card:hover:before {
            transform: scale(1);
        }
        .settings-card i {
            font-size: 2.5rem;
            color: #0d6efd;
            margin-bottom: 15px;
        }
        .settings-card h5 {
            font-weight: 600;
            color: #333;
            margin-bottom: 8px;
        }
        .settings-card p {
            color: #666;
            font-size: 0.9rem;
        }
        .settings-card:hover {
            transform: translateY(-8px) scale(1.02);
            box-shadow: 0 10px 25px rgba(0,0,0,0.15);
        }
    </style>
</head>
<body>
<c:if test="${ empty userobj}">
    <c:redirect url="login.jsp"/>
</c:if>

<%@include file="all_component/navbar.jsp" %>

<div class="container settings-container">
    <div class="settings-header">
        <h2><i class="fa-solid fa-gear"></i> Settings</h2>
        <p class="text-muted">Manage your account, orders and more</p>
        <h3 class="text-warning">Hello, ${userobj.name }</h3>
    </div>

    <div class="settings-row">
        <a href="sell_book.jsp" class="settings-card">
            <i class="fa-solid fa-book-open"></i>
            <h5>Sell Other Book</h5>
            <p>Sell your used books at best prices</p>
        </a>
        <a href="other_book.jsp" class="settings-card">
            <i class="fa-solid fa-book-open"></i>
            <h5>Other Book</h5>
            <p>Edit your Other books</p>
        </a>  
    </div>

    <div class="settings-row">
        <a href="edit_profile.jsp" class="settings-card">
            <i class="fa-solid fa-user-shield"></i>
            <h5>Login & Security</h5>
            <p>Edit profile, change password</p>
        </a>

        <a href="order.jsp" class="settings-card">
            <i class="fas fa-box-open text-danger"></i>
            <h5>My Orders</h5>
            <p>View and track your orders</p>
        </a>

        <a href="help.jsp" class="settings-card">
            <i class="fa-solid fa-user-circle"></i>
            <h5>Help Center</h5>
            <p>Get support and FAQs</p>
        </a>
    </div>
</div>

</body>
</html>
