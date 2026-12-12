<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@page isELIgnored="false" %>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>EBook: Register</title>
<%@include file="all_component/allCss.jsp" %>
<style>
    body {
        background: linear-gradient(135deg, #e0f2fe, #f8f9fa);
        font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
        min-height: 100vh;
        margin: 0;
    }

    .register-card {
        border-radius: 20px;
        padding: 40px 35px;
        box-shadow: 0 10px 25px rgba(0,0,0,0.12);
        background-color: #ffffff;
        max-width: 600px;
        margin: 60px auto;
        transition: transform 0.3s, box-shadow 0.3s;
    }

    .register-card:hover {
        transform: translateY(-5px);
        box-shadow: 0 15px 35px rgba(0,0,0,0.18);
    }

    .register-card h3 {
        text-align: center;
        font-size: 2rem;
        font-weight: bold;
        margin-bottom: 30px;
        background: linear-gradient(90deg, #0d6efd, #0b5ed7);
        -webkit-background-clip: text;
        -webkit-text-fill-color: transparent;
    }

    .form-control {
        border-radius: 12px;
        padding: 12px 15px;
        border: 1px solid #ccc;
        transition: all 0.3s ease;
    }

    .form-control:focus {
        border-color: #0d6efd;
        box-shadow: 0 0 8px rgba(13,110,253,0.3);
        outline: none;
    }

    .btn-primary {
        background: linear-gradient(90deg,#0d6efd,#0b5ed7);
        border: none;
        color: #fff;
        font-weight: 600;
        border-radius: 12px;
        padding: 12px;
        transition: 0.3s ease;
    }

    .btn-primary:hover {
        background: linear-gradient(90deg,#0b5ed7,#0a58ca);
        transform: translateY(-2px);
        box-shadow: 0 6px 18px rgba(0,0,0,0.2);
    }

    .text-center a {
        text-decoration: none;
        color: #0d6efd;
        font-weight: 600;
    }

    .text-center a:hover {
        text-decoration: underline;
    }

    .alert {
        border-radius: 12px;
        padding: 12px 20px;
        font-weight: 500;
    }

    @media(max-width:576px){
        .register-card {
            padding: 30px 20px;
            margin: 40px 10px;
        }
        .register-card h3 {
            font-size: 1.6rem;
        }
    }
</style>
</head>
<body>
<%@include file="all_component/navbar.jsp" %>

<div class="register-card shadow">

    <h3>Register</h3>

    <!-- Success message -->
    <c:if test="${not empty succMsg }">
        <div class="alert alert-success text-center">${succMsg }</div>
        <%
            session.removeAttribute("succMsg"); 
        %>
    </c:if>

    <!-- Error message -->
    <c:if test="${not empty failedMsg }">
        <div class="alert alert-danger text-center">${failedMsg }</div>
        <%
            session.removeAttribute("failedMsg"); 
        %>
    </c:if>

    <form action="register" method="post">
        <div class="mb-3">
            <label for="fullname" class="form-label">Full Name</label>
            <input type="text" class="form-control" id="fullname" name="fname" placeholder="Enter your full name" required>
        </div>

        <div class="mb-3">
            <label for="email" class="form-label">Email Address</label>
            <input type="email" class="form-control" id="email" name="email" placeholder="Enter your email" required>
        </div>

        <div class="mb-3">
            <label for="username" class="form-label">Username</label>
            <input type="text" class="form-control" id="username" name="username" placeholder="Choose a username" required>
        </div>

        <div class="mb-3">
            <label for="password" class="form-label">Password</label>
            <input type="password" class="form-control" id="password" name="password" placeholder="Enter password" required minlength="6">
        </div>

        <div class="mb-3">
            <label for="confirmPassword" class="form-label">Confirm Password</label>
            <input type="password" class="form-control" id="confirmPassword" name="confirmPassword" placeholder="Confirm password" required>
        </div>

        <div class="d-grid mt-3">
            <button type="submit" class="btn btn-primary btn-lg">Register</button>
        </div>
    </form>

    <div class="text-center mt-4">
        <p>Already have an account? <a href="login.jsp">Login here</a></p>
    </div>

</div>

</body>
</html>
