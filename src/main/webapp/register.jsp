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
        background-color: #f4f6f9;
    }
    .register-card {
        border-radius: 15px;
        padding: 30px;
        box-shadow: 0 8px 20px rgba(0,0,0,0.1);
        background-color: #ffffff;
    }
    .register-card h3 {
        color: #303f9f;
        font-weight: 700;
    }
    .btn-primary {
        background-color: #303f9f;
        border-color: #303f9f;
    }
    .btn-primary:hover {
        background-color: #1a237e;
        border-color: #1a237e;
    }
</style>
</head>
<body>
<%@include file="all_component/navbar.jsp" %>

<div class="container mt-5">
    <div class="row justify-content-center">
        <div class="col-md-6">
            <div class="register-card shadow rounded-4">

                <h3 class="text-center mb-4">Register</h3>

                <!-- Success message -->
                <c:if test="${not empty succMsg }">
                    <p class="text-center text-success fw-bold">${succMsg }</p>
                    <%
                        session.removeAttribute("succMsg"); 
                    %>
                </c:if>

                <!-- Error message -->
                <c:if test="${not empty failedMsg }">
                    <p class="text-center text-danger fw-bold">${failedMsg }</p>
                    <%
                        session.removeAttribute("failedMsg"); 
                    %>
                </c:if>

                <!-- Registration Form -->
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
                    <p>Already have an account? <a href="login.jsp" class="text-primary fw-bold">Login here</a></p>
                </div>

            </div>
        </div>
    </div>
</div>
</body>
</html>
