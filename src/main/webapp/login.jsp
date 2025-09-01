<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@page isELIgnored="false" %>    

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>EBook: Login</title>
<%@include file="all_component/allCss.jsp" %>
<style>
    body {
        background-color: #f4f6f9;
    }
    .login-card {
        border-radius: 15px;
        padding: 30px;
        box-shadow: 0 8px 20px rgba(0,0,0,0.1);
        background-color: #ffffff;
    }
    .login-card h3 {
        color: #303f9f;
        font-weight: 700;
    }
    .btn-success {
        background-color: #303f9f;
        border-color: #303f9f;
    }
    .btn-success:hover {
        background-color: #1a237e;
        border-color: #1a237e;
    }
</style>
</head>
<body>
<%@include file="all_component/navbar.jsp" %>

<div class="container mt-5">
    <div class="row justify-content-center">
        <div class="col-md-5">
            <div class="login-card shadow rounded-4">

                <h3 class="text-center mb-4">Login</h3>

                <!-- Display error message -->
                <c:if test="${not empty failedMsg }">
                    <p class="text-center text-danger fw-bold">${failedMsg }</p>
                    <%
                        session.removeAttribute("failedMsg"); 
                    %>
                </c:if>  

                <!-- Display success message -->
                <c:if test="${not empty Msg }">
                    <p class="text-center text-success fw-bold">${Msg }</p>
                    <%
                        session.removeAttribute("Msg"); 
                    %>
                </c:if>  

                <!-- Login Form -->
                <form action="login" method="post">
                    <div class="mb-3">
                        <label for="loginId" class="form-label">Username or Email</label>
                        <input type="text" class="form-control" id="loginId" name="loginId" placeholder="Enter your username or email" required>
                    </div>

                    <div class="mb-3">
                        <label for="password" class="form-label">Password</label>
                        <input type="password" class="form-control" id="password" name="password" placeholder="Enter your password" required>
                    </div>

                    <div class="d-grid mt-3">
                        <button type="submit" class="btn btn-success btn-lg">Login</button>
                    </div>
                </form>

                <div class="text-center mt-4">
                    <p>Don't have an account? <a href="register.jsp" class="text-primary fw-bold">Register here</a></p>
                </div>

            </div>
        </div>
    </div>
</div>
</body>
</html>
